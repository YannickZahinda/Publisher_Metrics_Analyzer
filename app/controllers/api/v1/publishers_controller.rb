class Api::V1::PublishersController < ApplicationController
  def index 
    publishers = Analytics::PublisherMetricsService.call

    render json: publishers, each_serializer: PublisherSerializer
    # render json: publishers works but may expose more info than we want, 
    #json structure is not controlled, harder to maintain 
    # better to use a serializer to control what is returned and how it's formatted, also allows us to add custom methods like ctr without changing the model

  end

  def show 
    publisher = Publisher.find(params[:id])

    render json: publisher
  end
end

# We rely on parameter binding to prevent sql injection, so we don't need to worry about that in the show action.


# TO CHECK: 
# module Api
#   module V1
#     class PublishersController < ApplicationController

#       def index
#         publishers = Publisher.all

#         render json: publishers
#       end


#       def show
#         publisher = Publisher.find(params[:id])

#         render json: publisher
#       end

#     end
#   end
# end
