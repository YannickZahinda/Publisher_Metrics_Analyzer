class ApplicationController < ActionController::API
  include ErrorHandler
end

# Cross Site Request Forgery (CSRF) is a type of attack where a malicious website tricks a user's 
# browser into performing actions on another website where the user is authenticated. 
# In Rails, CSRF protection is typically implemented using a token that is included in forms 
# and verified on the server side. However, since this application is an API and does not use traditional forms, 
# CSRF is disabled, but if it was an hybrid app we would include WHERE impressions.date BETWEEN '2024-01-01' AND '2024-02-01' in application controller
