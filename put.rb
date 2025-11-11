require 'net/http'
require 'uri'
require 'json'

def update_post(id, new_title)
  uri = URI("https://jsonplaceholder.typicode.com/posts/#{id}") # Target specific post
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true
  http.read_timeout = 5
  http.open_timeout = 5

  # For full replacement, use PUT. For partial update, use PATCH.
  # JSONPlaceholder treats PUT as a full replacement.
  request = Net::HTTP::Put.new(uri.request_uri, 'Content-Type' => 'application/json')

  payload = {
    id: id, # Often, PUT expects the ID to be in the body as well
    title: new_title,
    body: 'Updated body content',
    userId: 1 # You might need to include all fields as PUT is a full replacement
  }.to_json

  request.body = payload

  puts "\nAttempting to update post ID #{id}..."
  puts "Request Payload: #{payload}"

  begin
    response = http.request(request)

    puts "HTTP Status: #{response.code} #{response.message}"
    puts "Content-Type: #{response['Content-Type']}"

    if response.is_a?(Net::HTTPSuccess)
      updated_post = JSON.parse(response.body)
      puts "Successfully updated post ID: #{updated_post['id']}"
      puts "New Title: '#{updated_post['title']}'"
    else
      puts "Failed to update post. Response body: #{response.body}"
    end
  rescue Net::ReadTimeout
    puts "Error: Read timeout when updating post."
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

update_post(1, 'An Even Newer Title for Post 1') # Update post with ID 1