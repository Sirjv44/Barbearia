class AppointmentMailer < ApplicationMailer
  default from: 'noreply@barbershoppro.com'

  def confirmation(appointment)
    @appointment = appointment
    @user = appointment.user
    @barber = appointment.barber
    @services = appointment.services
    
    mail(
      to: @user.email,
      subject: 'Agendamento Confirmado - BarberShop Pro'
    )
  end

  def cancellation(appointment)
    @appointment = appointment
    @user = appointment.user
    @barber = appointment.barber
    
    mail(
      to: @user.email,
      subject: 'Agendamento Cancelado - BarberShop Pro'
    )
  end

  def reminder(appointment)
    @appointment = appointment
    @user = appointment.user
    @barber = appointment.barber
    @services = appointment.services
    
    mail(
      to: @user.email,
      subject: 'Lembrete: Agendamento Amanhã - BarberShop Pro'
    )
  end

  def status_update(appointment)
    @appointment = appointment
    @user = appointment.user
    @barber = appointment.barber
    
    mail(
      to: @user.email,
      subject: "Status do Agendamento Atualizado - BarberShop Pro"
    )
  end
end