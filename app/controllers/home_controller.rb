class HomeController < ApplicationController
  def index
  end

  def pza_lzcwise_report
    @districts = District.pluck(:district_name)
    @lzcs_list = LzcList.pluck(:lzc_name)
    current_year = Time.current.year   # ✅ define it first

    @years = (2000..current_year).to_a.reverse # change 2000 to your starting year

    if params[:district].present? || params[:financial_year].present? || params[:lzc_names].present?
      @results = LzcList.all
      @results = @results.where(district_name: params[:district]) if params[:district].present?
      @results = @results.where(financial_year: params[:financial_year]) if params[:financial_year].present?
      @results = @results.where(name: params[:lzc_names]) if params[:lzc_names].present?
      @results = @results.limit(params[:limit].to_i) if params[:limit].present?
    end
  end
end
