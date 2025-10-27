Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set column widths
    Columns("A:A").ColumnWidth = 15
    Columns("B:B").ColumnWidth = 20
    Columns("C:C").ColumnWidth = 25
    
    ' Format header row (row 1)
    With Rows("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to the used range
    Dim ws As Worksheet
    Set ws = ActiveSheet
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if they exist (assuming column D might be dates)
    On Error Resume Next
    Columns("D:D").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Auto-fit row heights
    Rows.AutoFit
    
    ' Format any currency columns (assuming column E might be currency)
    On Error Resume Next
    Columns("E:E").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub