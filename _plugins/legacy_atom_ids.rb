# frozen_string_literal: true

# Keep the published Atom IDs when removing the trailing slash from site.url.
# Change only jekyll-feed's ID expressions, before article content is inserted.
Jekyll::Hooks.register :pages, :pre_render do |page, _payload|
  next unless page.url == page.site.config.dig("feed", "path")

  page.content = page.content.gsub(%r{<id>.*?</id>}) do |id|
    id.sub("| absolute_url", "| relative_url | prepend: '/' | prepend: site.url")
  end
end
