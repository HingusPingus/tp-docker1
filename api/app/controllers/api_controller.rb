class ApiController < ApplicationController
  # GET /health
  def health
    render json: { status: "ok" }, status: :ok
  end

  # GET /db-status
  def db_status
    results = ActiveRecord::Base.connection.select_all("SELECT NOW() AS db_time")
    render json: { db_time: results.first["db_time"] }, status: :ok
  rescue => e
    render json: { status: "error", message: e.message }, status: :service_unavailable
  end
end
