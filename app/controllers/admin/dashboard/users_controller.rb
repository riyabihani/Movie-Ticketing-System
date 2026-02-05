module Admin
  module Dashboard
    class UsersController < ApplicationController
        before_action :require_admin
        before_action :set_user, only: [:edit, :update, :destroy]
      
        def index
          @users = User.all
        end

        def new
          @user = User.new
        end
      
        def create
          @user = User.new(user_params)
          if @user.save
            redirect_to admin_dashboard_users_path, notice: "User created successfully."
          else
            render :new
          end
        end

        def edit
          @user = User.find(params[:id])
        end

        def update
          @user = User.find(params[:id])
          if @user.update(user_params)
            redirect_to admin_dashboard_users_path, notice: 'User updated successfully.'
          else
            puts @user.errors.full_messages
            render :edit
          end
        end

        def set_user
          @user = User.find(params[:id])
        end

        def destroy
          @user.destroy
          respond_to do |format|
            format.html { redirect_to admin_dashboard_users_path, notice: 'User was successfully deleted.' }
            format.json { head :no_content }
          end
        end
      
        private
      
        def user_params
          params.require(:user).permit(:name, :email, :username, :password, :password_confirmation, :phone_number, :address)
        end
    end
  end
end