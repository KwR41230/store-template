# config/initializers/mailersend.rb
require "mailersend-ruby"
require "mailersend_delivery"

# Configure the gem (optional if we pass token directly to client, but good practice)
MailersendRuby.configure do |config|
  config.api_key = Rails.application.credentials.dig(:mailersend, :api_key) || ENV['MAILERSEND_API_KEY']
end

# Register the custom delivery method with ActionMailer
ActionMailer::Base.add_delivery_method :mailersend, MailersendDelivery, api_key: Rails.application.credentials.dig(:mailersend, :api_key) || ENV['MAILERSEND_API_KEY']