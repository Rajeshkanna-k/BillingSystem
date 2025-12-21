Rails.application.routes.draw do
  root "bills#new"
  resources :bills, only: [:new, :create]
  
  get '/bills', to: redirect('/')
end