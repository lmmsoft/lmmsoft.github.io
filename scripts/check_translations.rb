# Run from the repository root after a production build, with an empty baseurl.
require 'yaml'
require 'date'
require 'rexml/document'
require 'uri'
require 'set'

def read_post(path)
  _, yaml, body = File.read(path, encoding: 'UTF-8').split(/^---\s*$/, 3)
  raise "Missing front matter in #{path}" unless body
  [YAML.safe_load(yaml, permitted_classes: [Date, Time]), body]
end

def check_page(url, lang, other)
  path = "_site#{url}index.html"
  html = File.read(path)
  raise "Wrong language on #{url}" unless html.include?(%(<html lang="#{lang}">))
  switch = html[/<nav class="language-switch".*?<\/nav>/m]
  raise "Wrong language switch on #{url}" unless switch&.include?(%(href="#{other}"))
  alternates = html.scan(/<link rel="alternate" hreflang="([^"]+)" href="([^"]+)"/)
  other_lang = lang == 'en' ? 'zh-CN' : 'en'
  paths = alternates.map { |language, href| [language, URI.parse(href).path] }
  raise "Wrong alternate URLs on #{url}" unless paths.sort == [[lang, url], [other_lang, other]].sort
  html
end

originals = Dir['_posts/**/*.{html,md,markdown}']
translations = Dir['_translations/**/*.{html,md,markdown}']
expected = Set.new
missing = []
originals.each do |source|
  path = source.sub('_posts/', '_translations/')
  unless File.file?(path)
    missing << source
    next
  end
  zh, original = read_post(source)
  en, translated = read_post(path)
  raise "Wrong translation_of in #{path}" unless en['translation_of'] == source
  raise "Wrong language in #{path}" unless en['lang'] == 'en' && en['locale'] == 'en'
  raise "Missing title in #{path}" if en['title'].to_s.strip.empty?
  raise "Missing body in #{path}" if !original.strip.empty? && translated.strip.empty?
  raise "Different publication status in #{path}" unless zh.fetch('published', true) == en.fetch('published', true)
  raise "Different excerpt marker count in #{path}" unless original.scan('<!--more-->').size == translated.scan('<!--more-->').size
  url = zh.fetch('permalink')
  if zh['published'] == false
    raise "Leaked unpublished post at #{url}" if File.file?("_site/en#{url}index.html")
    next
  end
  raise "Duplicate permalink: #{url}" unless expected.add?("/en#{url}")
  check_page(url, 'zh-CN', "/en#{url}")
  check_page("/en#{url}", 'en', url)
end
travel = File.read('_site/travel/index.html')
english_travel = File.read('_site/en/travel/index.html')
def travel_links(html)
  html.scan(/<ul class="travel-posts-list">(.*?)<\/ul>/m).flat_map do |list|
    list.first.scan(/<a href="([^"]+)"/).flatten
  end
end
expected_travel = travel_links(travel).map { |url| "/en#{url}" }.select { |url| expected.include?(url) }
raise 'Incorrect related posts on the English travel page' unless travel_links(english_travel).sort == expected_travel.sort
raise 'Unequal trip counts' unless travel.scan('class="travel-entry"').size == english_travel.scan('class="travel-entry"').size

orphaned = translations.reject { |path| originals.include?(path.sub('_translations/', '_posts/')) }
raise "Orphaned translations: #{orphaned.join(', ')}" unless orphaned.empty?
%w[/ /home/ /archives/ /category/ /tags/ /guestbook/ /about/ /list/ /travel/].each do |url|
  check_page(url, 'zh-CN', "/en#{url}")
  check_page("/en#{url}", 'en', url)
end
archive = File.read('_site/en/archives/index.html').scan(/&raquo; <a href="([^"]+)"/).flatten
zh_archive = File.read('_site/archives/index.html').scan(/&raquo; <a href="([^"]+)"/).flatten
zh_expected = originals.filter_map do |source|
  data, = read_post(source)
  data.fetch('permalink') unless data['published'] == false
end
raise 'Incorrect or duplicate entries in Chinese archive' unless zh_archive.sort == zh_expected.sort
feed = REXML::Document.new(File.read('_site/en/feed.xml'))
links = feed.get_elements('rss/channel/item/link').map { |link| URI.parse(link.text).path }
home = ['_site/en/index.html', *Dir['_site/en/page/*/index.html']].flat_map do |file|
  url = file.delete_prefix('_site').delete_suffix('index.html')
  html = check_page(url, 'en', url.delete_prefix('/en'))
  check_page(url.delete_prefix('/en'), 'zh-CN', url)
  html.scan(/class="post-link" href="([^"]+)"/).flatten
end
{ 'archive' => archive, 'feed' => links, 'paginator' => home }.each do |name, urls|
  raise "Incorrect or duplicate entries in English #{name}" unless urls.sort == expected.to_a.sort
end
puts "#{translations.size}/#{originals.size} sources paired, #{expected.size} published English posts."
# A legacy article has no English edition. Check the fallback explicitly.
chinese_only = '_posts/2025/2025-06-04-acw_sc__v2.md'
if missing.delete(chinese_only)
  data, = read_post(chinese_only)
  html = File.read("_site#{data.fetch('permalink')}index.html")
  switch = html[/<nav class="language-switch".*?<\/nav>/m]
  raise 'Missing English home fallback' unless switch&.include?('href="/en/"') && switch.include?('English home')
  puts "Chinese only: #{chinese_only}"
end
unless missing.empty?
  warn "Missing translations (#{missing.size}):\n#{missing.join("\n")}"
  exit 1
end
