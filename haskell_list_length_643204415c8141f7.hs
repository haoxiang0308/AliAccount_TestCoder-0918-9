-- 递归函数计算列表长度
listLength :: [a] -> Int
listLength [] = 0                    -- 基本情况：空列表长度为0
listLength (x:xs) = 1 + listLength xs -- 递归情况：当前元素+剩余列表的长度

-- 示例用法
main :: IO ()
main = do
    print $ listLength [1, 2, 3, 4, 5]    -- 输出: 5
    print $ listLength []                  -- 输出: 0
    print $ listLength ['a', 'b', 'c']     -- 输出: 3
    print $ listLength ["hello", "world"]  -- 输出: 2