require 'net/http'
require 'uri'
require 'json'

def create_post(title, body, user_id)
  uri = URI('https://jsonplaceholder.typicode.com/posts')
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true
  http.read_timeout = 5
  http.open_timeout = 5

  request = Net::HTTP::Post.new(uri.request_uri, 'Content-Type' => 'application/json')

  # Prepare the data as a Ruby hash and convert to JSON string
  payload = {
    title: title,
    body: body,
    userId: user_id
  }.to_json

  request.body = payload

  puts "\nAttempting to create a new post..."
  puts "Request Payload: #{payload}"

  begin
    response = http.request(request)

    puts "HTTP Status: #{response.code} #{response.message}"
    puts "Content-Type: #{response['Content-Type']}"

    if response.is_a?(Net::HTTPSuccess) || response.is_a?(Net::HTTPCreated) # POST often returns 201 Created
      new_post = JSON.parse(response.body)
      puts "Successfully created post with ID: #{new_post['id']}"
      puts "Title: '#{new_post['title']}'"
    else
      puts "Failed to create post. Response body: #{response.body}"
    end
  rescue Net::ReadTimeout
    puts "Error: Read timeout when creating post."
  rescue Net::OpenTimeout
    puts "Error: Open timeout when connecting to server."
  rescue SocketError => e
    puts "Error: Network connection issue - #{e.message}"
  rescue JSON::ParserError => e
    puts "Error: Could not parse JSON response - #{e.message}"
    puts "Raw response body (first 200 chars): #{response.body[0..199]}" if response && response.body
  rescue StandardError => e
    puts "An unexpected error occurred: #{e.class} - #{e.message}"
  end
end

create_post('My New Awesome Post', 'This is the body of my very first post!', 123)