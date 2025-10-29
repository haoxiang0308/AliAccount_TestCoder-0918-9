' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set reference to the active worksheet
    Set ws = ActiveSheet
    
    ' Get the last row and column with data
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Apply borders to the data range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for alternate rows
    Next i
    
    ' Add a title to the sheet
    ws.Cells(1, 1).Select
    ws.Cells(1, 1).Formula = "Formatted Data Sheet"
    ws.Cells(1, 1).Font.Size = 14
    ws.Cells(1, 1).Font.Bold = True
    
    ' Format the title row
    ws.Range(ws.Cells(1, 1), ws.Cells(1, lastCol)).Merge
    ws.Range(ws.Cells(1, 1), ws.Cells(1, lastCol)).HorizontalAlignment = xlCenter
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub