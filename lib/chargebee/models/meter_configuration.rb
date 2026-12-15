module ChargeBee
  class MeterConfiguration < Model

  attr_accessor :name, :created_at, :updated_at, :value

  # OPERATIONS
  #-----------

  def self.meter_configurations_for_metered_feature(id, params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("metered_features",id.to_s,"meter_configurations"), params, env, headers,nil, false, jsonKeys, options, "meterConfiguration", "meterConfigurationsForMeteredFeature")
  end

  def self.upsert_meter_configurations(id, params, env=nil, headers={})
    jsonKeys = { 
        :value => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"meter_configurations"), params, env, headers,nil, false, jsonKeys, options, "meterConfiguration", "upsertMeterConfigurations")
  end

  def self.remove_meter_configurations(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("metered_features",id.to_s,"meter_configurations/remove"), params, env, headers,nil, false, jsonKeys, options, "meterConfiguration", "removeMeterConfigurations")
  end

  end # ~MeterConfiguration
end # ~ChargeBee