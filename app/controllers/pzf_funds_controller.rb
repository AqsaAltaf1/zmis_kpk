class PzfFundsController < ApplicationController
  def index
    @pzf_funds = PzfFund.all
  end

  def show
    @pzf_fund = PzfFund.find(params[:id])
  end

  def new
    @pzf_fund = PzfFund.new
  end

  def create
    @pzf_fund = PzfFund.new(pzf_fund_params)

    # Set additional fields safely
    if params[:district].present?
      @pzf_fund.district_hospital_id = params[:district]
    elsif params[:hospital].present?
      @pzf_fund.district_hospital_id = params[:hospital]
    end

    @pzf_fund.account_head = params[:hosp_acc_head] if params[:hosp_acc_head].present?
    @pzf_fund.account_head = params[:dist_acc_head] if params[:dist_acc_head].present?
    @pzf_fund.add_date = Date.today
    @pzf_fund.status = 1

    if @pzf_fund.save
      flash[:success] = "Record Added Successfully..!"
      redirect_to pza_admins_path
    else
      flash[:error] = "Error: Could not save record!"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @pzf_fund = PzfFund.find(params[:id])
  end

  def update
    @pzf_fund = PzfFund.find(params[:id])
    if @pzf_fund.update(pzf_fund_params)
      flash[:success] = "Record Updated Successfully..!"
      redirect_to pza_admins_path
    else
      flash[:error] = "Error updating record!"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @pzf_fund = PzfFund.find(params[:id])
    if @pzf_fund.destroy
      flash[:success] = "Record Deleted Successfully..!"
    else
      flash[:error] = "Error deleting record!"
    end
    redirect_to pzf_funds_path
  end

  private

  def pzf_fund_params
    params.require(:pzf_fund).permit(
      :payment_received, 
      :cheque_no, 
      :cheque_date, 
      :financial_year, 
      :payment_rec_from, 
      :hospital_id, 
      :district_id,
      :dist_account_head,
      :hos_account_head,    
      :remarks
    )
  end
end
