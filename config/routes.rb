Rails.application.routes.draw do
  localized do
    devise_for :users, controllers: { passwords: "users/passwords", registrations: "users/registrations" }
    devise_scope :user do
      get "users/passwords/check_email", to: "users/passwords#check_email", as: :check_email_users_passwords
    end
    resources :categories
    root "home#index"
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
