arr = [1, 2, 3, 4, 5]
puts 'Using each block to iterate through array:'
arr.each { |element| puts element }

puts '
Using map block to iterate and transform:'
result = arr.map { |element| element * 2 }
puts result.join(', ')

puts '
Using select block to filter elements:'
even_numbers = arr.select { |element| element.even? }
puts even_numbers.join(', ')