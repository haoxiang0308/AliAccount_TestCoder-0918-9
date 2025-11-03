-- Test script to load and use the corrected randomly named table file
local my_table = dofile('/workspace/hrkqgykjgn.lua')

-- Test the functionality
print("Testing the loaded table with metatable:")
print(my_table)

-- Using the methods
my_table:add_item("Apple")
my_table:add_item("Banana")
my_table:add_item("Cherry")

print("\nCount: " .. my_table:count())
my_table:list_items()

-- Using metamethods
print("\nUsing metamethods:")
my_table = my_table + "Date"  -- Using __add metamethod
print("Length using # operator: " .. #my_table)

print("\nFinal table: " .. tostring(my_table))