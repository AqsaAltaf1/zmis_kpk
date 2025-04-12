class SessionsController < ApplicationController
  def new
    @dashboard_name = params[:type]&.capitalize || "Default" # Get dashboard name from params
  end

  def create
    user = find_user(params[:username])
    @dashboard_name = params[:type]&.capitalize || "Default" # Ensure it's set for rendering new
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      session[:user_type] = user.class.name  # Store the model type in session
      flash[:notice] = "Logged in successfully"
      redirect_to role_based_redirect_path(user)  # Redirect based on role
    else
      flash[:alert] = "Invalid username or password"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session # This clears the entire session
    flash[:notice] = "Logged out successfully"
    redirect_to login_path
  end

  private

  def find_user(username)
    HospitalUser.find_by(username: username) ||
    SecUser.find_by(username: username) ||
    PzaAdmin.find_by(username: username) ||
    District.find_by(username: username) ||
    Foundation.find_by(username: username)
  end

  def role_based_redirect_path(user)
    case user.class.name
    when "HospitalUser"
      hospital_users_path
    when "SecUser"
      sec_users_path
    when "PzaAdmin"
      pza_admins_path
    when "District"
      districts_path
    when "Foundation"
      foundations_path
    else
      root_path  # Fallback if user type is unknown
    end
  end
end

