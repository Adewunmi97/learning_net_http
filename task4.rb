require 'net/http'
require 'json'
require 'uri'

# Function to fetch all users
def fetch_users
  uri = URI('https://jsonplaceholder.typicode.com/users')
  response = Net::HTTP.Get(uri)
  JSON.parse(response)
end

# Function to create a post for a given user_id
def create_post(user_id, title, body)
  uri = URI('https://jsonplaceholder.typicode.com/posts')

  post_data = {
    userId: user_id,
    title: title,
    body: body
  }

  # Create a POST request
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = true
  request = Net::HTTP::Post.new(uri.path, { 'Content-Type' => 'application/json' })
  request.body = post_data.to_json

  response = http.request(request)
  JSON.parse(response.body)
end

# --- Main sequence ---
puts "Fetching users..."
users = fetch_users

first_user = users.first
puts "Selected user: #{first_user['name']} (ID: #{first_user['id']})"

# Create a new post for that user
puts "Creating a new post..."
new_post = create_post(first_user['id'], "My First Post", "This is a test post created via Ruby script.")

# Print details of the newly created post
puts "\nNew Post Created:"
puts JSON.pretty_generate(new_post)
