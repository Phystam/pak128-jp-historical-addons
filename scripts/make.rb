#!/usr/bin/env ruby
# Encoding: utf-8

HELP_MESSAGE = <<~EOS
  ruby scripts/make.rb [--pack=goods,ancient,feudal] <command>

  COMMANDS:
    all       : スプレッドシート同期から統合pak・翻訳tab生成まで一気通貫実行
    sync      : Google Spreadsheet (.gsheet / URL) からパラメータを同期
    makedat   : dattファイルからdatファイルとjatab/entabを生成
    makeobj   : datファイルからbuild_staging/<pack>に個別pakを生成
    merge     : build_staging/<pack>のpakをマージしてbuild/JP_Historical_<Pack>.pakを生成
    tab       : build/text/ja.historical_<pack>.tab (およびen) を生成
    clean     : 生成されたdat, jatab, entab, staging pak, build pakを削除
    help      : このヘルプを表示

  OPTIONS:
    --pack=<names> : 対象パックを絞り込む (goods / ancient / feudal、カンマ区切り可)
EOS

CATEGORIES = %w[
  buildings
  Industries
  ways
  way-objects
  bridges
  stations
  signals
  vehicles
  citycars
  pedestrians
  crossings
  goods
  depots
]

PACKS = {
  'goods'   => 'JP_Historical_Goods.pak',
  'ancient' => 'JP_Historical_Ancient.pak',
  'feudal'  => 'JP_Historical_Feudal.pak',
}.freeze

DEFAULT_PAK_SIZE = 128

require 'fileutils'
require 'set'
require 'rubyXL'
require './scripts/makedat'
require './scripts/makeobj'
require './scripts/sync_sheets'

