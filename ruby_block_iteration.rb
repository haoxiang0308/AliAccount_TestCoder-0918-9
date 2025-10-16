#!/usr/bin/env ruby

# Array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a one-liner syntax:"
array.each { |element| puts element }

puts "\nUsing map to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing select to filter elements:"
strings = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings}"