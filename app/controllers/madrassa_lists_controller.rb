class MadrassaListsController < ApplicationController
  def index
    @madaras = MadrassaList.all
  end

  # GET /madaras_list/new
  def new
    @madara = MadrassaList.new
  end

  # POST /madaras_list
  def create
    @madara = MadrassaList.new(madaras_params)

    if @madara.save
      redirect_to institute_registration_pza_admins_path, notice: 'Madaras successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /madaras_list/:id
  def show
  end

  # GET /madaras_list/:id/edit
  def edit
  end

  # PATCH/PUT /madaras_list/:id
  def update
    if @madara.update(madaras_params)
      redirect_to institute_registration_pza_admins_path, notice: 'Madaras successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /madaras_list/:id
  def destroy
    @madara.destroy
    redirect_to institute_registration_pza_admins_path, notice: 'Madaras successfully deleted.'
  end

  private

  def set_madara
    @madara = MadrassaList.find(params[:id])
  end

  def madaras_params
    params.require(:madrassa_list).permit(:madrassa_name, :district_id, :district_name, :lzc_id, :lzc_name, :address, :status, :add_date)
  end
end

