-- 学生成绩表及平均分
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "孙七", score = 95},
}

local average_score = 87.60
print("学生平均分: " .. average_score)

-- 输出所有学生成绩
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

return {students = student_grades, average = average_score}
