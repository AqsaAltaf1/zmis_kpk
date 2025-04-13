class DistrictPayment < ApplicationRecord
  belongs_to :district
  
  validates :financial_year, presence: true
  validates :installment, presence: true
  validates :district_id, presence: true
  
  scope :current_year, ->(year) { where(financial_year: year) }
  scope :by_installment, ->(installment) { where(installment: installment) }
end
