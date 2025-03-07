class FetchUsersJob < ApplicationJob
  queue_as :default

  def perform
    users = ExternalApiService.new.fetch_users(1, 100) # Fetch all users
    Rails.logger.info "Fetched #{users.count} users from API"
  end
end
