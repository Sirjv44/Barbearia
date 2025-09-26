# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  first_name            :string           not null
#  last_name             :string           not null
#  phone                 :string
#  role                  :integer          default("client")
#  avatar_url            :string
#  created_at            :datetime         not null
#  updated_at            :datetime         not null
#

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum role: { client: 0, barber: 1, admin: 2 }

  has_many :appointments, dependent: :destroy
  has_many :barber_appointments, -> { where(barber: true) }, 
           class_name: 'Appointment', foreign_key: 'barber_id', dependent: :destroy

  validates :first_name, :last_name, presence: true
  validates :phone, presence: true, format: { with: /\A[\d\s\-\(\)\+]+\z/ }
  validates :role, inclusion: { in: roles.keys }

  scope :barbers, -> { where(role: :barber) }
  scope :clients, -> { where(role: :client) }
  scope :active, -> { where(active: true) }

  def full_name
    "#{first_name} #{last_name}"
  end

  def initials
    "#{first_name.first}#{last_name.first}".upcase
  end

  def admin_or_barber?
    admin? || barber?
  end
end