Rails.application.routes.draw do
  root "bills#new"
  resources :bills, only: [:new, :create]
  
  # Add this line to redirect any manual [GET] /bills back to the home page
  get '/bills', to: redirect('/')
end