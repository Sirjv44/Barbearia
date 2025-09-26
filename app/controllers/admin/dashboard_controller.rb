class Admin::DashboardController < Admin::BaseController
  def index
    @today_appointments = Appointment.today.includes(:user, :services, :barber).order(:scheduled_at)
    @pending_appointments = Appointment.pending.upcoming.count
    @today_revenue = Appointment.today.completed.sum(:total_price)
    @this_month_revenue = Appointment.where(scheduled_at: Date.current.beginning_of_month..Date.current.end_of_month)
                                   .completed.sum(:total_price)
    
    @recent_appointments = Appointment.includes(:user, :services, :barber)
                                    .order(created_at: :desc)
                                    .limit(5)
  end
end