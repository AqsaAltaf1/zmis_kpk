class DistrictsController < ApplicationController
  before_action :set_district, only: [:edit, :update, :destroy]

  def new
    @district = District.new
  end

  def create
    @district = District.new(district_params)
    if @district.save
      flash[:success] = "District added successfully!"
      redirect_to institute_registration_pza_admins_path  # Redirect after success
    else
      flash[:error] = "Failed to add district. Please check the details."
      render :new  # Stay on the same page if there's an error
    end
  end

  def update
    @district = District.find(params[:id])

    if @district.update(district_params)
      flash[:success] = "District updated successfully!"
      redirect_to user_management_pza_admins_path  # Redirect after success
    else
      flash[:error] = "Failed to update district."
      render :edit  # Stay on the same page if there's an error
    end
  end

  def index
    @districts = District.all
  end

  def destroy
    @district.destroy
    redirect_to districts_path, notice: 'District was successfully deleted.'
  end

  private

  def set_district
    @district = District.find(params[:id])
  end

  def district_params
    params.require(:district).permit(:district_name, :population, :nob, :number_of_lzc, :status, :total_population, :population_percentage,:username,:password)
  end
end
