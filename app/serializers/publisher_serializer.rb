class PublisherSerializer < ActiveModel::Serializer
  # this defines what the api returns, even if the model has 20 field, only return the below
  attributes :id, :name, :region, :total_clicks, :total_impressions, :ctr

  # since ctr is not a field in the model, we need to define it as a method in the serializer
  def ctr
    return 0 if object.total_impressions == 0

    ((object.total_clicks.to_f / object.total_impressions.to_f).round(2))
  end

  #the below would cause N+1 query problem, since for each publisher, we would be making a separate query to calculate total clicks and impressions, which is inefficient.

  # def total_clicks
  #   object.campaigns.joins(:impressions).sum(:clicks)
  # end

  # def total_impressions
  #   object.campaigns.joins(:impressions).sum(:impressions)
  # end
end
