module ChargeBee
  class SubscriptionCreditRate < Model

    class ScheduledCreditRate < Model
      attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :status, :conversion_model, :package_size, :credit_cost, :change_option, :effective_from, :effective_to, :version, :updated_at, :note, :created_by, :created_at, :updated_by
    end

    class ScheduledOverride < Model
      attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :conversion_model, :package_size, :credit_cost, :effective_from, :version, :updated_at, :note, :created_by, :created_at, :updated_by, :deleted, :subscription_id, :credit_rate_version
    end

  attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :status, :conversion_model,
  :package_size, :credit_cost, :change_option, :effective_from, :effective_to, :version, :resource_version,
  :updated_at, :note, :created_by, :created_at, :updated_by, :subscription_id, :is_overridden,
  :credit_rate_version, :version_status, :scheduled_credit_rate, :scheduled_override

  # OPERATIONS
  #-----------

  def self.list_subscription_credit_rates_for_subscription(id, params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("subscriptions",id.to_s,"credit_rates"), params, env, headers,nil, false, jsonKeys, options, "subscriptionCreditRate", "listSubscriptionCreditRatesForSubscription")
  end

  end # ~SubscriptionCreditRate
end # ~ChargeBee