module Admin
  module Dashboard
    class MoviesController < ApplicationController
      before_action :require_admin
      before_action :set_movie, only: [:edit, :update, :destroy]

      def index
        @movies = Movie.all
      end

      def new
        @movie = Movie.new
      end

      def create
        @movie = Movie.new(movie_params)
        if @movie.save
          redirect_to admin_dashboard_movies_path, notice: "Movie successfully added!"
        else
          puts @movie.errors.full_messages
          render :new, status: :unprocessable_entity
        end
      end

      def edit
      end

      def update
        if @movie.update(movie_params)
          redirect_to admin_dashboard_movies_path, notice: "Movie successfully updated!"
        else
          render :edit, status: :unprocessable_entity
        end
      end

      def destroy
        @movie.destroy
        redirect_to admin_dashboard_movies_path, notice: "Movie successfully deleted!"
      end

      private

      def set_movie
        @movie = Movie.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        redirect_to admin_dashboard_movies_path, alert: "Movie not found."
      end

      def movie_params
        params.require(:movie).permit(:title, :description, :genre, :duration, :language, :rating, :release_date, :poster)
      end
    end
  end
end
