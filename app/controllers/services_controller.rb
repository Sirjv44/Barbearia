class ServicesController < ApplicationController
  def index
    @services = Service.active.includes(:appointments).order(:name)
  end
end