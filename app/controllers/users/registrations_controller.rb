class Users::RegistrationsController < Devise::RegistrationsController
  include SidebarData

  before_action :set_period, :set_sidebar_data, only: [ :edit ]

  protected

  def update_resource(resource, params)
    # Permite atualizar sem senha se não estiver alterando a senha
    if params[:password].blank? && params[:password_confirmation].blank?
      params.delete(:password)
      params.delete(:password_confirmation)
      params.delete(:current_password)
      resource.update_without_password(params)
    else
      super
    end
  end

  def account_update_params
    params.require(:user).permit(:name, :email, :birthdate, :avatar, :password, :password_confirmation, :current_password)
  end
end
