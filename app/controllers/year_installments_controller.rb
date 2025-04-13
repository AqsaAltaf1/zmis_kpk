class YearInstallmentsController < ApplicationController
  def create
    @year_installment = YearInstallment.new(year_installment_params)
    @year_installment.add_date = Date.today
    @year_installment.status = 1

    if @year_installment.save
      flash[:success] = 'Installment Updated Successfully.'
    else
      flash[:error] = @year_installment.errors.full_messages.to_sentence
    end

    redirect_to pza_admins_path
  end

  private

  def year_installment_params
    params.require(:year_installment).permit(:financial_year, :installment, :ga_percentage, :ma_percentage, :dm_percentage, :hc_percentage, :esa_percentage, :esp_percentage)
  end
end
