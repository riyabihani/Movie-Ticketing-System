module Admin
  module Dashboard
class ScreensController < ApplicationController
  before_action :require_admin
  before_action :set_screen, only: [:edit, :update, :destroy]

  def index
    @screens = Screen.all
  end

  def new
    @screen = Screen.new
  end

  def create
    @screen = Screen.new(screen_params)
    if @screen.save
      redirect_to admin_dashboard_screens_path, notice: "Screen created successfully."
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @screen.update(screen_params)
      redirect_to admin_dashboard_screens_path, notice: "Screen updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @screen.destroy
    redirect_to admin_dashboard_screens_path, notice: "Screen deleted successfully."
  end

  private

  def set_screen
    @screen = Screen.find(params[:id])
  end

  def screen_params
    params.require(:screen).permit(:name, :total_seats, :location)
  end
  
end
end
end
