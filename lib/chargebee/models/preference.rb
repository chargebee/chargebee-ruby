module ChargeBee
  class Preference < Model

    class Criteria < Model
      attr_accessor :operand, :operator, :values
    end

  attr_accessor :id, :preference_group, :value, :level, :criteria, :allow_override_in_interface,
  :allow_override_in_api, :modified_at

  # OPERATIONS
  #-----------

  def self.list(params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send_list_request('get', uri_path("preferences"), params, env, headers,nil, false, jsonKeys, options, "preference", "list")
  end

  def self.upsert(params, env=nil, headers={})
    jsonKeys = { 
        :criteria => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("preferences"), params, env, headers,nil, false, jsonKeys, options, "preference", "upsert")
  end

  end # ~Preference
end # ~ChargeBee