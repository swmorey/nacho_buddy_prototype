Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "prototype#landing"
  get "style-guide", to: "prototype#style_guide"

  post "journeys/:persona", to: "prototype#select_persona", as: :select_persona
  post "reset", to: "prototype#reset", as: :reset_prototype

  get "welcome", to: "prototype#welcome"
  post "welcome", to: "prototype#start_journey"
  post "welcome/social/:provider", to: "prototype#social_login", as: :social_login

  get "profile", to: "prototype#profile"
  patch "profile", to: "prototype#update_profile"
  post "profile/reroll", to: "prototype#reroll_username", as: :reroll_username

  get "vibe", to: "prototype#vibe"
  patch "vibe", to: "prototype#update_vibe"

  get "feed", to: "prototype#feed"
  patch "feed", to: "prototype#update_feed"

  get "plan", to: "prototype#plan"
  patch "plan", to: "prototype#save_plan"

  get "details/:slug", to: "prototype#details", as: :buddy_details
  post "details/:slug/join", to: "prototype#join", as: :join_buddy

  get "match", to: "prototype#match"
  post "match/calendar", to: "prototype#add_calendar", as: :add_calendar

  get "chat", to: "prototype#chat"
  post "chat/reply", to: "prototype#send_chat", as: :reply_chat
  post "chat/complete", to: "prototype#complete_meal", as: :complete_meal

  get "review", to: "prototype#review"
  patch "review", to: "prototype#submit_review"
end
