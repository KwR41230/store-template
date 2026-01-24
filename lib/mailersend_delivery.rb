require "mailersend-ruby"

class MailersendDelivery
  def initialize(settings)
    @api_token = settings[:api_key]
  end

  def deliver!(mail)
    client = Mailersend::Client.new(@api_token)
    email = Mailersend::Email.new(client)

    # Recipients
    # The SDK appends with << so we must add one by one to avoid nesting arrays
    Array(mail.to).each do |to|
      email.add_recipients('email' => to)
    end
    
    # From
    from_addr = mail.from.first
    # Attempt to get display name, fallback to address
    from_name = mail[:from].display_names.first rescue from_addr
    email.add_from('email' => from_addr, 'name' => from_name)

    # Subject
    email.add_subject(mail.subject)
    
    # Content
    if mail.html_part
      email.add_html(mail.html_part.body.decoded)
      email.add_text(mail.text_part.body.decoded) if mail.text_part
    elsif mail.content_type =~ /html/
      email.add_html(mail.body.decoded)
    else
      email.add_text(mail.body.decoded)
    end
    
    # Reply-To
    if mail.reply_to
      Array(mail.reply_to).each do |rt|
        email.add_reply_to('email' => rt)
      end
    end

    email.send
  end
end
