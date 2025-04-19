Rails.application.routes.draw do
  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'
  root "home#index"
  resources :hospital_users
  resources :sec_users
  resources :pza_admins do
    collection do
      get 'district_report', to: 'pza_admins#district_report', as: 'district_report'
      get 'user_management', to: 'pza_admins#user_management', as: 'user_management'
      get 'institute_registration', to: 'pza_admins#institute_registration', as: 'institute_registration'
    end
  end
  get 'pza_lzcwise_report', to: 'home#pza_lzcwise_report'
  resources :users
  resources :designations
  resources :districts
  resources :employees
  resources :categories
  resources :add_posts
  resources :adminexp_payment_months
  resources :admin_expense_headwise_allocations
  resources :disease_lists
  resources :district_passbooks
  resources :district_payments
  resources :district_shares, only: [:index] do
    collection do
      post :manage_district_payment
      get :print_district_shares
    end
  end
  resources :dist_hc_expenses
  resources :dist_head_wise_funds
  resources :dm_mustahiqeens
  resources :employee_histories
  resources :esa_mustahiqeens
  resources :esp_mustahiqeens
  resources :foundations
  resources :guzara_allowance_mustahiqeens
  resources :guzara_allowance_mustahiqeen_details
  resources :hc_mustahiqeens
  resources :headwise_fund_disbursements
  resources :head_wise_funds
  resources :hoa_lists
  resources :hospital_payments
  resources :institution_lists
  resources :lzc_lists
  resources :madrassa_lists
  resources :masterfields
  resources :ma_mustahiqeens
  resources :ma_paid_mustahiqeens
  resources :medicine_lists
  resources :mustahiqeens
  resources :mustahiqeen_details
  resources :mustahiqeen_payments
  resources :natural_calamity_funds, only: [:new, :create]
  resources :orphans
  resources :patients
  resources :posting_transfers
  resources :pt_treatments
  resources :pza_funds
  resources :pza_yearly_fund_allocations
  resources :pzf_disbursements
  resources :pzf_funds
  resources :repeated_pt_lists
  resources :year_installments
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
