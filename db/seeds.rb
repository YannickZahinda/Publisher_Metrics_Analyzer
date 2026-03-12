# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Publisher.destroy_all
Campaign.destroy_all
Impression.destroy_all

publisher1 = Publisher.create!(name: "Publisher A", region: "EU")
publisher2 = Publisher.create!(name: "Publisher B", region: "US")

campaign1 = Campaign.create!(name: "Summer Sale", budget: 10000, publisher: publisher1)
campaign2 = Campaign.create!(name: "Black Friday", budget: 50000, publisher: publisher1)
campaign3 = Campaign.create!(name: "Spring Promo", budget: 20000, publisher: publisher2)
 
Impression.create!(campaign: campaign1, impressions: 100000, clicks: 1500, revenue: 750, date: Date.today)
Impression.create!(campaign: campaign1, impressions: 120000, clicks: 1800, revenue: 900, date: Date.today)
Impression.create!(campaign: campaign2, impressions: 500000, clicks: 10000, revenue: 5000, date: Date.today)