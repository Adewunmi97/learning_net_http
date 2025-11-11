require 'net/http'
require 'uri'
require 'json' # For parsing the JSON response

def fetch_posts
  uri = URI('https://jsonplaceholder.typicode.com/posts')
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true # Use SSL for HTTPS connection
  http.read_timeout = 5 # Set a 5-second read timeout
  http.open_timeout = 5 # Set a 5-second open timeout

  request = Net::HTTP::Get.new(uri.request_uri)
  request['Accept'] = 'application/json' # Request JSON response

  puts "Attempting to fetch posts from #{uri}..."

  begin
    response = http.request(request)

    puts "HTTP Status: #{response.code} #{response.message}"
    puts "Content-Type: #{response['Content-Type']}"

    if response.is_a?(Net::HTTPSuccess)
      # Attempt to parse the JSON response
      posts = JSON.parse(response.body)
      puts "Successfully fetched #{posts.length} posts."
      puts "First post title: '#{posts.first['title']}'" if posts.any?
    else
      puts "Failed to fetch posts. Response body: #{response.body}"
    end
  rescue Net::ReadTimeout
    puts "Error: Read timeout when fetching posts."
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

fetch_posts