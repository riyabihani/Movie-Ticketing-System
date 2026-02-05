class ShowsController < ApplicationController
  before_action :set_movie
  before_action :require_login

  def index
    @shows = @movie.shows.upcoming
  end

  def show
    @show = Show.find(params[:id])
  end

  private

  def set_movie
    @movie = Movie.find(params[:movie_id])
  end
end
