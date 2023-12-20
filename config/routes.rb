Rails.application.routes.draw do
  root 'pages#signup'
  get '/', to: 'pages#index'
  get '/index', to: 'pages#index'
  get '/signup', to: 'pages#signup'
  get '/login', to: 'pages#login'
  post '/login', to: 'pages#login'
  post '/logout', to: 'pages#logout'
  post '/signup', to: 'pages#signup'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
