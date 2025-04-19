class HeadWiseFundsController < ApplicationController
  before_action :set_head_wise_fund, only: [:show, :edit, :update, :destroy]
  before_action :set_financial_data

  def index
    @head_wise_funds = HeadWiseFund.by_year_and_installment(
      @financial_year, 
      @financial_installment
    )
    @total_pzf_received = PzfFund.where(status: 1).sum(:payment_received)
    @total_pzf_releases = PzaYearlyFundAllocation.where(status: 1).sum(:yearly_fund)
  end

  def show
  end

  def new
    @head_wise_fund = HeadWiseFund.new
    @head_wise_funds = HeadWiseFund.by_year_and_installment(
      @financial_year, 
      @financial_installment
    )
    @total_pzf_received = PzfFund.where(status: 1).sum(:payment_received)
    @total_pzf_releases = PzaYearlyFundAllocation.where(status: 1).sum(:yearly_fund)
  end

  def create
    @total_pzf_received = PzfFund.where(status: 1).sum(:payment_received)
    @total_pzf_releases = PzaYearlyFundAllocation.where(status: 1).sum(:yearly_fund)
    @head_wise_fund = HeadWiseFund.new(head_wise_fund_params)
    @head_wise_fund.add_date = Date.current
    @head_wise_fund.status = 1
    if @head_wise_fund.save
      flash[:success] = 'Record Added Successfully!'
      redirect_to head_wise_funds_path
    else
      flash.now[:error] = 'Record already exists.'
      redirect_to head_wise_funds_path
    end
  end

  def edit
  end

  def update
    if @head_wise_fund.update(head_wise_fund_params)
      flash[:success] = 'Record Updated Successfully!'
      redirect_to head_wise_funds_path
    else
      render :edit
    end
  end

  def destroy
    @head_wise_fund.destroy
    flash[:success] = 'Record deleted successfully'
    redirect_to head_wise_funds_path
  end

  private

  def set_head_wise_fund
    @head_wise_fund = HeadWiseFund.find(params[:id])
  end

  def set_financial_data
    @financial_data = YearInstallment.active.first
    @financial_year = @financial_data&.financial_year
    @financial_installment = @financial_data&.installment
  end

  def head_wise_fund_params
    params.require(:head_wise_fund).permit(
      :account_head,
      :financial_year,
      :installment,
      :amount_allocated,
      :description
    )
  end
end
