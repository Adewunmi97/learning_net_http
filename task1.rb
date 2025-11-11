require 'uri'
require 'net/http'
require 'json'

uri = URI("https://jsonplaceholder.typicode.com/posts?userId=1")
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true

request = Net::HTTP::Get.new(uri.request_uri)

response = http.request(request)
posts = JSON.parse(response.body)
puts "Here is a list of all posts belonging to user_id 1: #{posts}"