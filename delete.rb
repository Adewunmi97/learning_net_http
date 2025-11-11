require 'net/http'
require 'uri'
require 'json'

def delete_post(id)
  uri = URI("https://jsonplaceholder.typicode.com/posts/#{id}")
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true
  http.read_timeout = 5
  http.open_timeout = 5

  request = Net::HTTP::Delete.new(uri.request_uri)

  puts "\nAttempting to delete post ID #{id}..."

  begin
    response = http.request(request)

    puts "HTTP Status: #{response.code} #{response.message}"
    puts "Content-Type: #{response['Content-Type']}"

    # DELETE requests often return 200 OK or 204 No Content
    if response.is_a?(Net::HTTPSuccess) || response.is_a?(Net::HTTPNoContent)
      puts "Successfully deleted post ID: #{id}"
      puts "Response body (if any): #{response.body}" unless response.body.empty?
    else
      puts "Failed to delete post. Response body: #{response.body}"
    end
  rescue Net::ReadTimeout
    puts "Error: Read timeout when deleting post."
  rescue Net::OpenTimeout
    puts "Error: Open timeout when connecting to server."
  rescue SocketError => e
    puts "Error: Network connection issue - #{e.message}"
  rescue StandardError => e
    puts "An unexpected error occurred: #{e.class} - #{e.message}"
  end
end

delete_post(1) # Delete post with ID 1 (it's a fake API, so it won't actually disappear permanently)