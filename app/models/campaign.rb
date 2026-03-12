class Campaign < ApplicationRecord
  belongs_to :publisher
  has_many :impressions, dependent: :destroy

  validates :name, presence: true
  validates :budget, numericality: { greater_than_or_equal__to: 0 }
end
