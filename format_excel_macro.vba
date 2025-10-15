Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro applies formatting to the active Excel sheet.
    '

    ' Set the font name and size for the entire sheet
    Cells.Font.Name = "Calibri"
    Cells.Font.Size = 11

    ' Format the header row (Row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White font
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit all columns
    Columns.AutoFit

    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With

    ' Format any cells with the word "Total" in the first column to be bold and have a grey background.
    Dim cell As Range
    For Each cell In Columns(1).UsedRange
        If InStr(UCase(cell.Value), "TOTAL") > 0 Then
            With cell.Offset(0, 1).Resize(1, Columns.Count - 1) ' Entire row from column B onwards
                .Font.Bold = True
                .Interior.Color = RGB(217, 217, 217) ' Grey background
            End With
        End If
    Next cell

End Sub