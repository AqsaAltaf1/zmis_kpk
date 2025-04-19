class DistrictSharesController < ApplicationController
  before_action :set_financial_data
  
  def index
    @total_rzf = HeadWiseFund.regular_zakat_fund(@financial_year, @financial_installment)
    @total_rzf_merged = 246295400 # This should come from configuration or DB
    @total_rzf_settled = @total_rzf - @total_rzf_merged
    
    # Population calculations
    @settled_population = DistrictShare.settled.sum(:population)
    @merged_population = DistrictShare.merged.sum(:population)
    
    # Get percentages from current year installment
    @percentages = YearInstallment.current_percentages(@financial_year, @financial_installment)
    
    # NCF calculations
    @ncf_fund = HeadWiseFund.natural_calamity_fund(@financial_year, @financial_installment)
    @ncf_disbursement = NaturalCalamityFund.total_disbursement(@financial_year)
    @ncf_balance = @ncf_fund - @ncf_disbursement
    
    # Get district data
    @settled_district_shares = DistrictShare.settled.includes(:district_payments)
    @merged_district_shares = DistrictShare.merged.includes(:district_payments)
  end

  def manage_district_payment
    @district_payment = DistrictPayment.new(district_payment_params)
    
    if @district_payment.save
      flash[:success] = 'Fund allocated successfully'
    else
      flash[:error] = 'Failed to allocate fund'
    end
    
    redirect_to district_shares_path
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

  def district_payment_params
    params.require(:district_payment).permit(
      :district_id, :financial_year, :installment,
      :ga_amount, :ma_amount, :dm_amount, :hc_amount,
      :esa_amount, :esp_amount, :admin_expenses
    )
  end
end
