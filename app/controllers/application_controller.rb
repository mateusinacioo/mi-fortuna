class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  layout :layout_by_resource

  private

  def layout_by_resource
    if devise_controller?
      if controller_name == "passwords" || controller_name == "confirmations"
        "devise_simple"
      elsif controller_name == "registrations" && (action_name == "edit" || action_name == "update")
        "application"
      else
        "devise"
      end
    else
      "application"
    end
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :birthdate ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :birthdate ])
  end
end
