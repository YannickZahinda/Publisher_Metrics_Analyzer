Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do 
      resources :publishers, only: [:index, :show]
      resources :campaigns, only: [:create, :index]
      resources :impressions, only: [:create, :index]
      get "analytics/top_publishers", to: "analytics#top_publishers"
    end
  end
end
