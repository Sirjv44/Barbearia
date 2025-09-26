# BarberShop Pro 💈

Sistema completo de gestão para barbearias desenvolvido em Ruby on Rails com design moderno e funcionalidades avançadas.

## 🚀 Funcionalidades Principais

### Para Clientes
- ✂️ **Agendamento Online**: Sistema intuitivo de agendamento com seleção de barbeiro, data/hora e serviços
- 📱 **Área do Cliente**: Dashboard pessoal com histórico de agendamentos
- 💰 **Catálogo de Serviços**: Visualização detalhada de todos os serviços disponíveis
- 📧 **Notificações**: E-mails de confirmação, lembretes e atualizações de status
- ❌ **Cancelamento**: Possibilidade de cancelar agendamentos com antecedência

### Para Barbeiros & Administradores
- 📊 **Dashboard Completo**: Visão geral de agendamentos, receitas e estatísticas
- 👥 **Gestão de Clientes**: Cadastro e histórico completo de atendimentos
- 💼 **Gestão de Serviços**: CRUD completo para serviços oferecidos
- 📅 **Calendário**: Visualização de agenda com filtros por barbeiro e status
- 💸 **Relatórios**: Relatórios de faturamento e performance

## 🎨 Design & Interface

- **Design Responsivo**: Funciona perfeitamente em dispositivos móveis, tablets e desktop
- **Paleta Moderna**: Cores elegantes (preto, dourado, cinza) apropriadas para o segmento
- **Animações CSS**: Micro-interações e transições suaves
- **Bootstrap 5**: Framework CSS moderno com componentes personalizados
- **FontAwesome**: Ícones profissionais em toda aplicação
- **Tipografia**: Fonte Poppins para uma aparência moderna

## 🛠️ Tecnologias Utilizadas

### Backend
- **Ruby on Rails 7.0**: Framework web robusto e seguro
- **PostgreSQL**: Banco de dados relacional via Supabase
- **Devise**: Autenticação segura com roles (cliente, barbeiro, admin)
- **Sidekiq**: Processamento assíncrono para e-mails e tarefas
- **CanCanCan**: Autorização baseada em roles

### Frontend
- **Bootstrap 5**: Framework CSS responsivo
- **Sass**: Pré-processador CSS para estilos avançados
- **Stimulus**: JavaScript framework para interatividade
- **Turbo**: Navegação SPA-like sem recarregamento de página

### Infraestrutura & Integração
- **Supabase**: Database-as-a-Service com PostgreSQL
- **Redis**: Cache e filas para Sidekiq
- **Action Mailer**: Sistema de e-mails transacionais
- **RSpec**: Testes automatizados
- **Factory Bot**: Factories para testes

## 📋 Modelos de Dados

### User (Usuário)
```ruby
- email, first_name, last_name, phone
- role: client (0), barber (1), admin (2)
- Devise fields (encrypted_password, reset_password_token, etc.)
```

### Service (Serviço)
```ruby
- name, description, price, duration (minutes)
- active (boolean), image_url
```

### Appointment (Agendamento)
```ruby
- user_id, barber_id, scheduled_at
- status: pending (0), confirmed (1), in_progress (2), completed (3), cancelled (4), no_show (5)
- notes, total_price
```

### AppointmentService (Join Table)
```ruby
- appointment_id, service_id, price_paid
```

## 🔒 Segurança & Autenticação

### Roles & Permissions
- **Cliente**: Pode criar/visualizar/cancelar próprios agendamentos
- **Barbeiro**: Pode gerenciar agendamentos atribuídos + funcionalidades de cliente
- **Admin**: Acesso completo ao sistema

### Row Level Security (RLS)
- Políticas Supabase garantem acesso apenas aos dados autorizados
- Usuários só veem seus próprios agendamentos
- Barbeiros veem agendamentos atribuídos
- Admins têm acesso completo

## 📧 Sistema de E-mails

### Templates Responsivos
- **Confirmação**: Enviado após agendamento bem-sucedido
- **Cancelamento**: Notificação de cancelamento
- **Lembretes**: Enviados 24h antes do agendamento
- **Atualizações**: Mudanças de status do agendamento

