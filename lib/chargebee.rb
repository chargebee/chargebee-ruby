require File.dirname(__FILE__) + '/chargebee/environment'
require File.dirname(__FILE__) + '/chargebee/native_request'
require File.dirname(__FILE__) + '/chargebee/util'
require File.dirname(__FILE__) + '/chargebee/request'
require File.dirname(__FILE__) + '/chargebee/result'
require File.dirname(__FILE__) + '/chargebee/list_result'

require File.dirname(__FILE__) + '/chargebee/errors'

require File.dirname(__FILE__) + '/chargebee/telemetry/telemetry_attribute_keys'
require File.dirname(__FILE__) + '/chargebee/telemetry/request_telemetry_context'
require File.dirname(__FILE__) + '/chargebee/telemetry/request_telemetry_error'
require File.dirname(__FILE__) + '/chargebee/telemetry/request_telemetry_result'
require File.dirname(__FILE__) + '/chargebee/telemetry/telemetry_adapter'
require File.dirname(__FILE__) + '/chargebee/telemetry/telemetry_support'
require File.dirname(__FILE__) + '/chargebee/telemetry_executor'

require File.dirname(__FILE__) + '/chargebee/models/model'
require File.dirname(__FILE__) + '/chargebee/models/addon'
require File.dirname(__FILE__) + '/chargebee/models/address'
require File.dirname(__FILE__) + '/chargebee/models/advance_invoice_schedule'
require File.dirname(__FILE__) + '/chargebee/models/alert'
require File.dirname(__FILE__) + '/chargebee/models/alert_status'
require File.dirname(__FILE__) + '/chargebee/models/allowed_value'
require File.dirname(__FILE__) + '/chargebee/models/applicability'
require File.dirname(__FILE__) + '/chargebee/models/applied_rule'
require File.dirname(__FILE__) + '/chargebee/models/apply_rule'
require File.dirname(__FILE__) + '/chargebee/models/async_response'
require File.dirname(__FILE__) + '/chargebee/models/async_response_list'
require File.dirname(__FILE__) + '/chargebee/models/attached_item'
require File.dirname(__FILE__) + '/chargebee/models/attribute'
require File.dirname(__FILE__) + '/chargebee/models/billing_configuration'
require File.dirname(__FILE__) + '/chargebee/models/billing_line_item'
require File.dirname(__FILE__) + '/chargebee/models/billing_metadata'
require File.dirname(__FILE__) + '/chargebee/models/brand'
require File.dirname(__FILE__) + '/chargebee/models/business_entity'
require File.dirname(__FILE__) + '/chargebee/models/business_entity_transfer'
require File.dirname(__FILE__) + '/chargebee/models/business_rule'
require File.dirname(__FILE__) + '/chargebee/models/business_ruleset'
require File.dirname(__FILE__) + '/chargebee/models/business_ruleset_rule'
require File.dirname(__FILE__) + '/chargebee/models/card'
require File.dirname(__FILE__) + '/chargebee/models/citation'
require File.dirname(__FILE__) + '/chargebee/models/collections_dispute'
require File.dirname(__FILE__) + '/chargebee/models/collections_payment_promise'
require File.dirname(__FILE__) + '/chargebee/models/collections_reminder_sequence'
require File.dirname(__FILE__) + '/chargebee/models/column_definition'
require File.dirname(__FILE__) + '/chargebee/models/comment'
require File.dirname(__FILE__) + '/chargebee/models/configuration'
require File.dirname(__FILE__) + '/chargebee/models/contact'
require File.dirname(__FILE__) + '/chargebee/models/contract_term'
require File.dirname(__FILE__) + '/chargebee/models/coupon'
require File.dirname(__FILE__) + '/chargebee/models/coupon_code'
require File.dirname(__FILE__) + '/chargebee/models/coupon_set'
require File.dirname(__FILE__) + '/chargebee/models/cpq_quote_signature'
require File.dirname(__FILE__) + '/chargebee/models/credit_note'
require File.dirname(__FILE__) + '/chargebee/models/credit_note_estimate'
require File.dirname(__FILE__) + '/chargebee/models/credit_rate'
require File.dirname(__FILE__) + '/chargebee/models/credit_rate_override'
require File.dirname(__FILE__) + '/chargebee/models/credit_unit'
require File.dirname(__FILE__) + '/chargebee/models/criteria_schema'
require File.dirname(__FILE__) + '/chargebee/models/criteria_value_schema'
require File.dirname(__FILE__) + '/chargebee/models/currency'
require File.dirname(__FILE__) + '/chargebee/models/custom_data'
require File.dirname(__FILE__) + '/chargebee/models/custom_data_schema'
require File.dirname(__FILE__) + '/chargebee/models/customer'
require File.dirname(__FILE__) + '/chargebee/models/customer_entitlement'
require File.dirname(__FILE__) + '/chargebee/models/differential_price'
require File.dirname(__FILE__) + '/chargebee/models/discount'
require File.dirname(__FILE__) + '/chargebee/models/dispute'
require File.dirname(__FILE__) + '/chargebee/models/download'
require File.dirname(__FILE__) + '/chargebee/models/draft_request'
require File.dirname(__FILE__) + '/chargebee/models/einvoice'
require File.dirname(__FILE__) + '/chargebee/models/email_attachment'
require File.dirname(__FILE__) + '/chargebee/models/email_conversation'
require File.dirname(__FILE__) + '/chargebee/models/email_log'
require File.dirname(__FILE__) + '/chargebee/models/email_message'
require File.dirname(__FILE__) + '/chargebee/models/entitlement'
require File.dirname(__FILE__) + '/chargebee/models/entitlement_override'
require File.dirname(__FILE__) + '/chargebee/models/estimate'
require File.dirname(__FILE__) + '/chargebee/models/event'
require File.dirname(__FILE__) + '/chargebee/models/execution'
require File.dirname(__FILE__) + '/chargebee/models/export'
require File.dirname(__FILE__) + '/chargebee/models/feature'
require File.dirname(__FILE__) + '/chargebee/models/filter_condition'
require File.dirname(__FILE__) + '/chargebee/models/gateway_error_detail'
require File.dirname(__FILE__) + '/chargebee/models/gateway_payment_method_token'
require File.dirname(__FILE__) + '/chargebee/models/gateway_request_log'
require File.dirname(__FILE__) + '/chargebee/models/gateway_webhook_log'
require File.dirname(__FILE__) + '/chargebee/models/gift'
require File.dirname(__FILE__) + '/chargebee/models/grant_block'
require File.dirname(__FILE__) + '/chargebee/models/group_by_attribute'
require File.dirname(__FILE__) + '/chargebee/models/group_by_recommendation'
require File.dirname(__FILE__) + '/chargebee/models/hierarchy'
require File.dirname(__FILE__) + '/chargebee/models/hosted_page'
require File.dirname(__FILE__) + '/chargebee/models/impacted_customer'
require File.dirname(__FILE__) + '/chargebee/models/impacted_item'
require File.dirname(__FILE__) + '/chargebee/models/impacted_item_price'
require File.dirname(__FILE__) + '/chargebee/models/impacted_subscription'
require File.dirname(__FILE__) + '/chargebee/models/in_app_subscription'
require File.dirname(__FILE__) + '/chargebee/models/invoice'
require File.dirname(__FILE__) + '/chargebee/models/invoice_estimate'
require File.dirname(__FILE__) + '/chargebee/models/invoice_retry_context'
require File.dirname(__FILE__) + '/chargebee/models/item'
require File.dirname(__FILE__) + '/chargebee/models/item_entitlement'
require File.dirname(__FILE__) + '/chargebee/models/item_family'
require File.dirname(__FILE__) + '/chargebee/models/item_price'
require File.dirname(__FILE__) + '/chargebee/models/ledger_account_balance'
require File.dirname(__FILE__) + '/chargebee/models/ledger_entry'
require File.dirname(__FILE__) + '/chargebee/models/ledger_operation'
require File.dirname(__FILE__) + '/chargebee/models/metadata'
require File.dirname(__FILE__) + '/chargebee/models/meter'
require File.dirname(__FILE__) + '/chargebee/models/meter_configuration'
require File.dirname(__FILE__) + '/chargebee/models/metered_feature'
require File.dirname(__FILE__) + '/chargebee/models/non_subscription'
require File.dirname(__FILE__) + '/chargebee/models/offer_event'
require File.dirname(__FILE__) + '/chargebee/models/offer_fulfillment'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_one_time_order'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_one_time_order_item'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_subscription'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_subscription_item'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_subscription_item_metric'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_subscription_item_offer'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_subscription_item_scheduled_change'
require File.dirname(__FILE__) + '/chargebee/models/omnichannel_transaction'
require File.dirname(__FILE__) + '/chargebee/models/order'
require File.dirname(__FILE__) + '/chargebee/models/organization_detail'
require File.dirname(__FILE__) + '/chargebee/models/payment_intent'
require File.dirname(__FILE__) + '/chargebee/models/payment_reference_number'
require File.dirname(__FILE__) + '/chargebee/models/payment_schedule'
require File.dirname(__FILE__) + '/chargebee/models/payment_schedule_estimate'
require File.dirname(__FILE__) + '/chargebee/models/payment_schedule_scheme'
require File.dirname(__FILE__) + '/chargebee/models/payment_source'
require File.dirname(__FILE__) + '/chargebee/models/payment_voucher'
require File.dirname(__FILE__) + '/chargebee/models/personalized_offer'
require File.dirname(__FILE__) + '/chargebee/models/plan'
require File.dirname(__FILE__) + '/chargebee/models/portal_session'
require File.dirname(__FILE__) + '/chargebee/models/preference'
require File.dirname(__FILE__) + '/chargebee/models/preference_definition'
require File.dirname(__FILE__) + '/chargebee/models/preference_variant'
require File.dirname(__FILE__) + '/chargebee/models/price_ramp'
require File.dirname(__FILE__) + '/chargebee/models/price_variant'
require File.dirname(__FILE__) + '/chargebee/models/pricing_page_session'
require File.dirname(__FILE__) + '/chargebee/models/private_note'
require File.dirname(__FILE__) + '/chargebee/models/promotional_credit'
require File.dirname(__FILE__) + '/chargebee/models/promotional_grant'
require File.dirname(__FILE__) + '/chargebee/models/purchase'
require File.dirname(__FILE__) + '/chargebee/models/quote'
require File.dirname(__FILE__) + '/chargebee/models/quote_entitlement'
require File.dirname(__FILE__) + '/chargebee/models/quote_line_group'
require File.dirname(__FILE__) + '/chargebee/models/quoted_charge'
require File.dirname(__FILE__) + '/chargebee/models/quoted_delta_ramp'
require File.dirname(__FILE__) + '/chargebee/models/quoted_ramp'
require File.dirname(__FILE__) + '/chargebee/models/quoted_subscription'
require File.dirname(__FILE__) + '/chargebee/models/ramp'
require File.dirname(__FILE__) + '/chargebee/models/ramp_interval'
require File.dirname(__FILE__) + '/chargebee/models/recorded_purchase'
require File.dirname(__FILE__) + '/chargebee/models/resource_migration'
require File.dirname(__FILE__) + '/chargebee/models/retry_segment'
require File.dirname(__FILE__) + '/chargebee/models/rule'
require File.dirname(__FILE__) + '/chargebee/models/site_migration_detail'
require File.dirname(__FILE__) + '/chargebee/models/subscription'
require File.dirname(__FILE__) + '/chargebee/models/subscription_credit_rate'
require File.dirname(__FILE__) + '/chargebee/models/subscription_entitlement'
require File.dirname(__FILE__) + '/chargebee/models/subscription_entitlements_created_detail'
require File.dirname(__FILE__) + '/chargebee/models/subscription_entitlements_updated_detail'
require File.dirname(__FILE__) + '/chargebee/models/subscription_estimate'
require File.dirname(__FILE__) + '/chargebee/models/tax_withheld'
require File.dirname(__FILE__) + '/chargebee/models/third_party_payment_method'
require File.dirname(__FILE__) + '/chargebee/models/time_machine'
require File.dirname(__FILE__) + '/chargebee/models/token'
require File.dirname(__FILE__) + '/chargebee/models/transaction'
require File.dirname(__FILE__) + '/chargebee/models/unbilled_charge'
require File.dirname(__FILE__) + '/chargebee/models/usage'
require File.dirname(__FILE__) + '/chargebee/models/usage_charge'
require File.dirname(__FILE__) + '/chargebee/models/usage_event'
require File.dirname(__FILE__) + '/chargebee/models/usage_file'
require File.dirname(__FILE__) + '/chargebee/models/usage_summary'
require File.dirname(__FILE__) + '/chargebee/models/value_schema'
require File.dirname(__FILE__) + '/chargebee/models/vaulted_payment_method'
require File.dirname(__FILE__) + '/chargebee/models/virtual_bank_account'
require File.dirname(__FILE__) + '/chargebee/models/webhook_endpoint'

