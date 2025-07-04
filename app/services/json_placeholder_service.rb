# app/services/api_service.rb
require 'httparty'

class ApiService
  include HTTParty
  base_uri 'https://jsonplaceholder.typicode.com/users'

  def self.fetch_users
    get('/users')
  end

  def self.fetch_user(id)
    get("/users/#{id}")
  end
end