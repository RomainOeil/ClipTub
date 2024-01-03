Rails.application.routes.draw do
  root 'pages#signup'
  get '/', to: 'pages#index'
  get '/index', to: 'pages#index'
  get '/signup', to: 'pages#signup'
  get '/login', to: 'pages#login'
  get '/new', to: 'pages#new'
  get '/create', to: 'pages#create'
  get '/select_game', to: 'pages#select_game'
  get '/select_user', to: 'pages#select_user'
  post '/login', to: 'pages#login'
  post '/logout', to: 'pages#logout'
  post '/signup', to: 'pages#signup'
  post '/new', to: 'pages#new'
  post '/create', to: 'pages#create'
  post '/select_game', to: 'pages#select_game'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