module ChargeBee

  VERSION = '2.86.0'

  @@default_env = nil
  @@verify_ca_certs = true
  @@ca_cert_path = File.join(File.dirname(__FILE__), '/ssl/ca-certs.crt')
  @@ca_cert_store = nil
  @@ca_cert_store_mutex = Mutex.new
  @@user_agent = "Chargebee-Ruby-Client v#{self::VERSION}"

  def self.configure(options)
    @@default_env = Environment.new(options)
  end

  def self.default_env
    @@default_env
  end

  def self.verify_ca_certs=(verify)
    @@verify_ca_certs = verify
  end

  def self.verify_ca_certs?
    @@verify_ca_certs
  end

  def self.ca_cert_path
    @@ca_cert_path
  end

  # Sets the CA file that verifies the Chargebee server certificate.
  # Set nil to use the default certificate store of OpenSSL.
  def self.ca_cert_path=(path)
    @@ca_cert_store_mutex.synchronize do
      @@ca_cert_path = path
      @@ca_cert_store = nil
    end
  end

  # Returns one certificate store for the process. All connections share it.
  # OpenSSL parses the CA file one time, not one time for each request.
  def self.ca_cert_store
    @@ca_cert_store_mutex.synchronize do
      @@ca_cert_store ||= begin
        store = OpenSSL::X509::Store.new
        if @@ca_cert_path
          store.add_file(@@ca_cert_path)
        else
          store.set_default_paths
        end
        store
      end
    end
  end

  def self.source(source)
    @@user_agent = @@user_agent + ' ' + source unless source.nil?
  end

  def self.user_agent
    @@user_agent
  end

  def self.update_connect_timeout_secs(connect_timeout)
    @@default_env.connect_timeout = connect_timeout
  end

  def self.update_read_timeout_secs(read_timeout)
    @@default_env.read_timeout = read_timeout
  end
end
