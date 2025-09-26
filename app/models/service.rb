# == Schema Information
#
# Table name: services
#
#  id          :bigint           not null, primary key
#  name        :string           not null
#  description :text
#  price       :decimal(8,2)     not null
#  duration    :integer          not null (in minutes)
#  active      :boolean          default(true)
#  image_url   :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

class Service < ApplicationRecord
  has_many :appointment_services, dependent: :destroy
  has_many :appointments, through: :appointment_services

  validates :name, presence: true, uniqueness: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :duration, presence: true, numericality: { greater_than: 0, less_than: 480 }

  scope :active, -> { where(active: true) }
  scope :by_price, -> { order(:price) }
  scope :by_duration, -> { order(:duration) }

  def formatted_price
    "R$ #{price.to_f.round(2).to_s.gsub('.', ',')}"
  end

  def formatted_duration
    hours = duration / 60
    minutes = duration % 60
    
    if hours > 0 && minutes > 0
      "#{hours}h #{minutes}min"
    elsif hours > 0
      "#{hours}h"
    else
      "#{minutes}min"
    end
  end
end