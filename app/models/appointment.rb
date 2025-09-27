# == Schema Information
#
# Table name: appointments
#
#  id           :bigint           not null, primary key
#  user_id      :bigint           not null
#  barber_id    :bigint           not null
#  scheduled_at :datetime         not null
#  status       :integer          default("pending")
#  notes        :text
#  total_price  :decimal(8,2)
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#

class Appointment < ApplicationRecord
  belongs_to :user
  belongs_to :barber, class_name: 'User'
  has_many :appointment_services, dependent: :destroy
  has_many :services, through: :appointment_services

  enum status: { pending: 0, confirmed: 1, in_progress: 2, completed: 3, cancelled: 4, no_show: 5 }

  validates :scheduled_at, presence: true
  validates :status, inclusion: { in: statuses.keys }
  validate :scheduled_at_cannot_be_in_the_past
  validate :scheduled_at_must_be_during_business_hours
  validate :barber_must_be_available
  validate :barber_must_have_barber_role

  scope :today, -> { where(scheduled_at: Date.current.beginning_of_day..Date.current.end_of_day) }
  scope :upcoming, -> { where('scheduled_at > ?', Time.current) }
  scope :past, -> { where('scheduled_at < ?', Time.current) }
  scope :by_date, ->(date) { where(scheduled_at: date.beginning_of_day..date.end_of_day) }
  scope :by_barber, ->(barber_id) { where(barber_id: barber_id) }
  scope :active, -> { where.not(status: [:cancelled, :no_show]) }

  # duração total em minutos (soma da duração dos serviços)
  def duration_in_minutes
    services.sum(:duration)
  end

  # horário de término do agendamento
  def end_time
    scheduled_at + duration_in_minutes.minutes
  end

  # pode ser cancelado apenas se ainda estiver pendente e for daqui a pelo menos 2h
  def can_be_cancelled?
    pending? && scheduled_at > 2.hours.from_now
  end

  # define uma cor para o status
  def status_color
    case status
    when 'pending' then 'warning'
    when 'confirmed' then 'info'
    when 'in_progress' then 'primary'
    when 'completed' then 'success'
    when 'cancelled', 'no_show' then 'danger'
    end
  end

  # calcula preço total (soma dos serviços)
  def calculate_total_price
    services.sum(:price)
  end

  private

  # não pode agendar no passado
  def scheduled_at_cannot_be_in_the_past
    return unless scheduled_at.present?
    errors.add(:scheduled_at, 'não pode ser no passado') if scheduled_at < Time.current
  end

  # só permite agendamentos entre 8h e 18h (segunda a sábado)
  def scheduled_at_must_be_during_business_hours
    return unless scheduled_at.present?
    
    hour = scheduled_at.hour
    day_of_week = scheduled_at.wday
    
    if day_of_week == 0 # domingo
      errors.add(:scheduled_at, 'não pode ser aos domingos')
    elsif hour < 8 || hour >= 18
      errors.add(:scheduled_at, 'deve ser entre 8h e 18h')
    end
  end

  # verifica se o barbeiro já tem outro agendamento nesse horário
  def barber_must_be_available
    return unless barber.present? && scheduled_at.present?

    overlapping = Appointment.where(barber: barber)
                             .where.not(id: id)
                             .active
                             .any? do |apt|
      scheduled_at < apt.end_time && end_time > apt.scheduled_at
    end

    errors.add(:scheduled_at, 'barbeiro não disponível neste horário') if overlapping
  end

  # garante que o usuário realmente seja barbeiro
  def barber_must_have_barber_role
    return unless barber.present?
    errors.add(:barber, 'deve ter papel de barbeiro') unless barber.barber?
  end
end
