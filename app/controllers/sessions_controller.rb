class SessionsController < ApplicationController
  before_action :redirect_if_logged_in, only: [:new]

  def new
  end

  def create
  user = User.find_by(username: params[:session][:username]) # Use params
  if user.nil? || !user.authenticate(params[:session][:password])
    flash[:alert] = "Invalid username or password."
    redirect_to login_path
  else
    session[:user_id] = user.id
    if user.admin?
      redirect_to admin_dashboard_path, notice: "Logged in successfully as admin."
    else
      redirect_to root_path, notice: "Logged in successfully."
    end
  end
end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out successfully."
  end
end