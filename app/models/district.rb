class District < ApplicationRecord
  has_secure_password
  validates :district_name, presence: true, uniqueness: { case_sensitive: false, message: "already exists. Please choose a different name." }
  before_save :format_name
  after_commit :recalculate_all_populations, on: [:create, :update]
  has_many :district_payments
  
  scope :active, -> { where(status: 1) }
  
  private

  def format_name
    self.district_name = district_name.split.map(&:capitalize).join(' ') if district_name.present?
    self.username = username.split.map(&:capitalize).join(' ') if username.present?
  end

  def recalculate_all_populations
    total_population = District.sum(:population)
    return if total_population.zero? # Prevent division by zero

    District.find_each do |district|
      district.update_column(:population_percentage, (district.population.to_f / total_population) * 100)
      district.update_column(:total_population, total_population)
    end
  end
end
