module Analytics
  class TopPublishersService
    # this allow optional filters, if we want to filter by region or date range, we can pass them as parameters, otherwise it will return top publishers for all regions and all time
    def initialize(region: nil, start_date: nil, end_date: nil, limit: 3)
      @region = region
      @start_date = start_date
      @end_date = end_date
      @limit = limit
    end

    def call 
      #called query composition
      query = Publisher
         .joins(campaigns: :impressions)
         .select(
            "publishers.id,
             publishers.name,
             publishers.region,
             SUM(impressions.clicks) AS total_clicks,
             SUM(impressions.impressions) AS total_impressions"
         )
         .group("publishers.id")

      query = filter_by_region(query)
      query = filter_by_date(query)

      query
        .order("total_clicks DESC")
        .limit(@limit)
         
    end

    private

    def filter_by_region(query)
      return query unless @region.present?

      #sql injection protection
      query.where(region: @region)
    end

    def filter_by_date(query)
      return query unless @start_date.present? && @end_date.present?

      #Safe date filtering, rails converts it into: WHERE impressions.date BETWEEN '2024-01-01' AND '2024-02-01'
      query.where(impressions: { date: @start_date..@end_date })
    end
  end
end


# sql injection : 
# def call(region)
#   Publisher.where("region = ?", region)
# end

# safe version: PARAMETER BINDING
# def call(region)
#   Publisher.where(region: region)
# end
