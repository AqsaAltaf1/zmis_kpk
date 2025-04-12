class PzaAdminsController < ApplicationController
  def index
  end

  def show
  end

  def new
  end

  def create
  end

  def edit
  end

  def update
  end

  def destroy
  end

  def institute_registration
    if params[:district_id].present?
      @lzcs = LzcList.where(district_id: params[:district_id])
      # Generate HTML options as a string for the dropdown
      lzc_options = @lzcs.map { |lzc| "<option value='#{lzc.id}'>#{lzc.lzc_name}</option>" }.join
      render json: { lzc_options: lzc_options }

    end
  end

  def district_report
  end

  def user_management
  end
end
