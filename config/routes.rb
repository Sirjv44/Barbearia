Rails.application.routes.draw do
  devise_for :users
  root 'home#index'
  
  # Public routes
  get 'services', to: 'services#index'
  get 'about', to: 'pages#about'
  get 'contact', to: 'pages#contact'
  post 'contact', to: 'pages#create_contact'
  
  # Booking routes (for clients)
  resources :appointments, only: [:new, :create, :show, :index] do
    member do
      patch :cancel
    end
    collection do
      get :available_times
    end
  end
  
  # Admin routes
  namespace :admin do
    root 'dashboard#index'
    resources :appointments do
      member do
        patch :confirm
        patch :complete
        patch :cancel
      end
    end
    resources :clients, except: [:destroy]
    resources :services
    resources :barbers, except: [:destroy]
    resources :reports, only: [:index]
    get 'calendar', to: 'calendar#index'
  end
  
  # API routes
  namespace :api do
    namespace :v1 do
      resources :appointments, only: [:index, :create, :show, :update]
      resources :services, only: [:index]
      get 'available_slots', to: 'appointments#available_slots'
    end
  end
end