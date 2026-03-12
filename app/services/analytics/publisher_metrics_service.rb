module Analytics
  class PublisherMetricsService
    def self.call
      Publisher
         .left_joins(campaigns: :impressions)
         .select(
          "publishers.id,
           publishers.name,
           publishers.region,
           COALESCE(SUM(impressions.clicks), 0) AS total_clicks,
           COALESCE(SUM(impressions.impressions), 0) AS total_impressions"
         )
         .group("publishers.id")
    end
  end
end