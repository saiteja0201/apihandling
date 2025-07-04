Rails.application.routes.draw do
 
  
  # config/routes.rb

  resources :posts, only: [:index, :show]
get'/users',to: 'posts#index'

  
end



