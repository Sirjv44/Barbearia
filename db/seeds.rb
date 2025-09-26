# Create admin user
admin = User.find_or_create_by(email: 'admin@barbershoppro.com') do |user|
  user.first_name = 'Administrador'
  user.last_name = 'Sistema'
  user.phone = '(11) 99999-9999'
  user.role = :admin
  user.password = 'password123'
  user.password_confirmation = 'password123'
end

puts "Admin user created: #{admin.email}"

# Create barbers
barber1 = User.find_or_create_by(email: 'carlos@barbershoppro.com') do |user|
  user.first_name = 'Carlos'
  user.last_name = 'Silva'
  user.phone = '(11) 98888-8888'
  user.role = :barber
  user.password = 'password123'
  user.password_confirmation = 'password123'
end

barber2 = User.find_or_create_by(email: 'joao@barbershoppro.com') do |user|
  user.first_name = 'João'
  user.last_name = 'Santos'
  user.phone = '(11) 97777-7777'
  user.role = :barber
  user.password = 'password123'
  user.password_confirmation = 'password123'
end

puts "Barbers created: #{barber1.full_name}, #{barber2.full_name}"

# Create services
services_data = [
  {
    name: 'Corte Masculino Clássico',
    description: 'Corte tradicional masculino com acabamento perfeito e estilização personalizada.',
    price: 35.00,
    duration: 45,
    image_url: 'https://images.pexels.com/photos/1319460/pexels-photo-1319460.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Barba Completa',
    description: 'Aparar, modelar e finalizar a barba com produtos premium para hidratação.',
    price: 25.00,
    duration: 30,
    image_url: 'https://images.pexels.com/photos/1570807/pexels-photo-1570807.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Corte + Barba',
    description: 'Pacote completo com corte masculino e tratamento de barba.',
    price: 55.00,
    duration: 75,
    image_url: 'https://images.pexels.com/photos/1813272/pexels-photo-1813272.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Corte Degradê',
    description: 'Corte moderno com degradê lateral e superior estilizado.',
    price: 40.00,
    duration: 50,
    image_url: 'https://images.pexels.com/photos/1805600/pexels-photo-1805600.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Sobrancelha Masculina',
    description: 'Design e limpeza das sobrancelhas masculinas com técnica profissional.',
    price: 15.00,
    duration: 20,
    image_url: 'https://images.pexels.com/photos/1570807/pexels-photo-1570807.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Tratamento Capilar',
    description: 'Hidratação e tratamento para cabelo masculino com produtos premium.',
    price: 45.00,
    duration: 40,
    image_url: 'https://images.pexels.com/photos/1319460/pexels-photo-1319460.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Corte Infantil',
    description: 'Corte especial para crianças até 12 anos com paciência e carinho.',
    price: 25.00,
    duration: 30,
    image_url: 'https://images.pexels.com/photos/1805600/pexels-photo-1805600.jpeg?auto=compress&cs=tinysrgb&w=800'
  },
  {
    name: 'Pacote Noivo',
    description: 'Serviço completo para noivos: corte, barba, sobrancelha e tratamento.',
    price: 120.00,
    duration: 120,
    image_url: 'https://images.pexels.com/photos/1813272/pexels-photo-1813272.jpeg?auto=compress&cs=tinysrgb&w=800'
  }
]

services_data.each do |service_data|
  service = Service.find_or_create_by(name: service_data[:name]) do |s|
    s.description = service_data[:description]
    s.price = service_data[:price]
    s.duration = service_data[:duration]
    s.image_url = service_data[:image_url]
    s.active = true
  end
  puts "Service created: #{service.name}"
end

# Create sample client
client = User.find_or_create_by(email: 'cliente@exemplo.com') do |user|
  user.first_name = 'Cliente'
  user.last_name = 'Exemplo'
  user.phone = '(11) 96666-6666'
  user.role = :client
  user.password = 'password123'
  user.password_confirmation = 'password123'
end

puts "Sample client created: #{client.email}"

# Create sample appointments
corte_classico = Service.find_by(name: 'Corte Masculino Clássico')
barba_completa = Service.find_by(name: 'Barba Completa')

if corte_classico && barba_completa
  # Future appointment
  appointment1 = Appointment.find_or_create_by(
    user: client,
    barber: barber1,
    scheduled_at: 2.days.from_now.beginning_of_day + 10.hours
  ) do |apt|
    apt.status = :confirmed
    apt.notes = 'Cliente prefere corte mais curto nas laterais'
    apt.total_price = corte_classico.price
  end

  if appointment1.persisted? && appointment1.appointment_services.empty?
    appointment1.appointment_services.create(service: corte_classico)
    puts "Sample appointment created for #{appointment1.scheduled_at}"
  end

  # Past appointment
  appointment2 = Appointment.find_or_create_by(
    user: client,
    barber: barber2,
    scheduled_at: 1.week.ago.beginning_of_day + 14.hours
  ) do |apt|
    apt.status = :completed
    apt.total_price = corte_classico.price + barba_completa.price
  end

  if appointment2.persisted? && appointment2.appointment_services.empty?
    appointment2.appointment_services.create(service: corte_classico)
    appointment2.appointment_services.create(service: barba_completa)
    puts "Sample past appointment created"
  end
end

puts "\n✅ Seed data created successfully!"
puts "\n📋 Login credentials:"
puts "Admin: admin@barbershoppro.com / password123"
puts "Barbeiro 1: carlos@barbershoppro.com / password123"
puts "Barbeiro 2: joao@barbershoppro.com / password123"
puts "Cliente: cliente@exemplo.com / password123"