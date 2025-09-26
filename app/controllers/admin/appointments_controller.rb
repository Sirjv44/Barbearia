class Admin::AppointmentsController < Admin::BaseController
  before_action :set_appointment, only: [:show, :edit, :update, :destroy, :confirm, :complete, :cancel]

  def index
    @appointments = Appointment.includes(:user, :services, :barber)
    @appointments = @appointments.by_barber(params[:barber_id]) if params[:barber_id].present?
    @appointments = @appointments.where(status: params[:status]) if params[:status].present?
    @appointments = @appointments.by_date(Date.parse(params[:date])) if params[:date].present?
    @appointments = @appointments.order(:scheduled_at).page(params[:page]).per(20)
    
    @barbers = User.barbers.order(:first_name)
    @statuses = Appointment.statuses.keys
  end

  def show
  end

  def edit
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to admin_appointment_path(@appointment), notice: 'Agendamento atualizado com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def confirm
    @appointment.update(status: :confirmed)
    redirect_back(fallback_location: admin_appointments_path, notice: 'Agendamento confirmado.')
  end

  def complete
    @appointment.update(status: :completed)
    redirect_back(fallback_location: admin_appointments_path, notice: 'Agendamento concluído.')
  end

  def cancel
    @appointment.update(status: :cancelled)
    redirect_back(fallback_location: admin_appointments_path, notice: 'Agendamento cancelado.')
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:barber_id, :scheduled_at, :status, :notes)
  end
end