Rails.application.routes.draw do
  root "recipes#index"
  resources :recipes, only: %i[index new create update destroy]
end
