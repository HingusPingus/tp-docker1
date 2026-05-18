Rails.application.routes.draw do
  get  "/health",    to: "api#health"
  get  "/db-status", to: "api#db_status"
  get  "/items",     to: "items#index"
  post "/items",     to: "items#create"
end
