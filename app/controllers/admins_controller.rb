class AdminsController < ApplicationController
  before_action :require_admin
  
  def dashboard
    @users = User.all
    @movies = Movie.all # We will add movies later
  end

  private
end
