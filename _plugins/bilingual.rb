# English posts are a separate collection, so existing Chinese URLs, pagination,
# categories and feeds remain unchanged. No translation service runs at build time.
module BilingualBlog
  class PairTranslations < Jekyll::Generator
    safe true
    priority :high

    def generate(site)
      originals = site.posts.docs.to_h { |post| [post.relative_path.sub(%r{^/}, ''), post] }
      translations = site.collections.fetch('translations').docs
      paired = {}
      translations.reject! do |translation|
        key = translation.data['translation_of']
        source = originals[key]
        # A draft, future or unpublished source must never leak through its translation.
        next true unless source && site.publisher.publish?(source)
        raise "Duplicate English translation for #{key}" if paired.key?(key)
        paired[key] = translation
        translation.data.merge!(
          'lang' => 'en', 'locale' => 'en', 'layout' => 'post',
          'permalink' => "/en#{source.url}", 'original_url' => source.url,
          'alternate_url' => source.url, 'alternate_lang' => 'zh-CN',
          'date' => source.date, 'categories' => source.data['categories'],
          'tags' => source.data['tags'], 'travel_id' => source.data['travel_id']
        )
        source.data.merge!(
          'lang' => 'zh-CN', 'locale' => 'cn',
          'alternate_url' => "/en#{source.url}", 'alternate_lang' => 'en'
        )
        false
      end
      translations.sort_by!(&:date)
      translations.each_with_index do |post, index|
        post.data['previous'] = index.positive? ? translations[index - 1] : nil
        post.data['next'] = translations[index + 1]
      end
      site.config['english_posts'] = translations.reverse
      %w[categories tags].each do |taxonomy|
        groups = Hash.new { |hash, key| hash[key] = [] }
        translations.reverse.each do |post|
          Array(post.data[taxonomy]).each { |label| groups[label.to_s] << post }
        end
        site.config["english_#{taxonomy}"] = groups.sort_by { |label, _| label.downcase }.to_h
      end
      site.config['translation_urls'] = paired.transform_values { |post| post.data['permalink'] }
        .transform_keys { |key| originals.fetch(key).url }
    end
  end

  # Pagination generates new pages after our collection has been paired.
  # Match the final URLs, including numbered pages, just before rendering.
  Jekyll::Hooks.register :site, :pre_render do |site|
    pages = site.pages.to_h { |page| [page.url.delete_suffix('index.html'), page] }
    pages.each do |url, english|
      next unless url.start_with?('/en/')
      original_url = url.delete_prefix('/en')
      chinese = pages[original_url]
      next unless chinese
      english.data.merge!('alternate_url' => original_url, 'alternate_lang' => 'zh-CN')
      chinese.data.merge!('alternate_url' => url, 'alternate_lang' => 'en')
    end
  end

  module Filters
    # Rewrite only known post links in English article bodies. Assets, external
    # links and anchored links (whose heading IDs may differ) remain untouched.
    def translated_links(html, lang)
      return html unless lang == 'en'
      site = @context.registers[:site]
      urls = site.config.fetch('translation_urls', {})
      origin = site.config['url'].to_s.sub(%r{/$}, '')
      base = site.config['baseurl'].to_s
      html.gsub(/href=(["'])([^"']+)\1/) do |attribute|
        quote, href = Regexp.last_match(1), Regexp.last_match(2)
        path = href.start_with?(origin + '/') ? href.delete_prefix(origin) : href
        path = path.delete_prefix(base) unless base.empty?
        translated = urls[path] || urls[path + '/']
        translated ? "href=#{quote}#{base}#{translated}#{quote}" : attribute
      end
    end

    def taxonomy_label(label, lang)
      return label unless lang == 'en'
      @context.registers[:site].data.fetch('taxonomy_en', {}).fetch(label, label)
    end
  end
end
Liquid::Template.register_filter(BilingualBlog::Filters)
