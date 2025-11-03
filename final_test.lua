-- Final test script to load and use the randomly named table file
local success, my_table = pcall(dofile, '/workspace/rbyprslkkjoy.lua')

if not success then
    print("Error loading the file: " .. my_table)
    return
end

-- Test the functionality
print("Testing the loaded table with metatable:")
print("Table type: " .. type(my_table))
print("Table name: " .. my_table.name)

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

-- Test the __tostring metamethod
print("\nFinal table: " .. tostring(my_table))