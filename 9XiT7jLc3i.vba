Sub FormatExcelSheet()
    ' Format the active sheet with common formatting options
    
    ' Format headers (assuming row 1 contains headers)
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    Dim rng As Range
    Set rng = ActiveSheet.UsedRange
    rng.NumberFormat = "General"
    
    ' Format date columns if detected
    Dim cell As Range
    For Each cell In rng
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    MsgBox "Formatting completed successfully!"
End Sub