class HomeController < ApplicationController
  def index
    @services = Service.active.limit(6)
    @featured_services = Service.active.order(:price).limit(3)
  end
end