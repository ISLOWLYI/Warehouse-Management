Rails.application.routes.draw do
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  devise_for :users, controllers: {
    registrations: "users/registrations",
    sessions: "users/sessions"
  }

  devise_scope :user do
    get "/logout" => "devise/sessions#destroy"
  end

  root "home#index"

  resources :warehouses do
    resources :products do
      member do
        patch :write_off
        patch :add_stock
      end
    end
    resources :warehouse_users, path: "users", only: [:index, :create, :update, :destroy] do
      member do
        patch :deactivate
        patch :update_role
      end
      collection do
        post :invite
      end
    end
    member do
      get :map
    end
  end

  get "about", to: "home#about"

  resources :logs, only: [:index]

  get "invitations/accept", to: "invitations#accept", as: :accept_invitation
  post "invitations/complete", to: "invitations#complete", as: :complete_invitation
end