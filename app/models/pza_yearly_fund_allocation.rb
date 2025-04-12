class PzaYearlyFundAllocation < ApplicationRecord
  validate :yearly_fund_less_than_available

  def yearly_fund_less_than_available
    if yearly_fund && yearly_fund > PzfFund.where(status: 1).sum(:payment_received)
      errors.add(:yearly_fund, "must be less than or equal to the available fund")
    end
  end
end
