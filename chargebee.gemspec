Gem::Specification.new do |s|
  s.specification_version = 2 if s.respond_to? :specification_version=
  s.required_rubygems_version = Gem::Requirement.new(">= 0") if s.respond_to? :required_rubygems_version=
  s.rubygems_version = '1.3.5'
  s.required_ruby_version = '>= 1.9.3'
  s.name              = 'chargebee'
  s.version           = '2.86.0'
  s.date              = '2026-12-25'
  s.summary     = "Ruby client for Chargebee API."
  s.description = "Subscription Billing - Simple. Secure. Affordable. More details at www.chargebee.com."
  s.metadata = {
    "changelog_uri" => "https://github.com/chargebee/chargebee-ruby/blob/master/CHANGELOG.md"
  }

  s.authors = ['Rajaraman S', 'Thiyagarajan T']
  s.email = ['rr@chargebee.com', 'thiyagu@chargebee.com']
  s.homepage = 'https://apidocs.chargebee.com/docs/api?lang=ruby'
  s.license = 'MIT'

  s.require_paths = %w[lib]

  s.rdoc_options = ["--charset=UTF-8"]
  s.extra_rdoc_files = %w[README.md LICENSE]

  s.add_dependency('cgi', '>=0.1.0', '<1.0.0')
  s.add_development_dependency('rspec', '~> 3.0.0')
  s.add_development_dependency('mocha')

  # = MANIFEST =
  s.files = %w[
    CHANGELOG.md
    Gemfile
    Gemfile.lock
    LICENSE
    Makefile
    OPENAPI_VERSION
    README.md
    README.rdoc
    Rakefile
    VERSION
    chargebee.gemspec
    lib/chargebee.rb
    lib/chargebee/environment.rb
    lib/chargebee/errors.rb
    lib/chargebee/list_result.rb
    lib/chargebee/models/addon.rb
    lib/chargebee/models/address.rb
    lib/chargebee/models/advance_invoice_schedule.rb
    lib/chargebee/models/alert.rb
    lib/chargebee/models/alert_status.rb
    lib/chargebee/models/allowed_value.rb
    lib/chargebee/models/applicability.rb
    lib/chargebee/models/applied_business_rule.rb
    lib/chargebee/models/applied_rule.rb
    lib/chargebee/models/apply_rule.rb
    lib/chargebee/models/async_response.rb
    lib/chargebee/models/async_response_list.rb
    lib/chargebee/models/attached_item.rb
    lib/chargebee/models/attribute.rb
    lib/chargebee/models/billing_configuration.rb
    lib/chargebee/models/billing_line_item.rb
    lib/chargebee/models/billing_metadata.rb
    lib/chargebee/models/brand.rb
    lib/chargebee/models/business_entity.rb
    lib/chargebee/models/business_entity_transfer.rb
    lib/chargebee/models/business_rule.rb
    lib/chargebee/models/business_ruleset.rb
    lib/chargebee/models/business_ruleset_rule.rb
    lib/chargebee/models/card.rb
    lib/chargebee/models/citation.rb
    lib/chargebee/models/collections_dispute.rb
    lib/chargebee/models/collections_payment_promise.rb
    lib/chargebee/models/collections_reminder_sequence.rb
    lib/chargebee/models/column_definition.rb
    lib/chargebee/models/comment.rb
    lib/chargebee/models/configuration.rb
    lib/chargebee/models/contact.rb
    lib/chargebee/models/contract_term.rb
    lib/chargebee/models/coupon.rb
    lib/chargebee/models/coupon_code.rb
    lib/chargebee/models/coupon_set.rb
    lib/chargebee/models/cpq_quote_signature.rb
    lib/chargebee/models/credit_note.rb
    lib/chargebee/models/credit_note_estimate.rb
    lib/chargebee/models/credit_rate.rb
    lib/chargebee/models/credit_rate_override.rb
    lib/chargebee/models/credit_unit.rb
    lib/chargebee/models/criteria_schema.rb
    lib/chargebee/models/criteria_value_schema.rb
    lib/chargebee/models/csv_tax_rule.rb
    lib/chargebee/models/currency.rb
    lib/chargebee/models/custom_data.rb
    lib/chargebee/models/custom_data_schema.rb
    lib/chargebee/models/customer.rb
    lib/chargebee/models/customer_entitlement.rb
    lib/chargebee/models/differential_price.rb
    lib/chargebee/models/discount.rb
    lib/chargebee/models/dispute.rb
    lib/chargebee/models/download.rb
    lib/chargebee/models/draft_estimate.rb
    lib/chargebee/models/draft_request.rb
    lib/chargebee/models/einvoice.rb
    lib/chargebee/models/email_attachment.rb
    lib/chargebee/models/email_conversation.rb
    lib/chargebee/models/email_log.rb
    lib/chargebee/models/email_message.rb
    lib/chargebee/models/entitlement.rb
    lib/chargebee/models/entitlement_override.rb
    lib/chargebee/models/estimate.rb
    lib/chargebee/models/event.rb
    lib/chargebee/models/execution.rb
    lib/chargebee/models/export.rb
    lib/chargebee/models/feature.rb
    lib/chargebee/models/filter_condition.rb
    lib/chargebee/models/gateway_error_detail.rb
    lib/chargebee/models/gateway_payment_method_token.rb
    lib/chargebee/models/gateway_request_log.rb
    lib/chargebee/models/gateway_webhook_log.rb
    lib/chargebee/models/gift.rb
    lib/chargebee/models/grant_block.rb
    lib/chargebee/models/group_by_attribute.rb
    lib/chargebee/models/group_by_recommendation.rb
    lib/chargebee/models/hierarchy.rb
    lib/chargebee/models/hosted_page.rb
    lib/chargebee/models/impacted_customer.rb
    lib/chargebee/models/impacted_item.rb
    lib/chargebee/models/impacted_item_price.rb
    lib/chargebee/models/impacted_subscription.rb
    lib/chargebee/models/in_app_subscription.rb
    lib/chargebee/models/invoice.rb
    lib/chargebee/models/invoice_estimate.rb
    lib/chargebee/models/invoice_retry_context.rb
    lib/chargebee/models/item.rb
    lib/chargebee/models/item_entitlement.rb
    lib/chargebee/models/item_family.rb
    lib/chargebee/models/item_price.rb
    lib/chargebee/models/ledger_account_balance.rb
    lib/chargebee/models/ledger_entry.rb
    lib/chargebee/models/ledger_operation.rb
    lib/chargebee/models/metadata.rb
    lib/chargebee/models/meter.rb
    lib/chargebee/models/meter_configuration.rb
    lib/chargebee/models/metered_feature.rb
    lib/chargebee/models/model.rb
    lib/chargebee/models/non_subscription.rb
    lib/chargebee/models/offer_event.rb
    lib/chargebee/models/offer_fulfillment.rb
    lib/chargebee/models/omnichannel_one_time_order.rb
    lib/chargebee/models/omnichannel_one_time_order_item.rb
    lib/chargebee/models/omnichannel_subscription.rb
    lib/chargebee/models/omnichannel_subscription_item.rb
    lib/chargebee/models/omnichannel_subscription_item_metric.rb
    lib/chargebee/models/omnichannel_subscription_item_offer.rb
    lib/chargebee/models/omnichannel_subscription_item_scheduled_change.rb
    lib/chargebee/models/omnichannel_transaction.rb
    lib/chargebee/models/order.rb
    lib/chargebee/models/organization_detail.rb
    lib/chargebee/models/payment_intent.rb
    lib/chargebee/models/payment_reference_number.rb
    lib/chargebee/models/payment_schedule.rb
    lib/chargebee/models/payment_schedule_estimate.rb
    lib/chargebee/models/payment_schedule_scheme.rb
    lib/chargebee/models/payment_source.rb
    lib/chargebee/models/payment_voucher.rb
    lib/chargebee/models/personalized_offer.rb
    lib/chargebee/models/plan.rb
    lib/chargebee/models/portal_session.rb
    lib/chargebee/models/preference.rb
    lib/chargebee/models/preference_definition.rb
    lib/chargebee/models/preference_variant.rb
    lib/chargebee/models/price_ramp.rb
    lib/chargebee/models/price_variant.rb
    lib/chargebee/models/pricing_page_session.rb
    lib/chargebee/models/private_note.rb
    lib/chargebee/models/promotional_credit.rb
    lib/chargebee/models/promotional_grant.rb
    lib/chargebee/models/purchase.rb
    lib/chargebee/models/quote.rb
    lib/chargebee/models/quote_entitlement.rb
    lib/chargebee/models/quote_line_group.rb
    lib/chargebee/models/quoted_charge.rb
    lib/chargebee/models/quoted_delta_ramp.rb
    lib/chargebee/models/quoted_ramp.rb
    lib/chargebee/models/quoted_subscription.rb
    lib/chargebee/models/ramp.rb
    lib/chargebee/models/ramp_interval.rb
    lib/chargebee/models/recorded_purchase.rb
    lib/chargebee/models/resource_migration.rb
    lib/chargebee/models/retry_segment.rb
    lib/chargebee/models/rule.rb
    lib/chargebee/models/site_migration_detail.rb
    lib/chargebee/models/subscription.rb
    lib/chargebee/models/subscription_credit_rate.rb
    lib/chargebee/models/subscription_entitlement.rb
    lib/chargebee/models/subscription_entitlements_created_detail.rb
    lib/chargebee/models/subscription_entitlements_updated_detail.rb
    lib/chargebee/models/subscription_estimate.rb
    lib/chargebee/models/tax_withheld.rb
    lib/chargebee/models/third_party_payment_method.rb
    lib/chargebee/models/time_machine.rb
    lib/chargebee/models/token.rb
    lib/chargebee/models/transaction.rb
    lib/chargebee/models/unbilled_charge.rb
    lib/chargebee/models/usage.rb
    lib/chargebee/models/usage_charge.rb
    lib/chargebee/models/usage_event.rb
    lib/chargebee/models/usage_file.rb
    lib/chargebee/models/usage_summary.rb
    lib/chargebee/models/value_schema.rb
    lib/chargebee/models/vaulted_payment_method.rb
    lib/chargebee/models/virtual_bank_account.rb
    lib/chargebee/models/webhook_endpoint.rb
    lib/chargebee/native_request.rb
    lib/chargebee/request.rb
    lib/chargebee/rest.rb
    lib/chargebee/result.rb
    lib/chargebee/telemetry/request_telemetry_context.rb
    lib/chargebee/telemetry/request_telemetry_error.rb
    lib/chargebee/telemetry/request_telemetry_result.rb
    lib/chargebee/telemetry/telemetry_adapter.rb
    lib/chargebee/telemetry/telemetry_attribute_keys.rb
    lib/chargebee/telemetry/telemetry_support.rb
    lib/chargebee/telemetry_executor.rb
    lib/chargebee/util.rb
    lib/ssl/ca-certs.crt
    spec/chargebee/ca_cert_store_spec.rb
    spec/chargebee/list_result_spec.rb
    spec/chargebee/native_request_spec.rb
    spec/chargebee/request_telemetry_spec.rb
    spec/chargebee/telemetry_executor_spec.rb
    spec/chargebee/telemetry_support_spec.rb
    spec/chargebee_spec.rb
    spec/errors_spec.rb
    spec/sample_response.rb
    spec/spec_helper.rb
  ]
  # = MANIFEST =

  s.test_files = s.files.select { |path| path =~ /^spec\/.*\.rb/ }
end
