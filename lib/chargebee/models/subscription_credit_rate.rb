module ChargeBee
  class SubscriptionCreditRate < Model

  attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :status, :conversion_model,
  :package_size, :credit_cost, :effective_from, :version, :resource_version, :updated_at, :note,
  :created_by, :created_at, :updated_by, :subscription_id, :is_overridden, :credit_rate_version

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