class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_user, :logged_in?, :authorize_admin, :authorize_hospital_user

  def current_user
    return nil unless session[:user_id] && session[:user_type]

    session[:user_type].constantize.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    unless logged_in?
      flash[:alert] = "You must be logged in"
      redirect_to login_path
    end
  end

  # Example role-based authorizations
  def authorize_admin
    unless logged_in? && current_user.is_a?(PzaAdmin)
      flash[:alert] = "Access restricted to admins"
      redirect_to root_path
    end
  end

  def authorize_hospital_user
    unless logged_in? && current_user.is_a?(HospitalUser)
      flash[:alert] = "Access restricted to hospital users"
      redirect_to root_path
    end
  end
  
end
