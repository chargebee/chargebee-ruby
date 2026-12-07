module ChargeBee
  class Export < Model

    class Download < Model
      attr_accessor :download_url, :valid_till, :mime_type
    end

  attr_accessor :id, :operation_type, :mime_type, :status, :created_at, :download

def wait_for_export_completion(env = nil, headers={})
  env = env || ChargeBee.default_env
  sleeptime = env.export_sleeptime

  export_final = (1..50).inject(self) do |export|
    break export if export.status != "in_process"
    sleep(sleeptime)
    self.class.retrieve(self.id, env, headers).export
  end

  # sync last fetched one with the current instance
  new_values = export_final.instance_variable_get("@values")
  self.instance_variable_set("@values", new_values)
  self.load(new_values)

  case export_final.status
  when "in_process"
    raise Error.new('Export is taking too long')
  when "failed"
    json_obj = Util.symbolize_keys(JSON.parse(self.error_json))
    raise OperationFailedError.new(json_obj[:http_code], json_obj)
  when "not_enabled", "_unknown"
    raise Error.new("Export status is in wrong state #{self.status}")
  end
end

  # OPERATIONS
  #-----------

  def self.retrieve(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("exports",id.to_s), {}, env, headers,nil, false, jsonKeys, options, "export", "retrieve")
  end

  def self.revenue_recognition(params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","revenue_recognition"), params, env, headers,nil, false, jsonKeys, options, "export", "revenueRecognition")
  end

  def self.deferred_revenue(params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","deferred_revenue"), params, env, headers,nil, false, jsonKeys, options, "export", "deferredRevenue")
  end

  def self.plans(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","plans"), params, env, headers,nil, false, jsonKeys, options, "export", "plans")
  end

  def self.addons(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","addons"), params, env, headers,nil, false, jsonKeys, options, "export", "addons")
  end

  def self.coupons(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","coupons"), params, env, headers,nil, false, jsonKeys, options, "export", "coupons")
  end

  def self.customers(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","customers"), params, env, headers,nil, false, jsonKeys, options, "export", "customers")
  end

  def self.subscriptions(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","subscriptions"), params, env, headers,nil, false, jsonKeys, options, "export", "subscriptions")
  end

  def self.invoices(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","invoices"), params, env, headers,nil, false, jsonKeys, options, "export", "invoices")
  end

  def self.credit_notes(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","credit_notes"), params, env, headers,nil, false, jsonKeys, options, "export", "creditNotes")
  end

  def self.transactions(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","transactions"), params, env, headers,nil, false, jsonKeys, options, "export", "transactions")
  end

  def self.orders(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","orders"), params, env, headers,nil, false, jsonKeys, options, "export", "orders")
  end

  def self.item_families(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","item_families"), params, env, headers,nil, false, jsonKeys, options, "export", "itemFamilies")
  end

  def self.items(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","items"), params, env, headers,nil, false, jsonKeys, options, "export", "items")
  end

  def self.item_prices(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","item_prices"), params, env, headers,nil, false, jsonKeys, options, "export", "itemPrices")
  end

  def self.features(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","features"), params, env, headers,nil, false, jsonKeys, options, "export", "features")
  end

  def self.entitlements(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","entitlements"), params, env, headers,nil, false, jsonKeys, options, "export", "entitlements")
  end

  def self.attached_items(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","attached_items"), params, env, headers,nil, false, jsonKeys, options, "export", "attachedItems")
  end

  def self.differential_prices(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","differential_prices"), params, env, headers,nil, false, jsonKeys, options, "export", "differentialPrices")
  end

  def self.price_variants(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","price_variants"), params, env, headers,nil, false, jsonKeys, options, "export", "priceVariants")
  end

  def self.ramps(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("exports","ramps"), params, env, headers,nil, false, jsonKeys, options, "export", "ramps")
  end

  end # ~Export
end # ~ChargeBee