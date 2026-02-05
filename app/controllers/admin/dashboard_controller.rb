module Admin
  class DashboardController < ApplicationController
    before_action :require_admin

    def index
      @users = User.all
      @movies = Movie.all
    end

    private

    def require_admin
      unless current_user&.admin?
        redirect_to root_path, alert: "Unauthorized access."
      end
    end
  end
end
