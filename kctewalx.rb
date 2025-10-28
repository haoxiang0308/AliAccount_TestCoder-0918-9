#!/usr/bin/env ruby

# 创建一个数组
array = [1, 2, 3, 4, 5, "hello", "world", 10, 20, "ruby"]

# 使用块遍历数组并打印每个元素
puts "遍历数组并打印每个元素："
array.each do |element|
  puts element
end

puts "\n使用另一种语法遍历数组："
# 也可以使用大括号语法
array.each { |item| puts "元素: #{item}" }

puts "\n使用索引和值遍历："
array.each_with_index do |value, index|
  puts "索引 #{index}: #{value}"
end