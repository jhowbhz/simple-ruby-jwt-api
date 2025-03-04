Rails.application.routes.draw do
  # Verifica a saúde da aplicação
  get "up" => "rails/health#show", as: :rails_health_check

  # Define o root path (página inicial)
  root "users#index"

  # Rotas do recurso de usuários
  resources :users

  # Rotas da API
  namespace :api do
    post 'login', to: 'auth#login'
    post 'register', to: 'auth#register'
    get 'profile', to: 'auth#profile'
  end
  
end
