module ChargeBee
  class PaymentSource < Model

    class Card < Model
      attr_accessor :first_name, :last_name, :iin, :last4, :brand, :funding_type, :expiry_month, :expiry_year, :billing_addr1, :billing_addr2, :billing_city, :billing_state_code, :billing_state, :billing_country, :billing_zip, :masked_number
    end

    class BankAccount < Model
      attr_accessor :last4, :name_on_account, :first_name, :last_name, :direct_debit_scheme, :bank_name, :mandate_id, :account_type, :echeck_type, :account_holder_type, :email
    end

    class CustVoucherSource < Model
      attr_accessor :last4, :first_name, :last_name, :email
    end

    class BillingAddress < Model
      attr_accessor :first_name, :last_name, :email, :company, :phone, :line1, :line2, :line3, :city, :state_code, :state, :country, :zip, :validation_status
    end

    class AmazonPayment < Model
      attr_accessor :email, :agreement_id
    end

    class Upi < Model
      attr_accessor :vpa
    end

    class Paypal < Model
      attr_accessor :email, :agreement_id
    end

    class Venmo < Model
      attr_accessor :user_name
    end

    class KlarnaPayNow < Model
      attr_accessor :email
    end

    class Mandate < Model
      attr_accessor :id, :subscription_id, :created_at
    end

    class NetworkTransactionReference < Model
      attr_accessor :original_network_transaction_id, :original_mastercard_transaction_link_id
    end

  attr_accessor :id, :resource_version, :updated_at, :created_at, :customer_id, :type, :reference_id,
  :status, :gateway, :gateway_account_id, :ip_address, :issuing_country, :card, :bank_account,
  :boleto, :billing_address, :amazon_payment, :upi, :paypal, :venmo, :klarna_pay_now, :mandates,
  :vault_token, :network_transaction_reference, :deleted, :business_entity_id

  # OPERATIONS
  #-----------

  def self.create_using_temp_token(params, env=nil, headers={})
    jsonKeys = { 
        :additional_information => 0,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_using_temp_token"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createUsingTempToken")
  end

  def self.create_using_permanent_token(params, env=nil, headers={})
    jsonKeys = { 
        :additional_information => 0,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_using_permanent_token"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createUsingPermanentToken")
  end

  def self.create_using_token(params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_using_token"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createUsingToken")
  end

  def self.create_using_payment_intent(params, env=nil, headers={})
    jsonKeys = { 
        :additional_info => 1,
        :additional_information => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_using_payment_intent"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createUsingPaymentIntent")
  end

  def self.create_voucher_payment_source(params, env=nil, headers={})
    jsonKeys = { 
        :billing_address => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_voucher_payment_source"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createVoucherPaymentSource")
  end

  def self.create_card(params, env=nil, headers={})
    jsonKeys = { 
        :additional_information => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_card"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createCard")
  end

  def self.create_bank_account(params, env=nil, headers={})
    jsonKeys = { 
        :billing_address => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources","create_bank_account"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "createBankAccount")
  end

  def self.update_card(id, params={}, env=nil, headers={})
    jsonKeys = { 
        :gateway_meta_data => 0,
        :additional_information => 1,
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"update_card"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "updateCard")
  end

  def self.update_bank_account(id, params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"update_bank_account"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "updateBankAccount")
  end

  def self.verify_bank_account(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"verify_bank_account"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "verifyBankAccount")
  end

  def self.list_gateway_tokens_for_payment_source(id, params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("payment_sources",id.to_s,"gateway_payment_method_tokens"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "listGatewayTokensForPaymentSource")
  end

  def self.retrieve(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("payment_sources",id.to_s), {}, env, headers,nil, false, jsonKeys, options, "paymentSource", "retrieve")
  end

  def self.list(params={}, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send_list_request('get', uri_path("payment_sources"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "list")
  end

  def self.switch_gateway_account(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"switch_gateway_account"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "switchGatewayAccount")
  end

  def self.export_payment_source(id, params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"export_payment_source"), params, env, headers,nil, false, jsonKeys, options, "paymentSource", "exportPaymentSource")
  end

  def self.delete(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"delete"), {}, env, headers,nil, false, jsonKeys, options, "paymentSource", "delete")
  end

  def self.delete_local(id, env=nil, headers={})
    jsonKeys = { 
    }
    options = {
        :isIdempotent => true
      }
    Request.send('post', uri_path("payment_sources",id.to_s,"delete_local"), {}, env, headers,nil, false, jsonKeys, options, "paymentSource", "deleteLocal")
  end

  end # ~PaymentSource
end # ~ChargeBee