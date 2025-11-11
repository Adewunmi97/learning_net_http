# Real-World Example: Creating a new post on an API
# Hypothetical Scenario: Submitting a new support ticket through an internal API.

require 'uri'
require'net/http'
require 'json'

uri = URI('https://jsonplaceholder.typicode.com/posts')
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true

request = Net::HTTP::Post.new(uri.request_uri, 'Content-Type' => 'application/json')

# The data we want to send in the request body
payload = {
  title: 'foo',
  body: 'bar',
  userId: 1
}.to_json # Convert Ruby hash to JSON string

request.body = payload

puts "\nPOST request with JSON body:"
puts "  Content-Type: #{request['Content-Type']}"
puts "  Request Body: #{request.body}"

response = http.request(request)

puts "Response Status Code: #{response.code}"
puts "Response Message: #{response.message}"

if response.is_a?(Net::HTTPSuccess) || response.is_a?(Net::HTTPCreated) # POST often returns 201 Created
  puts "Success! Response Body:\n#{response.body}"
else
  puts "Request failed. Error body: #{response.body}"
end