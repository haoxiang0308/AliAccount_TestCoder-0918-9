Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by adding headers, bolding them, auto-fitting columns, and adding borders.
    '

    ' Define the range for the header row (Row 1)
    Dim headerRange As Range
    Set headerRange = Rows(1)

    ' Add some sample headers (optional, for demonstration)
    Cells(1, 1).Value = "Name"
    Cells(1, 2).Value = "Age"
    Cells(1, 3).Value = "City"

    ' Format the header row
    With headerRange
        .Font.Bold = True          ' Make header text bold
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter ' Center-align text
    End With

    ' Auto-fit all columns to fit content
    Columns.AutoFit

    ' Add borders to the used range of the sheet
    Dim dataRange As Range
    Set dataRange = ActiveSheet.UsedRange
    dataRange.Borders.LineStyle = xlContinuous

    MsgBox "Excel sheet formatted successfully!"
End Sub