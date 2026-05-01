import os
import shutil
import sys

# Source and destination directories
 #source_dir = os.path.join("results", "allure")
# Get OUTPUT_DIR from argument


source_dir = sys.argv[1]
print("Source:", source_dir)
destination_dir = os.path.join( "allure-report", "data", "attachments")

# Create destination directory if it does not exist
os.makedirs(destination_dir, exist_ok=True)

copied = 0

# Loop through files in source directory
for file_name in os.listdir(source_dir):
    if file_name.lower().endswith(".png"):
        src = os.path.join(source_dir, file_name)
        dst = os.path.join(destination_dir, file_name)

        if os.path.isfile(src):
            shutil.copy2(src, dst)
            copied += 1

print(f"Copied {copied} PNG files to Allure attachments folder")
