Rails.application.routes.draw do
  root "users#index"
  require "sidekiq/web"
mount Sidekiq::Web => "/sidekiq"
end
