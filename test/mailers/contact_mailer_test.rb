require "test_helper"

class ContactMailerTest < ActionMailer::TestCase
  test "contact_email" do
    mail = ContactMailer.contact_email("Kevin", "kevin@example.com", "Hello World")
    assert_equal "New Contact Form Message from Kevin", mail.subject
    assert_equal [ "hello@kevinsstore.com" ], mail.to
    assert_equal [ "kevin@example.com" ], mail.reply_to
    assert_match "Hello World", mail.body.encoded
  end
end
