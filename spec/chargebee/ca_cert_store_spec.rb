require 'spec_helper'

describe "ChargeBee CA certificate store" do
  let(:bundled_path) { File.expand_path('../../lib/ssl/ca-certs.crt', File.dirname(__FILE__)) }
  let(:env) { ChargeBee::Environment.new(site: "dummy", api_key: "test_key") }
  let(:uri) { URI("https://dummy.chargebee.com/test") }

  after { ChargeBee.ca_cert_path = bundled_path }

  it "builds the certificate store one time" do
    OpenSSL::X509::Store.any_instance.expects(:add_file).with(bundled_path).once
    ChargeBee.ca_cert_path = bundled_path
    first = ChargeBee.ca_cert_store
    expect(ChargeBee.ca_cert_store).to equal(first)
  end

  it "builds a new certificate store when the path changes" do
    first = ChargeBee.ca_cert_store
    ChargeBee.ca_cert_path = bundled_path
    expect(ChargeBee.ca_cert_store).not_to equal(first)
  end

  it "uses the default certificate store when the path is nil" do
    OpenSSL::X509::Store.any_instance.expects(:set_default_paths).once
    OpenSSL::X509::Store.any_instance.expects(:add_file).never
    ChargeBee.ca_cert_path = nil
    ChargeBee.ca_cert_store
  end

  it "gives the shared certificate store to each HTTP client" do
    http_one = ChargeBee::NativeRequest.configure_http_client(uri, env)
    http_two = ChargeBee::NativeRequest.configure_http_client(uri, env)
    expect(http_one.verify_mode).to eq(OpenSSL::SSL::VERIFY_PEER)
    expect(http_one.ca_file).to be_nil
    expect(http_one.cert_store).to equal(ChargeBee.ca_cert_store)
    expect(http_two.cert_store).to equal(http_one.cert_store)
  end

  describe "CA file failure in a request" do
    let(:request_env) do
      stub(
        api_key: "test_api_key",
        connect_timeout: 2,
        read_timeout: 5,
        retry_config: { enabled: true, max_retries: 2, delay_ms: 0.1, retry_on: [503] },
        enable_debug_logs: false,
        api_url: "https://dummy.chargebee.com/test"
      )
    end

    it "raises ChargeBee::IOError after the configured retries" do
      ChargeBee.ca_cert_path = "/nonexistent/ca-certs.crt"
      ChargeBee::NativeRequest.expects(:sleep).times(2)
      expect {
        ChargeBee::NativeRequest.request(:get, "/test", request_env)
      }.to raise_error(ChargeBee::IOError)
    end

    it "uses one HTTP client for all attempts" do
      stub_request(:get, "https://dummy.chargebee.com/test").
        to_return({ status: 503, body: "{}" }, { status: 200, body: '{"result": "ok"}' })
      http = ChargeBee::NativeRequest.configure_http_client(uri, request_env)
      ChargeBee::NativeRequest.expects(:configure_http_client).once.returns(http)
      ChargeBee::NativeRequest.stubs(:sleep)
      resp, _headers, code = ChargeBee::NativeRequest.request(:get, "/test", request_env)
      expect(code).to eq(200)
      expect(resp[:result]).to eq("ok")
    end
  end
end
