class HospitalUser < ApplicationRecord
  has_secure_password

  before_save :format_name

  private

  def format_name
    self.name = name.split.map(&:capitalize).join(' ') if name.present?
    self.hospital_name = hospital_name.split.map(&:capitalize).join(' ') if hospital_name.present?
  end
end
