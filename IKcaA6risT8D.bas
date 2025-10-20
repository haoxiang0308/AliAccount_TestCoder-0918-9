' VBA Function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function calculates the sum of all numeric values in a given range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range
    For Each cell In rng
        ' Check if the cell value is numeric before adding
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    ' Return the calculated sum
    SumCells = total
End Function

' Alternative function that takes a range as a string reference
Function SumRangeString(rangeAddress As String) As Double
    Dim rng As Range
    Set rng = Range(rangeAddress)
    SumRangeString = SumCells(rng)
End Function

' Example usage function
Sub ExampleUsage()
    ' Example of how to use the SumCells function
    ' You can use it in a cell like: =SumCells(A1:A10)
    ' Or call it from another macro
    Dim result As Double
    result = SumCells(Range("A1:A5"))
    MsgBox "Sum of A1:A5 is: " & result
End Sub
