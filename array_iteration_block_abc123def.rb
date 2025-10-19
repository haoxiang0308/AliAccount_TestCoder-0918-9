#!/usr/bin/env ruby

# Define an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different approach:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map/select to demonstrate more block usage:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from the array: #{squared_numbers}"

# Using a custom block method
def process_array_elements(arr)
  arr.each do |element|
    yield(element) if block_given?
  end
end

puts "\nUsing a custom method with a block:"
process_array_elements(array) do |item|
  puts "Processing: #{item}"
end