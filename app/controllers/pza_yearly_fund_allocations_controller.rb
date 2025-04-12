class PzaYearlyFundAllocationsController < ApplicationController
  def index
  end

  def show
  end

  def new
    @total_pzf_received = PzfFund.where(status: 1).sum(:payment_received)
    @total_pzf_releases = PzaYearlyFundAllocation.where(status: 1).sum(:yearly_fund)
  end

  def create
    @pza_yearly_fund_allocation = PzaYearlyFundAllocation.new(pza_yearly_fund_allocation_params)
    
    if @pza_yearly_fund_allocation.save
      flash[:success] = "Yearly Fund Allocation added successfully!"
      redirect_to new_pza_yearly_fund_allocation_path
    else
      flash[:error] = "There was an issue saving the fund allocation."
      render :new
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end

  private

  def pza_yearly_fund_allocation_params
    params.require(:pza_yearly_fund_allocation).permit(:yearly_fund, :remarks, :financial_year, :add_date, :status)
  end
end
