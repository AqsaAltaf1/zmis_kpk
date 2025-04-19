class NaturalCalamityFundsController < ApplicationController
  before_action :set_natural_calamity_fund, only: [:edit, :update, :destroy]
  before_action :set_financial_data
  def index
    @natural_calamity_funds = NaturalCalamityFund.all
  end

  def new
    @district_payment = NaturalCalamityFund.new
  end

  def create
    @district_payment = NaturalCalamityFund.new(natural_calamity_fund_params)
    if @district_payment.save
      redirect_to district_shares_path, notice: "Fund successfully allocated."
    else
      render :new
    end
  end

  def edit
    @district_payment = @natural_calamity_fund
  end

  def update
    if @natural_calamity_fund.update(natural_calamity_fund_params)
      redirect_to district_shares_path, notice: "Fund updated."
    else
      render :edit
    end
  end

  def destroy
    @natural_calamity_fund.destroy
    redirect_to natural_calamity_funds_path, notice: "Fund deleted."
  end

  private

  def set_financial_data
    current_year = Date.today.year
    next_year_short = (current_year + 1).to_s[-2..]  # Get last 2 digits
    previous_year = current_year - 1
    formatted_financial_year = "#{current_year}-#{next_year_short}"
    @financial_data = YearInstallment.find_by(financial_year: formatted_financial_year, status: 1)
    @financial_year = @financial_data&.financial_year
    @financial_installment = @financial_data&.installment
    @total_allocated = HeadWiseFund.where(financial_year: formatted_financial_year).sum(:amount_allocated)
  end

  def set_natural_calamity_fund
    @natural_calamity_fund = NaturalCalamityFund.find(params[:id])
  end

  def natural_calamity_fund_params
    params.require(:natural_calamity_fund).permit(:district_id, :financial_year, :amount_allocated, :cheque_no, :remarks, :add_date, :status)
  end
end
