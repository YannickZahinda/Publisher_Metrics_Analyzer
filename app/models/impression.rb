class Impression < ApplicationRecord
  belongs_to :campaign

  validates :impressions, numericality: { greater_than_or_equal_to: 0 }
  validates :clicks, numericality: { greater_than_or_equal_to: 0 }
  validates :revenue, numericality: { greater_than_or_equal_to: 0 }
end
