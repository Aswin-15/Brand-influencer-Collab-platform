class ApplicationController < ActionController::Base
  before_action :set_current_user
  before_action :require_login 
  helper_method :current_user

  def current_user
    Current.user
  end

  private

  def set_current_user
    if session[:user_id]
      Current.user = User.find_by(id: session[:user_id])
    end
  end


  def require_login
    unless session[:user_id]
      flash[:alert] = "Please log in first."
      redirect_to login_path
    end
  end
end
