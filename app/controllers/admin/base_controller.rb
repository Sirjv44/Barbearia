class Admin::BaseController < ApplicationController
  before_action :ensure_admin_or_barber

  private

  def ensure_admin_or_barber
    redirect_to root_path, alert: 'Acesso negado.' unless current_user&.admin_or_barber?
  end
end