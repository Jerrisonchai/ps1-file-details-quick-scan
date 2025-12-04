# 📁 File Scanner Automation Tool  
A simple, lightweight automation tool that scans a user-selected folder (including subfolders) and extracts file metadata into a clean TXT report.  
Designed for business analysts, inventory teams, and workflow automation scenarios where fast visibility into file statuses is needed.

---

## ✨ Features

- 🔍 **Scan any folder** via user input  
- 📂 **Recursive scan** of all sub-directories  
- 📄 Captures useful file metadata:
  - File name  
  - Full path  
  - Last modified timestamp  
  - File size (KB)  
  - File owner (Modified By)  
- 📤 Outputs a clean, readable **TXT report**  
- 🚀 Runs using a **one-click BAT launcher**  
- 📦 No installation or dependencies required (native PowerShell)

---

## 📦 Project Structure
```
/FileScanner
│
├── check_file_details.ps1 # Main PowerShell scanning script
├── run_scan.bat # One-click launcher
└── README.md # Documentation
```

---

## 🛠 Requirements

- Windows 10/11  
- PowerShell 5.1+ (already included in Windows)  
- File system access permissions  

No external packages, modules, or admin rights needed.

---

## ▶️ How to Use

### **1. Download the two files**
Place them together in the same folder:
```
check_file_details.ps1
run_scan.bat
```

### **2. Run the BAT file**
Double-click: run_scan.bat

### **3. Enter the folder path you want to scan**
Example: C:\Users\John\Desktop\Reports

### **4. Wait for scan to complete**
When finished, the program displays: "Scan Completed."

### **5. Open the output file**
A TXT file will be created in the same directory as the PS1 script: "Scanned_File_Details.txt"

---

## 📄 Example Output (TXT)
```
==========================
File Name : Sales_2025_Report.xlsx
Full Path : C:\Data\Reports\2025\Sales_2025_Report.xlsx
Last Modified : 2025-02-12 09:41:22
Size (KB) : 1384.55
Modified By : DESKTOP-01\john
==========================
File Name : Stock_Weekly.csv
Full Path : C:\Data\Inventory\Stock_Weekly.csv
Last Modified : 2025-02-12 07:15:09
Size (KB) : 82.10
Modified By : DESKTOP-01\finance_team
```

---

## 💡 Use Cases

- Monitoring daily/weekly report submissions  
- Identifying missing or late files  
- Supporting audit and compliance checks  
- Directory structure documentation  
- Troubleshooting ownership or modification issues  

---

## 🧩 Script Overview

### `check_file_details.ps1`
- Prompts for folder path  
- Scans all files recursively  
- Extracts metadata  
- Writes results to a TXT file next to the script  

### `run_scan.bat`
- Automatically detects PS1 location  
- Runs with ExecutionPolicy Bypass  
- Easy one-click launcher for non-technical users  

---

## 🛡 Security Notes

- Script performs read-only operations  
- No data is uploaded or shared externally  
- Output remains stored locally  

---

## 📌 Customization

Enhancements you can add:

- Output to CSV or HTML  
- Filter by extension (e.g., `.xlsx`, `.csv`)  
- Include creation date or file hash  
- Exclude specific folders  
- Auto-schedule via Task Scheduler  
- Compare differences between scans  

---

## 📜 Usage
Idea and code was written using my "discussion" with ChatGPT
Feel free to use, modify, and distribute.

---

## ❤️ Credits

Created to streamline workflow automation and increase visibility for file-based processes.  
If you use this project, a ⭐ on GitHub is appreciated!






