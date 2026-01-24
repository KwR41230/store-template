# config/initializers/mailersend.rb
require "mailersend-ruby"
require "mailersend_delivery"

# Register the custom delivery method with ActionMailer
ActionMailer::Base.add_delivery_method :mailersend, MailersendDelivery, api_key: Rails.application.credentials.dig(:mailersend, :api_key) || ENV['MAILERSEND_API_KEY']
