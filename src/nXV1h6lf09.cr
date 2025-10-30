# A simple Crystal program with random name demonstrating usage of external libraries (shards)
require "json"

# Define a simple class
class RandomApp
  def initialize(@name : String = "RandomApp")
  end

  def greet
    "Hello from #{@name}!"
  end

  def self.show_info
    puts "This is a Crystal program using shards"
    puts "Current time: #{Time.local}"
    puts "Random number: #{Random.rand(1..100)}"
  end
end

# Main execution
if __FILE__ == $0
  app = RandomApp.new("My Crystal App")
  puts app.greet
  RandomApp.show_info
  
  # Example JSON usage (from the JSON shard)
  data = {"message" => "Hello, Crystal with shards!", "status" => "success"}
  json_output = data.to_json
  puts "JSON output: #{json_output}"
  
  # Example of using a more complex data structure
  sample_data = {
    "app_name" => "Random Crystal App",
    "version" => "0.1.0",
    "features" => ["JSON parsing", "Random generation", "Shard usage"]
  }
  
  puts "\nSample data as JSON:"
  puts sample_data.to_json
end