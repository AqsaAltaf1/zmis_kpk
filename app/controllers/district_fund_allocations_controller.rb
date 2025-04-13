class DistrictFundAllocationsController < ApplicationController
  before_action :set_financial_data
  
  def index
    @district_payments = DistrictPayment.includes(:district)
                                      .where(financial_year: @financial_year, 
                                            installment: @financial_installment)
  end

  def print_dist_payment
    @district_payments = DistrictPayment.includes(:district)
                                      .where(financial_year: @financial_year, 
                                            installment: @financial_installment)
    render layout: 'print'
  end

  private

  def set_financial_data
    @financial_data = YearInstallment.where(status: 1).first
    @financial_year = @financial_data&.financial_year
    @financial_installment = @financial_data&.installment
  end
end 