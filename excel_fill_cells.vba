' VBA代码：使用循环填充Excel单元格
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
End Sub