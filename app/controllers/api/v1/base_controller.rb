 class Api::V1::BaseController < ApplicationController
    # Skip CSRF protection for API requests
    skip_before_action :verify_authenticity_token

    # Set JSON as default response format
    before_action :set_default_format

    # Handle API authentication
    before_action :authenticate_api_user!, except: [ :index, :show ]

    # Standardized error handling
    rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
    rescue_from ActiveRecord::RecordInvalid, with: :record_invalid

    private

    def set_default_format
      request.format = :json
    end

    def authenticate_api_user!
      token = request.headers["Authorization"]&.gsub("Bearer ", "")

      unless token && valid_api_token?(token)
        render json: { error: "Unauthorized" }, status: :unauthorized
      end
    end

    def valid_api_token?(token)
      # Simple token validation (we'll improve this)
      token == "your-api-secret-token"
    end

    def record_not_found
      render json: { error: "Record not found" }, status: :not_found
    end

    def record_invalid(exception)
      render json: {
        error: "Validation failed",
        details: exception.record.errors.full_messages
      }, status: :unprocessable_entity
    end
 end
