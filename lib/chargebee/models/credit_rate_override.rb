module ChargeBee
  class CreditRateOverride < Model

    class ScheduledOverride < Model
      attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :conversion_model, :package_size, :credit_cost, :effective_from, :version, :updated_at, :note, :created_by, :created_at, :updated_by, :deleted, :subscription_id, :credit_rate_version
    end

  attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :conversion_model, :package_size,
  :credit_cost, :effective_from, :version, :resource_version, :updated_at, :note, :created_by,
  :created_at, :updated_by, :deleted, :subscription_id, :credit_rate_version, :version_status,
  :scheduled_override

  # OPERATIONS
  #-----------

  def self.set_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"set_credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRateOverride", "setCreditRateOverride")
  end

  def self.retrieve_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("metered_features",id.to_s,"credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRateOverride", "retrieveCreditRateOverride")
  end

  def self.remove_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"remove_credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRateOverride", "removeCreditRateOverride")
  end

  def self.cancel_scheduled_credit_rate_override_change(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"cancel_scheduled_credit_rate_override_change"), params, env, headers,nil, false, jsonKeys, options, "creditRateOverride", "cancelScheduledCreditRateOverrideChange")
  end

  end # ~CreditRateOverride
end # ~ChargeBee