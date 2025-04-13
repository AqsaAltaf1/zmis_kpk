class YearInstallment < ApplicationRecord
  validates :financial_year, presence: true
  validates :installment, presence: true
  
  scope :active, -> { where(status: 1) }

  validates :financial_year, uniqueness: { scope: :installment, message: "and installment already exist" }

  after_create :deactivate_others

  private

  def deactivate_others
    YearInstallment.where.not(id: self.id).update_all(status: 0)
  end
end
