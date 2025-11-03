-- Create a table with methods
local my_table = {
    name = "Example Table",
    items = {}
}

-- Define methods for the table
local methods = {
    -- Add an item to the table
    add_item = function(self, item)
        table.insert(self.items, item)
        print("Added item: " .. tostring(item))
    end,
    
    -- Get the number of items
    count = function(self)
        return #self.items
    end,
    
    -- Print all items
    list_items = function(self)
        print("Items in " .. self.name .. ":")
        for i, item in ipairs(self.items) do
            print(i .. ": " .. tostring(item))
        end
    end,
    
    -- Clear all items
    clear = function(self)
        self.items = {}
        print("Cleared all items")
    end
}

-- Create a metatable
local metatable = {
    -- Define the __index metamethod to allow method access
    __index = function(table, key)
        -- First check if the key exists in the main table
        local value = rawget(table, key)
        if value ~= nil then
            return value
        end
        
        -- Then check if the key exists in the methods table
        local method = methods[key]
        if method then
            return function(...) 
                return method(table, ...) 
            end
        end
        
        -- Return nil if not found
        return nil
    end,
    
    -- Define __tostring metamethod for pretty printing
    __tostring = function(table)
        return string.format("Table '%s' with %d items", table.name, #table.items)
    end,
    
    -- Define __add metamethod to allow adding items with + operator
    __add = function(table, item)
        table:add_item(item)
        return table
    end,
    
    -- Define __len metamethod to allow getting length with # operator
    __len = function(table)
        return table:count()
    end
}

-- Set the metatable for our table
setmetatable(my_table, metatable)

-- Example usage:
print("Creating table with metatable...")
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

-- Return the table for potential use in other modules
return my_table