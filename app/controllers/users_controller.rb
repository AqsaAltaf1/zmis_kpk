class UsersController < ApplicationController
  before_action :set_user, only: %i[show edit update destroy]

  def index
    @users = User.all
  end

  def show
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      flash[:success] = "User Created successfully!"
      redirect_to user_management_pza_admins_path
    else
      render :new
    end
  end

  def edit
  end

  def update
    @user.update(updated_by: current_user.username)
    if @user.update(user_params)
      flash[:success] = "User updated successfully!"
      redirect_to user_management_pza_admins_path
    else
      render :edit
    end
  end

  def destroy
    @user.destroy
    flash[:success] = "User deleted successfully!"
    redirect_to user_management_pza_admins_path
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:entity_name, :username, :password, :role, :district_id, :districtName, :zakat_paid_staff_id, :test, :Version, :MacAddress, :IMEINo, :LangLat, :status, :ShowFormHawalgi, :ShowGAForm, :ShowPayment, :updatedBy, :updatedOn)
  end
end
