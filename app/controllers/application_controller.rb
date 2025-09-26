class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  
  before_action :authenticate_user!, except: [:index, :show, :about, :contact, :create_contact]
  before_action :configure_permitted_parameters, if: :devise_controller?

  rescue_from CanCan::AccessDenied do |exception|
    redirect_to root_path, alert: 'Acesso negado.'
  end

  def after_sign_in_path_for(resource)
    if resource.admin? || resource.barber?
      admin_root_path
    else
      appointments_path
    end
  end

  private

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:first_name, :last_name, :phone])
    devise_parameter_sanitizer.permit(:account_update, keys: [:first_name, :last_name, :phone])
  end

  def ensure_admin_or_barber
    redirect_to root_path unless current_user&.admin_or_barber?
  end
end