class DistrictShare < ApplicationRecord
  
  scope :settled, -> { where(district_type: 'Settled', status: 1) }
  scope :merged, -> { where(district_type: 'Merged', status: 1) }
  
  def calculate_ga_share
    nob * 12000
  end
  
  def calculate_ma_share
    marriage_nob * 30000
  end
  
  def calculate_dm_share(total_dm_fund)
    floor_to_thousand((population_ratio * total_dm_fund) / 100)
  end
  
  def calculate_es_share(total_es_fund)
    floor_to_thousand((population_ratio * total_es_fund) / 100)
  end
  
  def calculate_hc_share(total_hc_fund)
    floor_to_thousand((population_ratio * total_hc_fund) / 100)
  end
  
  private
  
  def floor_to_thousand(number)
    (number.floor / 1000.0).floor * 1000
  end
end
