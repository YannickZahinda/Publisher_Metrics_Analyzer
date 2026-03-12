class Api::V1::CampaignsController < ApplicationController
  def index
    campaigns = Campaign.all
    render json: campaigns
  end

  def create 
    campaign = Campaign.new(campaign_params)

    if campaign.save 
      render json: campaign, status: :created
    else
      render json: { errors: campaign.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private 

  def campaign_params
    params.require(:campaign).permit(:name, :budget, :publisher_id)
  end
end



# to check: 
# module Api
#   module V1
#     class CampaignsController < ApplicationController

#       def create
#         campaign = Campaign.new(campaign_params)

#         if campaign.save
#           render json: campaign, status: :created
#         else
#           render json: { errors: campaign.errors.full_messages }, status: :unprocessable_entity
#         end
#       end

#       private

#       def campaign_params
#         params.require(:campaign).permit(:name, :budget, :publisher_id)
#       end

#     end
#   end
# end