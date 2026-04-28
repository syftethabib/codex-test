require_relative 'boot'

require 'rails/all'

Bundler.require(*Rails.groups)

module StudyBuddyPlanner
  class Application < Rails::Application
    config.load_defaults 7.1
    config.time_zone = 'UTC'
    config.eager_load = false
  end
end
