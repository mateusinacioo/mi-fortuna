Rails.application.routes.draw do
  localized do
    devise_for :users
    resources :categories
  end
  
  get "up" => "rails/health#show", as: :rails_health_check


end
