class ProfilesController < ApplicationController

#   before_action :authenticate_user! # Ensure user is logged in


  def index  # Use `index` if you are using `get '/profile'`
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(profile_params)
      redirect_to profile_path, notice: "Profile updated successfully!"
    else
      render :edit, alert: "Error updating profile."
    end
  end

  def destroy
    @user = current_user
    if @user.destroy
      reset_session  # Log out the user after deletion
      flash[:notice] = "Your account has been deleted successfully."
      redirect_to login_path
    else
      flash[:alert] = "Something went wrong. Try again."
      redirect_to profile_path
    end
  end

  private

  def profile_params
    params.require(:user).permit(:email, :phone_number, :address)
  end

end
