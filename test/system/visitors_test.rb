require "application_system_test_case"

class VisitorsTest < ApplicationSystemTestCase
  test "visiting the home page" do
    visit root_url
  
    assert_selector "a", text: "KEVIN'S STORE"
    assert_text "Forged in the wild"
  end

  test "sending a contact message" do
    visit contact_url

    fill_in "Name", with: "System Test User"
    fill_in "Email", with: "system@example.com"
    fill_in "Message", with: "This is a test message from Capybara."

    click_on "Send Message"

    assert_text "Thanks for reaching out!"
  end
end
