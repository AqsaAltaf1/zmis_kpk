module ApplicationHelper
  def financial_years_options(start_year = 2020, number_of_years = 10)
    current_year = Date.today.year
    end_year = [current_year, start_year + number_of_years - 1].max
  
    (start_year..end_year).map { |year| ["#{year}-#{year + 1}", "#{year}-#{year + 1}"] }
  end
end
