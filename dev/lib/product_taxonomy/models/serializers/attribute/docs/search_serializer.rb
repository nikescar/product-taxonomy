# frozen_string_literal: true

module ProductTaxonomy
  module Serializers
    module Attribute
      module Docs
        module SearchSerializer
          class << self
            def serialize_all(locale: "en")
              ProductTaxonomy::Attribute.all.sort_by { _1.name(locale:) }.map do |attribute|
                serialize(attribute, locale:)
              end
            end

            # @param [Attribute] attribute
            # @return [Hash]
            def serialize(attribute, locale: "en")
              {
                "searchIdentifier" => attribute.handle,
                "title" => attribute.name(locale:),
                "url" => "?attributeHandle=#{attribute.handle}",
                "attribute" => {
                  "handle" => attribute.handle,
                },
              }
            end
          end
        end
      end
    end
  end
end
