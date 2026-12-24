# frozen_string_literal: true

module ProductTaxonomy
  module Serializers
    module ReturnReason
      module Docs
        module SearchSerializer
          class << self
            def serialize_all(locale: "en")
              ProductTaxonomy::ReturnReason.all.map { serialize(_1, locale:) }
            end

            # @param [ReturnReason] return_reason
            # @return [Hash]
            def serialize(return_reason, locale: "en")
              {
                "searchIdentifier" => return_reason.handle,
                "title" => return_reason.name(locale:),
                "url" => "?returnReasonHandle=#{CGI.escapeURIComponent(return_reason.handle)}",
                "return_reason" => {
                  "handle" => return_reason.handle,
                  "name" => return_reason.name(locale:),
                  "description" => return_reason.description(locale:),
                },
              }
            end
          end
        end
      end
    end
  end
end
