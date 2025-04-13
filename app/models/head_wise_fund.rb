class HeadWiseFund < ApplicationRecord
  validates :account_head, presence: true
  validates :financial_year, presence: true
  validates :installment, presence: true
  validates :amount_allocated, presence: true
  before_save :set_balance_equal_to_allocated

  validates :account_head, uniqueness: { 
    scope: [:financial_year, :installment],
    message: 'Record already exists for this period'
  }

  scope :active, -> { where(status: 1) }
  scope :by_year_and_installment, ->(year, installment) {
    where(financial_year: year, installment: installment)
  }
  private

  def set_balance_equal_to_allocated
    self.balance = amount_allocated
  end
end
