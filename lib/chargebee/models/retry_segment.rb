module ChargeBee
  class RetrySegment < Model

  attr_accessor :id, :name, :retry_type, :enabled, :priority, :criteria, :retry_settings

  # OPERATIONS
  #-----------

  def self.retrieve(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("retry_segments",id.to_s), {}, env, headers,nil, false, jsonKeys, options, "retrySegment", "retrieve")
  end

  def self.list(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send_list_request('get', uri_path("retry_segments"), params, env, headers,nil, false, jsonKeys, options, "retrySegment", "list")
  end

  end # ~RetrySegment
end # ~ChargeBee