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
end
