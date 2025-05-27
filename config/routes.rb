Rails.application.routes.draw do
  # devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users, path: '', path_names: {
    sign_in: 'login',
    sign_out: 'logout',
    registration: 'signup'
  },
  controllers: {
    sessions: 'api/users/sessions',
    registrations: 'api/users/registrations'
  }

  namespace :api do
    #TODO: UserProfileRoutes
    get 'user_profile' => 'users/profile#index'
    patch 'update_user_profile' => 'users/profile#update_user_profile'
    get 'category_lists' => 'common#category_list'
    #TODO: CRUD Route for Blog Posts
    resources :blog_posts

    #Todo: followers
    post 'create_follower' => 'followers#create_follower'
    delete 'destroy_following' => 'followers#destroy_following'

  end
  
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
