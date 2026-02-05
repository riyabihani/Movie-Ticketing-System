class MoviesController < ApplicationController
  before_action :require_login

  def index
    @movies = Movie.all.order(release_date: :desc) # Order by release date
  end

  def show
    @movie = Movie.find(params[:id])
  end
end
