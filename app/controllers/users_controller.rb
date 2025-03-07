class UsersController < ApplicationController
    def index
      @users = ExternalApiService.new.fetch_users(params[:page], 5) # 5 users per page
    end
end
