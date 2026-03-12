class Publisher < ApplicationRecord
  before_save :sanitize_name
  has_many :campaigns, dependent: :destroy

  validates :name, presence: true
  validates :region, presence: true

  private

  def sanitize_name
    self.name = ActionController::Base.helpers.sanitize(name)
    # now malicious html is removed before saving
    # this will remove any HTML tags from the name, preventing XSS attacks if the name is displayed in the frontend
  end
end
