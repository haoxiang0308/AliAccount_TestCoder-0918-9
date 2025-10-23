Function SumCells(rng As Range) As Double
    ' Function to calculate the sum of cells in a given range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function that accepts a range as a parameter and returns the sum
Function CalculateSum(inputRange As Range) As Double
    CalculateSum = Application.WorksheetFunction.Sum(inputRange)
End Function

' Subroutine to demonstrate usage
Sub ExampleUsage()
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of cells A1:A10 is: " & result
End Sub