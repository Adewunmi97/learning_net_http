require 'uri'
require 'net/http'
require 'json'

def test_unreachable_host
  uri = URI('http://this-domain-does-not-exist.com')
  http = Net::HTTP.new(uri.host, uri.port)
  http.read_timeout = 3
  http.open_timeout = 2

  request = Net::HTTP::Get.new(uri.request_uri)
  puts "Attempting to connect to #{uri}..."

  begin
    response = http.request(request)
    puts "Response code: #{response.code}"
    puts "Response Message: #{response.message}"
    if response.is_a?(Net::HTTPSuccess)
      message_body = JSON.parse(response.body)
      puts "#{message_body}"
    else
      puts "Request failed: #{response.body}"
    end
  rescue Net::ReadTimeout
    puts "Error: Read timeout when connecting to #{uri}"
  rescue Net::OpenTimeout
    puts "Error: Open timeout when connecting to #{uri}"
  rescue SocketError => e
    puts "Error: Network connection issue #{e.message}"
  rescue JSON::ParserError => e
    puts "Error: Parser error #{e.message}"
    puts "Raw response body (first 200 chars): #{response.body[0..199]}" if response && response.body
  rescue StandardError
    puts "An unexpected error occur: #{e.class} - #{e.message}"
  end

end

test_unreachable_host