' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format the data range with borders
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Add filter to headers
    ws.Range(ws.Cells(1, 1), ws.Cells(1, lastCol)).AutoFilter
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub