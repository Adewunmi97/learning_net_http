require 'uri'
require 'net/http'
# Real-World Example: Making a GET request to a public API
public_api_uri = URI('https://jsonplaceholder.typicode.com/posts/1') # A fake online REST API
http = Net::HTTP.new(public_api_uri.host, public_api_uri.port)
http.use_ssl = true # Enable SSL for HTTPS

request = Net::HTTP::Get.new(public_api_uri.request_uri) # Use request_uri for path + query

puts "\nMaking GET request to #{public_api_uri}..."
response = http.request(request)

puts "Response Status Code: #{response.code}" # e.g., '200'
puts "Response Message: #{response.message}"  # e.g., 'OK'
puts "Content-Type Header: #{response['Content-Type']}" # Access specific header

if response.is_a?(Net::HTTPSuccess) # Check if status code is 2xx
  puts "Response Body (first 100 chars):\n#{response.body[0..99]}..."
  require 'json' # This standard library module is used for parsing JSON
  begin
    parsed_body = JSON.parse(response.body)
    puts "Parsed JSON Title: #{parsed_body['title']}"
  rescue JSON::ParserError => e
    puts "Could not parse JSON: #{e.message}"
  end
else
  puts "Request failed. Error body: #{response.body}"
end