-- Function to generate a random string
function randomString(length)
    local result = ""
    math.randomseed(os.time())
    for i = 1, length do
        result = result .. string.char(math.random(97, 122)) -- ASCII codes for a-z
    end
    return result
end

-- Create the Lua function content
local functionContent = [[-- Function to add two numbers
function add(a, b)
    return a + b
end

-- Example usage
print("5 + 3 =", add(5, 3))
]]

-- Generate a random filename
local randomName = randomString(10) .. ".lua"

-- Write the content to the randomly named file
local file = io.open(randomName, "w")
if file then
    file:write(functionContent)
    file:close()
    print("Lua script saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end