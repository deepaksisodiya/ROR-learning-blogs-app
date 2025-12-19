class HomeController < ApplicationController
  def index
     @welcome_message = "Welcome to My Rails Blog!"
     @current_time = Time.now.strftime("%B %d, %Y at %I:%M %p")
  end
end
