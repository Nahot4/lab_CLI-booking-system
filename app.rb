require_relative "user"
require_relative "resource"
require_relative "booking"

# Create users
user1 = User.new(id: 1, name: "Mahi", role: "student")
user2 = User.new(id: 2, name: "Abel", role: "assistant")

# Create resources
res1 = Resource.new(id: 1, name: "Microscope", category: "lab")
res2 = Resource.new(id: 2, name: "Laptop", category: "tech")

# Create a valid booking
booking1 = Booking.new(user: user1, resource: res1)
puts "Booking1 created: #{booking1.status}"

# Try conflicting booking
begin
  booking2 = Booking.new(user: user2, resource: res1)
rescue => e
  puts "Error: #{e.message}"
end

# Cancel booking
booking1.cancel
puts "Booking1 cancelled"

# Try again after cancellation
booking3 = Booking.new(user: user2, resource: res1)
puts "Booking3 created after cancellation: #{booking3.status}"