module ChargeBee
  class InvoiceRetryContext < Model

  attr_accessor :invoice_id, :retry_segment_id, :retry_segment_name, :retry_settings

  # OPERATIONS
  #-----------

  def self.list(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send_list_request('get', uri_path("invoice_retry_contexts"), params, env, headers,nil, false, jsonKeys, options, "invoiceRetryContext", "list")
  end

  end # ~InvoiceRetryContext
end # ~ChargeBee