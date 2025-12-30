class Users::PasswordsController < Devise::PasswordsController
  def create
    self.resource = resource_class.send_reset_password_instructions(resource_params)
    yield resource if block_given?

    if successfully_sent?(resource)
      redirect_to check_email_users_passwords_path
    else
      respond_with(resource)
    end
  end

  def check_email
    render :check_email
  end
end
