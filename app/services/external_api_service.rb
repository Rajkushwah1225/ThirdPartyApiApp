require "httparty"

class ExternalApiService
    include HTTParty
    base_uri "https://jsonplaceholder.typicode.com"

    def fetch_users(page, per_page)
      response = self.class.get("/users")
      users = JSON.parse(response.body) if response.success?
      # searching
      #   users.select! { |u| u["name"].downcase.include?(query.downcase) || u["email"].downcase.include?(query.downcase) } if query.present?

      # Paginate manually (since the API doesn't support pagination)
      Kaminari.paginate_array(users).page(page).per(per_page)
    end
end
