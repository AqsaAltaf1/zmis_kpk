class User < ApplicationRecord
  has_secure_password
  before_save :format_names
  before_update :set_updated_by
  before_save :set_district_name

  private

  def set_district_name
    self.district_name = District.find(self.district_id).district_name  if self.district_id.present?
  end

  def format_names
    self.entity_name = entity_name.split.map(&:capitalize).join(' ') if entity_name.present?
    self.username = username.strip.downcase if username.present? # You can modify this behavior if neededss
  end

  def set_updated_by
    self.updated_on = Time.current.strftime("%Y-%m-%d")
  end
end
