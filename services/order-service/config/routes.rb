Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :orders, only: [:index, :show, :create, :update] do
        member do
          post :cancel
          post :fulfill
        end
      end
    end
  end

  get '/health', to: 'health#check'
end