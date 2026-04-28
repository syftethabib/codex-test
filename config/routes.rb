Rails.application.routes.draw do
  root 'planner#index'

  get 'planner', to: 'planner#index'
  post 'planner/generate_schedule', to: 'planner#generate_schedule', as: :generate_schedule
  patch 'planner/sessions/:id/toggle', to: 'planner#toggle_session', as: :toggle_session
end
