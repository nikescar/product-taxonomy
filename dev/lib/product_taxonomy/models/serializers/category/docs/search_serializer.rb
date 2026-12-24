# frozen_string_literal: true

module ProductTaxonomy
  module Serializers
    module Category
      module Docs
        module SearchSerializer
          class << self
            def serialize_all(locale: "en")
              ProductTaxonomy::Category.all_depth_first.map { serialize(_1, locale:) }
            end

            # @param [Category] category
            # @return [Hash]
            def serialize(category, locale: "en")
              {
                "searchIdentifier" => category.gid,
                "title" => category.full_name(locale:),
                "url" => "?categoryId=#{CGI.escapeURIComponent(category.gid)}",
                "category" => {
                  "id" => category.gid,
                  "name" => category.name(locale:),
                  "fully_qualified_type" => category.full_name(locale:),
                  "depth" => category.level,
                },
              }
            end
          end
        end
      end
    end
  end
end
