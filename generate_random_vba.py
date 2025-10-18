import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def create_vba_macro_content():
    """Create the VBA macro content"""
    return '''' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any) - assuming date columns might be in A, B, C
    On Error Resume Next
    ws.Columns("A:C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Set column widths for better readability
    ws.Columns("A:D").ColumnWidth = 15
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Auto-run the macro when the workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want the formatting to apply automatically
    ' Call FormatExcelSheet
End Sub'''

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Get the VBA macro content
    macro_content = create_vba_macro_content()
    
    # Write the content to the randomly named .vba file
    with open(random_filename, 'w') as f:
        f.write(macro_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()