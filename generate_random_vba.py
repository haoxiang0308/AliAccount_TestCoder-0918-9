import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """生成随机的VBA文件名"""
    # 获取当前时间戳作为基础
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    
    # 生成随机字符串
    random_str = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    
    # 组合文件名
    filename = f"vba_code_{timestamp}_{random_str}.vba"
    return filename

def create_vba_content():
    """创建VBA代码内容"""
    vba_code = '''' VBA代码：使用循环填充Excel单元格
Sub FillCellsUsingLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 清除工作表内容（可选）
    ' Cells.Clear
    
    ' 使用嵌套循环填充A1到E10的单元格
    For i = 1 To 10  ' 行
        For j = 1 To 5  ' 列 (A到E)
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    MsgBox "单元格填充完成！"
End Sub

' 另一个示例：填充数字序列
Sub FillNumbersUsingLoop()
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
    
    MsgBox "数字填充完成！"
End Sub

' 示例：填充随机数据
Sub FillRandomData()
    Dim i As Integer
    Dim j As Integer
    Dim randomValue As Integer
    
    Randomize  ' 初始化随机数生成器
    
    For i = 1 To 10
        For j = 1 To 5
            randomValue = Int((100 - 1 + 1) * Rnd + 1)  ' 生成1到100之间的随机数
            Cells(i, j).Value = randomValue
        Next j
    Next i
    
    MsgBox "随机数据填充完成！"
End Sub'''
    return vba_code

def main():
    # 生成随机VBA文件名
    random_filename = generate_random_vba_filename()
    
    # 创建VBA内容
    vba_content = create_vba_content()
    
    # 保存到文件
    file_path = os.path.join("/workspace", random_filename)
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(vba_content)
    
    print(f"VBA代码已保存到随机命名的文件: {file_path}")
    return file_path

if __name__ == "__main__":
    main()