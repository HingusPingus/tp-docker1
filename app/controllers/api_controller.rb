class ApiController < ApplicationController
  # GET /health
  def health
    render json: { status: "ok" }, status: :ok
  end

  # GET /db-status
  def db_status
    result = ActiveRecord::Base.connection.execute("SELECT NOW()").first
    render json: { db_time: result["now"] }, status: :ok
  rescue => e
    render json: { status: "error", message: e.message }, status: :service_unavailable
  end
end
