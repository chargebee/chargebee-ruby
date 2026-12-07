module ChargeBee
  class CreditRate < Model

  attr_accessor :id, :metered_feature_id, :credit_unit_id, :unit, :status, :conversion_model,
  :package_size, :credit_cost, :change_option, :effective_from, :effective_to, :version, :resource_version,
  :updated_at, :note, :created_by, :created_at, :updated_by

  # OPERATIONS
  #-----------

  def self.create_credit_rate(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"create_credit_rate"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "createCreditRate")
  end

  def self.update_credit_rate(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"update_credit_rate"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "updateCreditRate")
  end

  def self.retrieve_credit_rate(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("metered_features",id.to_s,"credit_rate"), {}, env, headers,nil, false, jsonKeys, options, "creditRate", "retrieveCreditRate")
  end

  def self.set_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"set_credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "setCreditRateOverride")
  end

  def self.retrieve_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("metered_features",id.to_s,"credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "retrieveCreditRateOverride")
  end

  def self.remove_credit_rate_override(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"remove_credit_rate_override"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "removeCreditRateOverride")
  end

  def self.list_credit_rate_versions_for_metered_feature(id, params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("metered_features",id.to_s,"credit_rate_versions"), params, env, headers,nil, false, jsonKeys, options, "creditRate", "listCreditRateVersionsForMeteredFeature")
  end

  end # ~CreditRate
end # ~ChargeBee