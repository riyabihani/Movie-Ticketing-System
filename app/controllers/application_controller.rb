class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?
  protect_from_forgery with: :exception

  def current_user
    begin
      @current_user ||= User.find(session[:user_id]) if session[:user_id]
    rescue ActiveRecord::RecordNotFound
      session[:user_id] = nil
      @current_user = nil
    end
  end

  def logged_in?
    !!current_user
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "You must be logged in to access this page."
    end
  end

  def redirect_if_logged_in
    if logged_in?
      redirect_to root_path, alert: "You are already logged in."
    end
  end

  def require_admin
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied. Admins only!"
    end
  end
end
