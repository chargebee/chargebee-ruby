module ChargeBee
  class DraftRequest < Model

    class DraftRevision < Model
      attr_accessor :version, :created_at, :payload
    end

    class Validation < Model
      attr_accessor :category, :level, :message, :param_name, :type
    end

    class Execution < Model
      attr_accessor :status, :created_at, :result, :error_detail
    end

  attr_accessor :id, :path_param, :request_uri, :reference_id, :type, :status, :executed_at, :created_at,
  :updated_at, :current_revision, :validations, :executions, :has_comments, :has_citations

  # OPERATIONS
  #-----------

  end # ~DraftRequest
end # ~ChargeBee