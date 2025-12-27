Rails.application.routes.draw do
  resources :users, only: [] do
    resources :redemptions, only: [:index, :create]
  end

  namespace :admin do
    resources :perks, only: [:index] do
      collection do
        post :import
      end
    end
  end
end
