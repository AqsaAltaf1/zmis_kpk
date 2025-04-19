class YearInstallment < ApplicationRecord
  validates :financial_year, presence: true
  validates :installment, presence: true
  
  scope :active, -> { where(status: 1) }

  validates :financial_year, uniqueness: { scope: :installment, message: "and installment already exist" }

  after_create :deactivate_others

  has_many :head_wise_funds

  def self.current_percentages(year, installment)
    installment = where(financial_year: year, 
                       installment: installment, 
                       status: 1).first
    
    return {} unless installment
    
    {
      ga_percentage: installment.ga_percentage,
      ma_percentage: installment.ma_percentage,
      dm_percentage: installment.dm_percentage,
      hc_percentage: installment.hc_percentage,
      es_percentage: installment.esa_percentage,
      esp_percentage: installment.esp_percentage
    }
  end

  private

  def deactivate_others
    YearInstallment.where.not(id: self.id).update_all(status: 0)
  end
end
