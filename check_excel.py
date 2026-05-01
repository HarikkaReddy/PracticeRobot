import openpyxl

wb = openpyxl.load_workbook('demo.xlsx')
ws = wb['Sheet1']

print("Excel Data:")
print("=" * 50)
for row in ws.iter_rows(min_row=1, max_row=10, values_only=True):
    print(row)
