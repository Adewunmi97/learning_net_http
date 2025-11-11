require 'uri'
require 'net/http'
require 'json'

def check_server_status
  uri = URI("https://httpbin.org/headers")
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true

  request = Net::HTTP::Get.new(uri.request_uri)
  request['X-Custom-Header'] = 'My Ruby Client'
  request['User-Agent'] = 'My Ruby API Explorer/1.0'

  response = http.request(request)
  status = JSON.parse(response.body)
  puts "The server status is #{status}"
end

check_server_status