' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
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

' Alternative VBA function using the built-in SUM function
Function CalculateSum(rng As Range) As Double
    ' This function uses Excel's built-in SUM function to calculate the sum
    CalculateSum = Application.WorksheetFunction.Sum(rng)
End Function

' Subroutine to demonstrate the usage of the functions
Sub ExampleUsage()
    ' Example of how to use the SumCells function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub