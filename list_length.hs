-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0                    -- Base case: empty list has length 0
listLength (x:xs) = 1 + listLength xs  -- Recursive case: 1 + length of remaining list

-- Example usage
main :: IO ()
main = do
    print $ listLength [1, 2, 3, 4, 5]    -- Should output 5
    print $ listLength []                  -- Should output 0
    print $ listLength ['a', 'b', 'c']     -- Should output 3