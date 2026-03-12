class Api::V1::AnalyticsController < ApplicationController
  def top_publishers
    publishers = Analytics::TopPublishersService.new(
      region: analytics_params[:region],
      start_date: analytics_params[:start_date],
      end_date: analytics_params[:end_date]
    ).call

    #this is safe because in region: params[:region] we are not inserting params into SQL directly,
    # instead we pass them to a service. controller should only receive request, pass parameters and return response

    render json: publishers, each_serializer: PublisherSerializer
  end

  private

  def analytics_params
    params.permit(:region, :start_date, :end_date)

    # without permit: params[:region] attackers could inject unexpected data, strong parameters ensure only allowed keys are used
  end
end


# to check: 
# module Api
#   module V1
#     class AnalyticsController < ApplicationController

#       def top_publishers

#         publishers = Publisher
#           .joins(campaigns: :impressions)
#           .select(
#             "publishers.id,
#              publishers.name,
#              SUM(impressions.clicks) as total_clicks,
#              SUM(impressions.impressions) as total_impressions"
#           )
#           .group("publishers.id")
#           .order("total_clicks DESC")
#           .limit(3)

#         render json: publishers

#       end

#     end
#   end
# end