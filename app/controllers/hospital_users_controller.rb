class HospitalUsersController < ApplicationController
  before_action :set_hospital_user, only: %i[edit update destroy]

  def index
    @hospital_users = HospitalUser.all
  end

  def new
    @hospital_user = HospitalUser.new
  end

  def create
    # The role is automatically set to "hospital" and can't be changed
    @hospital_user = HospitalUser.new(hospital_user_params.merge(role: "hospital"))

    if @hospital_user.save
      flash[:success] = "Hospital user added successfully!"
      redirect_to institute_registration_pza_admins_path
    else
      flash[:error] = "Failed to add hospital user."
      render :new
    end
  end

  def edit; end

  def update
    # Ensure role is not modified and always remains "hospital"
    if @hospital_user.update(hospital_user_params.merge(role: "hospital"))
      flash[:success] = "Hospital user updated successfully!"
      redirect_to institute_registration_pza_admins_path
    else
      flash[:error] = "Failed to update hospital user."
      render :edit
    end
  end

  def destroy
    @hospital_user.destroy
    flash[:success] = "Hospital user deleted successfully!"
    redirect_to institute_registration_pza_admins_path
  end

  private

  def set_hospital_user
    @hospital_user = HospitalUser.find(params[:id])
  end

  def hospital_user_params
    params.require(:hospital_user).permit(:name, :hospital_name, :username, :password, :address, :status)
  end
end
