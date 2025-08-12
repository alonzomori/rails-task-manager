Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # List the tasks
  get "/tasks", to: "tasks#index", as: :tasks
  # Add new tasks to the list
  get "/tasks/new", to: "tasks#new", as: :new_task
  # View the details of the tasks (Keyword:Find)
  get "/tasks/:id", to: "tasks#show", as: :task
  # Edit a task
  patch "/tasks/:id", to: "tasks#update", as: :task
  # Creates the instance of tasks
  post "/tasks", to: "tasks#create"
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