class Make
  def initialize
    @base_dir = Dir.pwd
    @build_staging = File.join(@base_dir, 'build_staging')
    @build_dir = File.join(@base_dir, 'build')
    @build_text_dir = File.join(@build_dir, 'text')
    @excel_pack_cache = {}
    @file_pack_cache = {}
    @selected_packs = PACKS.keys.dup
  end

  def run(args)
    pack_filters = []
    cmds = []

    args.each do |arg|
      if arg.start_with?('--pack=')
        pack_filters.concat(arg.sub('--pack=', '').split(',').map(&:strip).reject(&:empty?))
      elsif arg =~ /^--pack$/
        puts "Usage error: use --pack=<goods|ancient|feudal>"
        return
      else
        cmds << arg
      end
    end

    unless pack_filters.empty?
      unknown = pack_filters - PACKS.keys
      raise "Unknown pack(s): #{unknown.join(', ')}. Allowed: #{PACKS.keys.join(', ')}" unless unknown.empty?
      @selected_packs = pack_filters.uniq
    end

    if cmds.empty? || cmds.include?('help')
      puts HELP_MESSAGE
      return
    end

    cmds.each do |cmd|
      case cmd
      when 'all'
        all
      when 'sync'
        sync
      when 'makedat'
        makedat
      when 'makeobj'
        makeobj
      when 'merge'
        merge
      when 'tab', 'maketab'
        maketab
      when 'clean'
        clean
      else
        puts "Unknown command: #{cmd}"
        puts HELP_MESSAGE
        break
      end
    end
  end

  def all
    puts "=========================================================="
    puts " Starting Multi-Pack Build Pipeline (#{@selected_packs.join(', ')})"
    puts "=========================================================="
    sync
    makedat
    makeobj
    merge
    maketab
    puts "=========================================================="
    puts " Multi-Pack Build Pipeline Finished Successfully!"
    @selected_packs.each do |pk|
      pak_path = File.join(@build_dir, PACKS[pk])
      puts "   [#{pk}] #{File.exist?(pak_path) ? "build/#{PACKS[pk]} (#{File.size(pak_path)} bytes)" : 'skipped (empty)'}"
    end
    puts "=========================================================="
  end

  def sync
    syncer = SyncSheets.new(@base_dir)
    syncer.sync_all
  end

  def master_datt?(file)
    cat_dir = CATEGORIES.map { |c| File.join(@base_dir, c) }.find { |c| file.start_with?(c) }
    return false unless cat_dir
    File.dirname(File.expand_path(file)) == File.expand_path(cat_dir)
  end

  def category_for(file)
    exp = File.expand_path(file)
    CATEGORIES.find { |c| exp.start_with?(File.expand_path(File.join(@base_dir, c)) + '/') || exp.start_with?(File.expand_path(File.join(@base_dir, c)) + '\\') }
  end

  def load_excel_packs(cat)
    return @excel_pack_cache[cat] if @excel_pack_cache.key?(cat)

    mapping = {}
    xlsx_path = File.join(@base_dir, cat, 'parameters.xlsx')
    if File.exist?(xlsx_path)
      wb = RubyXL::Parser.parse(xlsx_path)
      sh = wb[0]
      if sh && sh[0]
        hdr = sh[0].cells.map { |c| c&.value.to_s.strip }
        name_col = hdr.index('name')
        pack_col = hdr.index('pack')
        addon_col = hdr.index('addon')
        if name_col && sh.sheet_data.rows.length > 2
          (2..sh.sheet_data.rows.length - 1).each do |r|
            row = sh[r]
            next unless row
            nm = row[name_col]&.value.to_s.strip
            next if nm.empty? || nm == 'アドオンID名'
            addon_flag = addon_col ? row[addon_col]&.value.to_s.strip : ''
            pk = pack_col ? row[pack_col]&.value.to_s.strip.downcase : ''
            pk = 'ancient' if pk.empty?
            next if addon_flag == '無視' && !PACKS.key?(pk)
            raise "Invalid pack '#{pk}' for '#{nm}' in #{cat}/parameters.xlsx" unless PACKS.key?(pk)
            mapping[nm] = pk
          end
        end
      end
    end

    @excel_pack_cache[cat] = mapping
  end

  def resolve_pack_for_file(file)
    exp = File.expand_path(file)
    return @file_pack_cache[exp] if @file_pack_cache.key?(exp)

    cat = category_for(exp)
    if cat == 'goods'
      @file_pack_cache[exp] = 'goods'
      return 'goods'
    end

    excel_packs = cat ? load_excel_packs(cat) : {}
    found_packs = Set.new
    if File.exist?(exp)
      File.readlines(exp, encoding: 'utf-8').each do |line|
        if line =~ /^name=(.+)$/
          nm = $1.strip
          found_packs << (excel_packs[nm] || 'ancient')
        end
      end
    end

    if found_packs.empty? && exp.end_with?('.dat')
      datt_file = exp.sub(/\.dat$/, '.datt')
      if File.exist?(datt_file)
        File.readlines(datt_file, encoding: 'utf-8').each do |line|
          if line =~ /^name=(.+)$/
            nm = $1.strip
            found_packs << (excel_packs[nm] || 'ancient')
          end
        end
      end
    end

    if found_packs.size > 1
      raise "Mixed packs (#{found_packs.to_a.join(', ')}) inside single file: #{file}. Split files by pack."
    end

    resolved = found_packs.first || 'ancient'
    @file_pack_cache[exp] = resolved
  end

  def pack_selected?(pack)
    @selected_packs.include?(pack)
  end

  def makedat
    puts "=== Step: Generating DAT and TAB files from DATT ==="
    makedat_tool = MakeDat.new

    CATEGORIES.each do |cat|
      cat_dir = File.join(@base_dir, cat)
      next unless Dir.exist?(cat_dir)

      Dir.glob("#{cat_dir}/**/*.datt").each do |datt_file|
        next if master_datt?(datt_file)
        pack = resolve_pack_for_file(datt_file)
        next unless pack_selected?(pack)

        dat_file = datt_file.sub(/\.datt$/, '.dat')
        jatab_file = datt_file.sub(/\.datt$/, '.jatab')

        deps = collect_dependencies(datt_file)
        dat_mtime = File.exist?(dat_file) ? File.mtime(dat_file) : Time.at(0)
        jatab_mtime = File.exist?(jatab_file) ? File.mtime(jatab_file) : Time.at(0)
        oldest_mtime = [dat_mtime, jatab_mtime].min

        needs_rebuild = deps.any? { |dep| !File.exist?(dep) || File.mtime(dep) > oldest_mtime }
        if needs_rebuild || !File.exist?(dat_file)
          rel_datt = datt_file.sub(@base_dir + '/', '')
          puts "  makedat [#{pack}]: #{rel_datt}"
          makedat_tool.create_dat(datt_file)
        end
      end
    end
  end

  def collect_dependencies(datt_file)
    dependencies = [datt_file]
    return dependencies unless File.exist?(datt_file)

    File.readlines(datt_file, encoding: 'utf-8').each do |line|
      case line
      when /^%require\s+['"](.*)['"]/
        req_file = File.expand_path($1, File.dirname(datt_file))
        dependencies += collect_dependencies(req_file)
      when /^%require_excel\s+['"](.*)['"]/
        req_file = File.expand_path($1, File.dirname(datt_file))
        dependencies << req_file
      when /^%require_ruby\s+['"](.*)['"]/
        req_file = File.expand_path($1, File.dirname(datt_file))
        dependencies << req_file
      end
    end
    dependencies.uniq
  end

  def validate_unique_dat_objects
    seen = Hash.new { |h, k| h[k] = [] }
    CATEGORIES.each do |cat|
      cat_dir = File.join(@base_dir, cat)
      next unless Dir.exist?(cat_dir)

      Dir.glob("#{cat_dir}/**/*.dat").sort.each do |dat_file|
        content = File.read(dat_file, encoding: 'utf-8')
        content.split(/^\s*---+\s*$/).each do |block|
          next unless block =~ /^obj=(.+)$/
          obj = $1.strip
          rel_dat = dat_file.sub(@base_dir + '/', '')
          block.scan(/^name=(.+)$/).map { |m| m[0].strip }.uniq.each do |nm|
            seen["#{obj}:#{nm}"] << rel_dat
          end
        end
      end
    end

    dups = seen.select { |_, files| files.size > 1 }
    unless dups.empty?
      details = dups.sort.map { |key, files| "  #{key} -> #{files.join(' | ')}" }.join("\n")
      raise "Duplicate obj:name definitions found across .dat files:\n#{details}"
    end
  end

  def makeobj
    puts "=== Step: Validating unique object names across .dat files ==="
    validate_unique_dat_objects

    puts "=== Step: Compiling PAK files with makeobj -> build_staging/<pack> ==="
    makeobj_tool = Makeobj.new

    CATEGORIES.each do |cat|
      cat_dir = File.join(@base_dir, cat)
      next unless Dir.exist?(cat_dir)

      Dir.glob("#{cat_dir}/**/*.dat").each do |dat_file|
        pack = resolve_pack_for_file(dat_file)
        next unless pack_selected?(pack)

        pack_staging = File.join(@build_staging, pack)
        FileUtils.mkdir_p(pack_staging)

        base_name = File.basename(dat_file, '.dat')
        pak_file = File.join(pack_staging, "#{base_name}.pak")

        has_obj = File.read(dat_file, encoding: 'utf-8') =~ /^obj=/
        unless has_obj
          if File.exist?(pak_file)
            File.delete(pak_file)
            puts "  removed stale ignored [#{pack}]: build_staging/#{pack}/#{base_name}.pak"
          else
            puts "  skipping empty/ignored [#{pack}]: #{dat_file.sub(@base_dir + '/', '')}"
          end
          next
        end

        deps = collect_dat_dependencies(dat_file)
        pak_mtime = File.exist?(pak_file) ? File.mtime(pak_file) : Time.at(0)
        needs_rebuild = deps.any? { |dep| !File.exist?(dep) || File.mtime(dep) > pak_mtime }

        if needs_rebuild || !File.exist?(pak_file)
          rel_dat = dat_file.sub(@base_dir + '/', '')
          puts "  makeobj [#{pack}]: #{rel_dat} -> build_staging/#{pack}/#{base_name}.pak"
          makeobj_tool.create_pak(dat_file, DEFAULT_PAK_SIZE, pak_file)
        end
      end
    end
  end

  def collect_dat_dependencies(dat_file)
    dependencies = [dat_file]
    return dependencies unless File.exist?(dat_file)

    dat_dir = File.dirname(dat_file)
    File.readlines(dat_file, encoding: 'utf-8').each do |line|
      if line =~ /^\w+(\[[a-zA-Z0-9-]+\])*\s*=\s*(> )?([^,.]+)\.\d+\.\d+/
        img_base = $3.strip
        png_path = File.join(dat_dir, "#{img_base}.png")
        dependencies << png_path if File.exist?(png_path)
      end
    end
    dependencies.uniq
  end

  def merge
    puts "=== Step: Merging PAK files -> build/JP_Historical_*.pak ==="
    FileUtils.mkdir_p(@build_dir)
    makeobj_tool = Makeobj.new

    @selected_packs.each do |pack|
      pack_staging = File.join(@build_staging, pack)
      source_paks = Dir.exist?(pack_staging) ? Dir.glob("#{pack_staging}/*.pak").sort : []

      if source_paks.empty?
        puts "  [#{pack}] Info: No staging pak files in build_staging/#{pack}/, skipping merge."
        next
      end

      target_name = PACKS[pack]
      target_pak = File.join(@build_dir, target_name)
      makeobj_tool.merge_paks(target_pak, source_paks)
    end
  end

  def write_tab_file(target_path, source_files)
    File.open(target_path, 'w', encoding: 'utf-8') do |out|
      out.print '§'
      source_files.uniq.each do |f|
        next unless File.exist?(f)
        File.readlines(f, encoding: 'utf-8').each do |line|
          out.puts line.chomp
        end
      end
    end
  end

  def maketab
    puts "=== Step: Generating per-pack translation tabs -> build/text/ ==="
    FileUtils.mkdir_p(@build_text_dir)

    if pack_selected?('goods')
      base_ja = File.join(@base_dir, 'text', 'ja.tab')
      base_en = File.join(@base_dir, 'text', 'en.tab')
      if File.exist?(base_ja)
        tja = File.join(@build_text_dir, 'ja.historical_goods.tab')
        write_tab_file(tja, [base_ja])
        puts "  Created: build/text/ja.historical_goods.tab (#{File.size(tja)} bytes)"
      end
      if File.exist?(base_en)
        ten = File.join(@build_text_dir, 'en.historical_goods.tab')
        write_tab_file(ten, [base_en])
        puts "  Created: build/text/en.historical_goods.tab (#{File.size(ten)} bytes)"
      end
    end

    %w[ancient feudal].each do |pack|
      next unless pack_selected?(pack)

      jatab_files = []
      entab_files = []

      CATEGORIES.each do |cat|
        next if cat == 'goods'
        cat_dir = File.join(@base_dir, cat)
        next unless Dir.exist?(cat_dir)

        Dir.glob("#{cat_dir}/**/*.jatab").sort.each do |jf|
          datt_file = jf.sub(/\.jatab$/, '.datt')
          dat_file = jf.sub(/\.jatab$/, '.dat')
          ref = File.exist?(datt_file) ? datt_file : dat_file
          jatab_files << jf if resolve_pack_for_file(ref) == pack
        end

        Dir.glob("#{cat_dir}/**/*.entab").sort.each do |ef|
          datt_file = ef.sub(/\.entab$/, '.datt')
          dat_file = ef.sub(/\.entab$/, '.dat')
          ref = File.exist?(datt_file) ? datt_file : dat_file
          entab_files << ef if resolve_pack_for_file(ref) == pack
        end
      end

      if jatab_files.empty? && entab_files.empty?
        puts "  [#{pack}] Info: No translation fragments for #{pack}, skipping tabs."
        next
      end

      unless jatab_files.empty?
        tja = File.join(@build_text_dir, "ja.historical_#{pack}.tab")
        write_tab_file(tja, jatab_files)
        puts "  Created: build/text/ja.historical_#{pack}.tab (#{File.size(tja)} bytes)"
      end
      unless entab_files.empty?
        ten = File.join(@build_text_dir, "en.historical_#{pack}.tab")
        write_tab_file(ten, entab_files)
        puts "  Created: build/text/en.historical_#{pack}.tab (#{File.size(ten)} bytes)"
      end
    end
  end

  def clean
    puts "=== Cleaning generated files (#{@selected_packs.join(', ')}) ==="
    CATEGORIES.each do |cat|
      cat_dir = File.join(@base_dir, cat)
      next unless Dir.exist?(cat_dir)

      Dir.glob("#{cat_dir}/**/*.dat").each do |dat_file|
        datt_file = dat_file.sub(/\.dat$/, '.datt')
        next unless File.exist?(datt_file)
        next unless pack_selected?(resolve_pack_for_file(datt_file))
        puts "  Removing: #{dat_file.sub(@base_dir + '/', '')}"
        File.delete(dat_file)
      end

      %w[jatab entab].each do |ext|
        Dir.glob("#{cat_dir}/**/*.#{ext}").each do |tf|
          datt_file = tf.sub(/\.#{ext}$/, '.datt')
          dat_file = tf.sub(/\.#{ext}$/, '.dat')
          ref = File.exist?(datt_file) ? datt_file : dat_file
          if !File.exist?(ref) || pack_selected?(resolve_pack_for_file(ref))
            File.delete(tf)
          end
        end
      end
    end

    # Remove legacy root-level staging paks & merged pak
    FileUtils.rm_rf(Dir.glob("#{@build_staging}/*.pak")) if Dir.exist?(@build_staging)
    legacy_all = File.join(@build_dir, 'JP_Historical_all.pak')
    File.delete(legacy_all) if File.exist?(legacy_all)

    @selected_packs.each do |pack|
      pack_staging = File.join(@build_staging, pack)
      if Dir.exist?(pack_staging)
        puts "  Cleaning build_staging/#{pack}/"
        FileUtils.rm_rf(Dir.glob("#{pack_staging}/*.pak"))
      end
      pak_out = File.join(@build_dir, PACKS[pack])
      File.delete(pak_out) if File.exist?(pak_out)

      ["ja.historical_#{pack}.tab", "en.historical_#{pack}.tab"].each do |tn|
        tp = File.join(@build_text_dir, tn)
        File.delete(tp) if File.exist?(tp)
      end
    end

    # Clean legacy tab filenames if cleaning all
    if @selected_packs.size == PACKS.size && Dir.exist?(@build_text_dir)
      %w[ja.historical.tab en.tab].each do |legacy_tab|
        lp = File.join(@build_text_dir, legacy_tab)
        File.delete(lp) if File.exist?(lp)
      end
    end
    puts "Clean finished."
  end
end

if __FILE__ == $0
  Make.new.run(ARGV)
end