### Design Profissional
- HTML responsivo com CSS inline
- Branding consistente com cores da marca
- Layout mobile-friendly
- Informações claras e organizadas

## 🎯 Validações de Negócio

### Agendamentos
- ✅ Não permite agendamentos no passado
- ✅ Horário de funcionamento (Segunda-Sábado, 8h-18h)
- ✅ Verifica disponibilidade do barbeiro
- ✅ Barbeiro deve ter role adequada
- ✅ Cancelamento apenas com 2h+ de antecedência

### Serviços
- ✅ Nome único por serviço
- ✅ Preço deve ser maior que zero
- ✅ Duração entre 1-480 minutos
- ✅ Apenas serviços ativos visíveis publicamente

## 🚀 Como Usar

### Instalação Local
```bash
# Clone o repositório
git clone [repository-url]
cd barbershop-pro

# Instale as dependências
bundle install
npm install

# Configure o banco de dados
rails db:create
rails db:migrate

# Execute os seeds para dados iniciais
rails db:seed

# Inicie o servidor
rails server
```

### Configuração Supabase
1. Crie um projeto no [Supabase](https://supabase.com)
2. Execute as migrações SQL na pasta `supabase/migrations/`
3. Configure as variáveis de ambiente no `.env`
4. As políticas RLS são criadas automaticamente

### Credenciais de Teste
```
Admin: admin@barbershoppro.com / password123
Barbeiro: carlos@barbershoppro.com / password123
Cliente: cliente@exemplo.com / password123
```

## 📊 Arquitetura

### Padrões Utilizados
- **MVC**: Separação clara de responsabilidades
- **RESTful**: APIs seguem convenções REST
- **Service Objects**: Lógica complexa isolada em services
- **Single Responsibility**: Cada classe tem uma responsabilidade
- **DRY**: Código reutilizável e bem organizado

### Estrutura de Pastas
```
app/
├── controllers/
│   ├── admin/              # Controllers administrativos
│   └── api/                # API controllers
├── models/                 # ActiveRecord models
├── views/
│   ├── layouts/           # Layout principal
│   ├── admin/             # Views administrativas
│   └── shared/            # Partials compartilhadas
├── mailers/               # Classes de e-mail
└── assets/
    └── stylesheets/       # SCSS customizado

supabase/
└── migrations/            # Migrações SQL
```

## 🧪 Testes

### Cobertura
- **Models**: Validações, associações, métodos
- **Controllers**: Autorização, responses, redirects  
- **Mailers**: Templates e deliveries
- **Integration**: Fluxos completos de usuário

### Execução
```bash
# Executar todos os testes
bundle exec rspec

# Executar com cobertura
bundle exec rspec --format documentation
```

## 🌐 Deploy & Produção

### Variáveis de Ambiente
```env
DATABASE_URL=postgresql://...
SUPABASE_URL=https://...
SUPABASE_ANON_KEY=...
REDIS_URL=redis://...
SMTP_HOST=...
SMTP_PORT=587
```

### Considerações de Produção
- Configure SMTP para envio de e-mails
- Configure Redis para Sidekiq
- Set up SSL/HTTPS
- Configure backups automáticos
- Monitore performance e errors

## 🤝 Contribuição

### Como Contribuir
1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

### Padrões de Código
- Siga as convenções Ruby/Rails
- Use RuboCop para linting
- Escreva testes para novas funcionalidades
- Documente mudanças no README

## 📞 Suporte & Contato

### Documentação
- [Ruby on Rails Guides](https://guides.rubyonrails.org/)
- [Supabase Documentation](https://supabase.com/docs)
- [Bootstrap Documentation](https://getbootstrap.com/docs/5.0/)

### Problemas Conhecidos
- Consulte as [Issues](../../issues) no GitHub
- Para bugs, abra uma nova issue com detalhes
- Para dúvidas, use as [Discussions](../../discussions)

---

**BarberShop Pro** - Sistema completo para gestão de barbearias modernas 💈

Desenvolvido com ❤️ usando Ruby on Rails e as melhores práticas de desenvolvimento web.