require 'rails_helper'

RSpec.describe Analytics::TopPublishersService do 
  describe '#call' do 
    it 'returns the publishers ordered by clicks' do
      publisher = Publisher.create!(name: "Test", region: "EU")
      campaign = Campaign.create!(publisher: publisher, name: "Campaign 1", budget: 1000)

      Impression.create!(
        campaign: campaign,
        impressions: 1000,
        clicks: 50,
        revenue: 10,
        date: Date.today
      )

      result = described_class.new.call

      expect(result.first.name).to eq("Test")
    end
  end
end