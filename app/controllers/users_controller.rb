class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :require_admin, only: [:index, :destroy]
  before_action :require_same_user_or_admin, only: [:edit, :update]
  before_action :redirect_if_logged_in, only: [:new, :create] # Prevent logged-in users from signing up

  # Admin: List all users (Admins Only)
  def index
    @users = User.all
  end

  # Show a single user (Anyone can view their own profile)
  def show
  end

  # New User Sign-Up Page (Only for guests)
  def new
    @user = User.new
  end

  # Create User (For Normal Users Sign-Up & Admin User Creation)
  def create
    @user = User.new(user_params)
    
    # Ensure normal sign-ups are non-admin
    @user.admin = false unless current_user&.admin?

    if @user.save
      session[:user_id] = @user.id unless current_user&.admin? # Auto login unless created by admin
      redirect_to root_path, notice: "Account created successfully!"
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ") # Display validation errors
      render :new, status: :unprocessable_entity
    end
  end

  # Edit user profile (Only the user or admin can edit)
  def edit
  end

  # Update user profile (Only the user or admin can update)
  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile updated successfully."
    else
      render :edit
    end
  end

  # Admin: Delete a user

  def destroy
    @user.destroy
    respond_to do |format|
      format.html { redirect_to admin_dashboard_users_path, notice: 'User was successfully deleted.' }
      format.json { head :no_content }
    end
  end


  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :username, :email, :password, :password_confirmation, :phone_number, :address, :admin)
  end

  # Only admins can access certain actions
  def require_admin
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied. Admins only!"
    end
  end

  # Users can only edit/update their own profiles, but admins can edit anyone
  def require_same_user_or_admin
    unless current_user == @user || current_user&.admin?
      redirect_to root_path, alert: "You can only edit your own profile!"
    end
  end
end
