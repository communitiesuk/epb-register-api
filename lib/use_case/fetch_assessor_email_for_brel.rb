module UseCase
  class FetchAssessorEmailForBrel
    def initialize(assessor_gateway: nil)
      @assessor_gateway = assessor_gateway || Gateway::AssessorsGateway.new
    end

    def execute(scheme_assessor_id)
      assessor = @assessor_gateway.fetch(scheme_assessor_id)

      unless assessor
        raise Boundary::AssessorNotFoundException
      end

      unless assessor.domestic_sap_qualification == "ACTIVE"
        raise Boundary::AssessorNotQualified
      end

      { email: assessor.email }
    end
  end
end
