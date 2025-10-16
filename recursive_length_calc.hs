-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0                    -- Base case: empty list has length 0
listLength (x:xs) = 1 + listLength xs  -- Recursive case: 1 + length of the rest of the list

-- Example usage:
-- listLength [1, 2, 3, 4, 5] returns 5
-- listLength [] returns 0
-- listLength ['a', 'b', 'c'] returns 3