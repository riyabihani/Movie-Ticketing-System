module Admin
  module Dashboard
    class ShowsController < ApplicationController
      before_action :require_admin
      before_action :set_movie
      before_action :set_show, only: [:edit, :update, :destroy]

      # 1. Show List
      def index
        @shows = @movie.shows.includes(:movie).order(date: :asc)
      end

      # 2. New Show Form
      def new
        @show = @movie.shows.build
      end

      # 3. Create Show
      def create
        @show = @movie.shows.build(show_params)
        if @show.save
          redirect_to admin_dashboard_movie_shows_path(@movie), notice: "Show created successfully!"
        else
          flash.now[:alert] = @show.errors.full_messages.join(", ")  # Display validation errors
          render :new, status: :unprocessable_entity
        end
      end      

      # 4. Edit Show Form
      def edit
      end

      # 5. Update Show
      def update
        if @show.update(show_params)
          redirect_to admin_dashboard_movie_shows_path(@movie), notice: "Show updated successfully!"
        else
          flash.now[:alert] = "Failed to update show."
          render :edit, status: :unprocessable_entity
        end
      end

      # 6. Delete Show
      def destroy
        @show.destroy
        redirect_to admin_dashboard_movie_shows_path(@movie), notice: "Show deleted successfully."
      end

      private

      # Set movie from route params
      def set_movie
        @movie = Movie.find(params[:movie_id])
      end

      # Set show from route params
      def set_show
        @show = @movie.shows.find(params[:id])
      end

      # Strong parameters
      def show_params
        params.require(:show).permit(:movie_id, :date, :time, :seats_available, :ticket_price, :screen_id)
      end      
    end
  end
end
