import openpyxl
from openpyxl.utils import get_column_letter

class ExcelReader:
    """Library to read test data from Excel files"""
    
    def read_excel_data(self, file_path, sheet_name):
        """Read all data from Excel file and return as list of dictionaries"""
        try:
            workbook = openpyxl.load_workbook(file_path)
            worksheet = workbook[sheet_name]
            
            # Get headers from first row
            headers = []
            for cell in worksheet[1]:
                if cell.value:
                    headers.append(cell.value)
            
            # Get data from remaining rows
            data = []
            for row in worksheet.iter_rows(min_row=2, values_only=True):
                row_data = {}
                for i, header in enumerate(headers):
                    if i < len(row):
                        row_data[header] = row[i]
                data.append(row_data)
            
            workbook.close()
            return data
        except Exception as e:
            raise Exception(f"Error reading Excel file: {str(e)}")
    
    def get_excel_headers(self, file_path, sheet_name):
        """Get headers from Excel file"""
        try:
            workbook = openpyxl.load_workbook(file_path)
            worksheet = workbook[sheet_name]
            
            headers = []
            for cell in worksheet[1]:
                if cell.value:
                    headers.append(cell.value)
            
            workbook.close()
            return headers
        except Exception as e:
            raise Exception(f"Error reading Excel headers: {str(e)}")
