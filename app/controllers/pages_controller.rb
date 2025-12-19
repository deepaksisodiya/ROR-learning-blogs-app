class PagesController < ApplicationController
  def about
    @name = "Ruby on Rails Developer"
    @skills = [ "Ruby", "Rails", "HTML", "CSS", "JavaScript" ]
    @experience_years = 10
    @current_time = Time.now.strftime("%B %d, %Y at %I:%M %p")
  end
end
