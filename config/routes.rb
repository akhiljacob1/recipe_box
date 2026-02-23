Rails.application.routes.draw do
  root "recipes#index"
  resources :recipes, only: %i[index new create edit update destroy]
end
