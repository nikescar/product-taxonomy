# frozen_string_literal: true

# Generates a locale-specific index page for every version × locale pair.
# Output: /releases/<version>/<locale>/index.html
# The categories layout reads page.locale to seed the JS locale switcher.
class LocalePageGenerator < Jekyll::Generator
  safe true

  LOCALES = %w[zh-CN zh-TW ko fr es de it ru].freeze

  def generate(site)
    site.data.each_key do |version|
      next unless site.data[version].is_a?(Hash) && site.data[version]["attributes"].is_a?(Array)

      LOCALES.each do |locale|
        site.pages << LocalePage.new(site, version, locale)
      end
    end
  end
end

class LocalePage < Jekyll::PageWithoutAFile
  def initialize(site, version, locale)
    @site = site
    @base = site.source
    @dir  = File.join("releases", version, locale)
    @name = "index.html"

    process(@name)
    self.data ||= {}
    self.data.merge!(
      "layout"                => "categories",
      "title"                 => version,
      "target"                => version,
      "locale"                => locale,
      "permalink"             => "/releases/#{version}/#{locale}/",
      "include_in_release_list" => false,
    )
    self.content = ""
  end
end
