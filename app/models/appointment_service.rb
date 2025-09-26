# == Schema Information
#
# Table name: appointment_services
#
#  id             :bigint           not null, primary key
#  appointment_id :bigint           not null
#  service_id     :bigint           not null
#  price_paid     :decimal(8,2)     not null
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#

class AppointmentService < ApplicationRecord
  belongs_to :appointment
  belongs_to :service

  validates :price_paid, presence: true, numericality: { greater_than: 0 }

  before_validation :set_price_paid, on: :create

  private

  def set_price_paid
    self.price_paid = service.price if service.present?
  end
end