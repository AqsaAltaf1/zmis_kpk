class MadrassaList < ApplicationRecord
  before_save :format_names
  before_save :set_district_and_lzc_names

  private

  def format_names
    self.madrassa_name = madrassa_name.split.map(&:capitalize).join(' ') if madrassa_name.present?
  end
  
  def set_district_and_lzc_names
    if district_id.present?
      district = District.find_by(id: district_id)
      self.district_name = district.district_name if district
    end

    if lzc_id.present?
      lzc = LzcList.find_by(id: lzc_id)
      self.lzc_name = lzc.lzc_name if lzc
    end
  end
end
