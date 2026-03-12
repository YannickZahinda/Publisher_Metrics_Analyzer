class Api::V1::ImpressionsController < ApplicationController

  def index
    @impressions = Impression.all

    render json: @impressions
  end

  def create  
    impression = Impression.new(impression_params)

    if impression.save
      render json: impression, status: :created
    else
      render json: { errors: impression.errors.full_messages }, status: :unprocessable_entity
    end 
  end

  private

  def impression_params
    params.require(:impression).permit(:campaign_id, :impressions, :clicks, :revenue, :date)
  end
end





# to check: 
#  module Api
#   module V1
#     class ImpressionsController < ApplicationController

#       def create
#         impression = Impression.new(impression_params)

#         if impression.save
#           render json: impression, status: :created
#         else
#           render json: { errors: impression.errors.full_messages }, status: :unprocessable_entity
#         end
#       end

#       private

#       def impression_params
#         params.require(:impression).permit(:campaign_id, :impressions, :clicks, :revenue, :date)
#       end

#     end
#   end
# end