import random
import string
import os
from datetime import datetime

def generate_random_vba():
    # Define the VBA macro content
    vba_content = '''' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format the active worksheet
    With ActiveSheet
        ' Format header row (row 1)
        With .Rows(1)
            .Font.Bold = True
            .Interior.Color = RGB(79, 129, 189) ' Blue background
            .Font.Color = RGB(255, 255, 255) ' White font
            .HorizontalAlignment = xlCenter
        End With
        
        ' Auto-fit all columns
        .Columns.AutoFit
        
        ' Add borders to used range
        With .UsedRange.Borders
            .LineStyle = xlContinuous
            .Weight = xlThin
            .ColorIndex = 1 ' Black
        End With
        
        ' Format any numeric columns
        Dim rng As Range
        Dim cell As Range
        Set rng = .UsedRange
        
        For Each cell In rng
            If IsNumeric(cell.Value) And cell.Value <> "" Then
                ' Format numbers with 2 decimal places
                cell.NumberFormat = "#,##0.00"
            End If
        Next cell
        
        ' Adjust row height
        .Rows.RowHeight = 15
    End With
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Auto-run macro when workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want the formatting to run automatically when the workbook opens
    ' Call FormatExcelSheet
End Sub'''

    # Generate a random filename with .vba extension
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"excel_formatter_{random_string}_{timestamp}.vba"
    
    # Write the content to the randomly named file
    with open(filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba()