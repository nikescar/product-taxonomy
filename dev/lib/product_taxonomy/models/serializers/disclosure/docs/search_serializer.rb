# frozen_string_literal: true

module ProductTaxonomy
  module Serializers
    module Disclosure
      module Docs
        module SearchSerializer
          class << self
            def serialize_all(locale: "en")
              ProductTaxonomy::Disclosure.all.map { serialize(_1, locale:) }
            end

            # @param [Disclosure] disclosure
            # @return [Hash]
            def serialize(disclosure, locale: "en")
              {
                "searchIdentifier" => disclosure.public_id,
                "title" => disclosure.name(locale:),
                "url" => "?disclosureId=#{CGI.escapeURIComponent(disclosure.public_id)}",
                "disclosure" => {
                  "public_id" => disclosure.public_id,
                  "name" => disclosure.name(locale:),
                  "description" => disclosure.description(locale:),
                },
              }
            end
          end
        end
      end
    end
  end
end
