Rails.application.routes.draw do
  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check
  
  resources :credit_cards, only: [:index, :new, :create, :edit, :update, :destroy]
  get '/profile', to: 'profiles#index', as: 'profile'
  get '/profile/edit', to: 'profiles#edit', as: 'edit_profile'
  patch '/profile', to: 'profiles#update'
  delete '/profile', to: 'profiles#destroy', as: 'delete_profile'

  # Root path (homepage)
  root "movies#index"

  # Users routes (for sign-up and profile viewing)
  resources :users, only: [:new, :create, :show, :edit, :update, :destroy]

  get "signup", to: "users#new"    # Show signup form
  post "signup", to: "users#create" # Handle signup form submission


  resources :tickets 

  # Movies
  resources :movies do
    resources :shows, only: [:index, :show] do
      resources :tickets, only: [:new, :create] # Nested under shows
    end
  end
  
  # Authentication routes
  resources :sessions, only: [:new, :create, :destroy]

  get "login", to: "sessions#new"   # Show login form
  post "login", to: "sessions#create" # Handle login
  get "logout", to: "sessions#destroy" # Handle logout

  # Admin dashboard route
  # get "admin/dashboard", to: "admins#dashboard"


  namespace :admin do
    get "dashboard", to: "dashboard#index"
    namespace :dashboard do
      resources :users, only: [:index, :edit, :update, :show, :destroy, :new, :create]
      resources :tickets, only: [:index, :update, :destroy, :new, :create]
  
      resources :movies do
        resources :shows
      end

      resources :screens
    end
  end
  
end
