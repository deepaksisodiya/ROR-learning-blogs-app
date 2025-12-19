class PagesController < ApplicationController
  def about
    @name = "Ruby on Rails Developer"
    @skills = ["Ruby", "Rails", "HTML", "CSS", "JavaScript"]
    @experience_years = 10
  end
end
