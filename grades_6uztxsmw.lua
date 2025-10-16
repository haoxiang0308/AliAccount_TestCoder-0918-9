-- Lua表存储学生成绩并计算平均分
local student_grades = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    Diana = 96,
    Edward = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
    print('学生: ' .. name .. ', 成绩: ' .. grade)
end

local average = total / count
print('
总分: ' .. total)
print('学生人数: ' .. count)
print('平均分: ' .. string.format('%.2f', average))

-- 将结果存储到表中
local result = {
    grades = student_grades,
    total = total,
    count = count,
    average = average
}

return result
