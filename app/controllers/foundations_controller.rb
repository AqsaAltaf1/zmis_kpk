class FoundationsController < ApplicationController
  before_action :set_foundation, only: [:show, :edit, :update, :destroy]

  def new
    @foundation = Foundation.new
  end

  def create
    @foundation = Foundation.new(foundation_params)
    if @foundation.save
      flash[:success] = "Foundation added successfully!"
      redirect_to institute_registration_pza_admins_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_foundation
    @foundation = Foundation.find(params[:id])
  end

  def foundation_params
    params.require(:foundation).permit(:foundation_name, :username, :password, :address, :role, :status)
  end
end
