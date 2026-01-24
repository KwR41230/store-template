# config/initializers/mailersend.rb
require "mailersend-ruby"

MailersendRuby.configure do |config|
  config.api_key = Rails.application.credentials.dig(:mailersend, :api_key) || ENV['MAILERSEND_API_KEY']
end
