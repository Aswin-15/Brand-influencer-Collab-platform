class ProfilesController < ApplicationController
  before_action :set_profile, only: [:show, :edit, :update]
  before_action :authenticate_user!

  def show
  end

  def edit
    unless @profile.user == current_user
      redirect_to root_path, alert: "You are not authorized to edit this profile."
    end
  end

  def update
    if @profile.user == current_user && @profile.update(profile_params)
      redirect_to profile_path(@profile), notice: "Profile updated successfully!"
    else
      flash.now[:alert] = "Failed to update profile."
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_profile
    @profile = Profile.find_by(id: params[:id])
    redirect_to root_path, alert: "Profile not found" unless @profile
  end

  def profile_params
    params.require(:profile).permit(:bio, :followers, :social_media, :profile_url)
  end

  def authenticate_user!
    redirect_to login_path, alert: "Please log in first." unless session[:user_id]
  end
end
