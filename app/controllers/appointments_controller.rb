class AppointmentsController < ApplicationController
  before_action :set_appointment, only: [:show, :cancel]

  def index
    @upcoming_appointments = current_user.appointments.upcoming.includes(:services, :barber).order(:scheduled_at)
    @past_appointments = current_user.appointments.past.includes(:services, :barber).order(scheduled_at: :desc).limit(10)
  end

  def show
  end

  def new
    @appointment = current_user.appointments.build
    @services = Service.active.order(:name)
    @barbers = User.barbers.active.order(:first_name)
  end

  def create
    @appointment = current_user.appointments.build(appointment_params)
    
    if @appointment.save
      create_appointment_services
      AppointmentMailer.confirmation(@appointment).deliver_later
      redirect_to @appointment, notice: 'Agendamento realizado com sucesso!'
    else
      @services = Service.active.order(:name)
      @barbers = User.barbers.active.order(:first_name)
      render :new, status: :unprocessable_entity
    end
  end

  def cancel
    if @appointment.can_be_cancelled?
      @appointment.update(status: :cancelled)
      AppointmentMailer.cancellation(@appointment).deliver_later
      redirect_to appointments_path, notice: 'Agendamento cancelado com sucesso.'
    else
      redirect_to appointments_path, alert: 'Não é possível cancelar este agendamento.'
    end
  end

  def available_times
    date = Date.parse(params[:date])
    barber_id = params[:barber_id]
    service_ids = params[:service_ids]&.split(',')&.map(&:to_i) || []
    
    times = AppointmentService.available_times_for_date(date, barber_id, service_ids)
    render json: { times: times }
  end

  private

  def set_appointment
    @appointment = current_user.appointments.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:barber_id, :scheduled_at, :notes)
  end

  def create_appointment_services
    service_ids = params[:appointment][:service_ids].reject(&:blank?)
    services = Service.find(service_ids)
    
    services.each do |service|
      @appointment.appointment_services.create(service: service)
    end
    
    @appointment.update(total_price: @appointment.calculate_total_price)
  end
end