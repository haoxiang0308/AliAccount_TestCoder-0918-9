#!/usr/bin/env ruby

require 'json'
require 'securerandom'

# Create a hash with contact information
contact_info = {
  "name" => "Juan Pérez",
  "email" => "juan.perez@example.com",
  "phone" => "+1-555-123-4567",
  "address" => {
    "street" => "123 Main Street",
    "city" => "Madrid",
    "country" => "Spain",
    "zip_code" => "28001"
  },
  "company" => "Tech Solutions S.A.",
  "position" => "Software Developer"
}

# Generate a random filename
random_filename = "contact_#{SecureRandom.hex(8)}.json"

# Write the hash to the file in JSON format
File.open(random_filename, 'w') do |file|
  file.write(JSON.pretty_generate(contact_info))
end

puts "Contact information saved to: #{random_filename}"
puts "Content:"
puts JSON.pretty_generate(contact_info)