class NaturalCalamityFund < ApplicationRecord
  
  validates :financial_year, presence: true
  validates :amount_allocated, presence: true
  validates :district_id, presence: true
  
  scope :by_year, ->(year) { where(financial_year: year) }
  
  def self.total_disbursement(year)
    by_year(year).sum(:amount_allocated)
  end
end
