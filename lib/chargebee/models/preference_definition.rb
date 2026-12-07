module ChargeBee
  class PreferenceDefinition < Model

  attr_accessor :id, :preference_group, :main_group, :sub_group, :description, :doc_link, :access_mode,
  :overridable_in_interface, :overridable_in_api, :applicability_operator, :is_namespace, :key_internal_name,
  :applicability, :value_schema, :criteria_schema

  # OPERATIONS
  #-----------

  def self.list_definitions(params, env=nil, headers={})
    jsonKeys = { 
    }
    options = {}
    Request.send('get', uri_path("preferences","definitions"), params, env, headers,nil, false, jsonKeys, options, "preferenceDefinition", "listDefinitions")
  end

  end # ~PreferenceDefinition
end # ~ChargeBee