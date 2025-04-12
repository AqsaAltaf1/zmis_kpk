class Foundation < ApplicationRecord
  has_secure_password
  before_save :format_name_and_username

  private

  # Format foundation_name to capitalize each word
  def format_name_and_username
    self.foundation_name = foundation_name.split.map(&:capitalize).join(' ') if foundation_name.present?
    self.username = username.downcase.strip if username.present?
  end
end
