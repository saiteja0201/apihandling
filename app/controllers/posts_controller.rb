class PostsController < ApplicationController


  def index
    response = ApiService.fetch_users
    if response.success?
      @users = response.parsed_response
    else
      flash[:error] = 'Failed to fetch users from the API'
      @users = []
    end
  end

  def show
    response = ApiService.fetch_user(params[:id])
    if response.success?
      @user = response.parsed_response
    else
      flash[:error] = 'Failed to fetch user details'
      redirect_to users_path
    end
  end
end








