# config/routes.rb
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      # Mülkleri listeleme ve detaylarını görme rotalarını tanımlar
      resources :properties, only: [:index, :show] 
    end
  end
end