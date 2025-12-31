Rails.application.routes.draw do
  localized do
    devise_for :users, controllers: { passwords: "users/passwords", registrations: "users/registrations" }
    devise_scope :user do
      get "users/passwords/check_email", to: "users/passwords#check_email", as: :check_email_users_passwords
    end
    resources :categories
    resources :budgets, only: [ :index ] do
      collection do
        patch :update
        post :copy_previous
      end
    end
    root "home#index"
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
