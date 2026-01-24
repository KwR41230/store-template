class PagesController < ApplicationController
  allow_unauthenticated_access
  
  def about
  end

  def contact
  end

  def send_contact
    name = params[:name]
    email = params[:email]
    message = params[:message]

    ContactMailer.contact_email(name, email, message).deliver_later

    redirect_to contact_path, notice: "Thanks for reaching out! We'll get back to you soon."
  end
end
