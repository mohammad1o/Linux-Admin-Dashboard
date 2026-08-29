#!/bin/bash

system_info()
{
echo "===== System Information ====="
hostname
uname -a
uptime
df -h
}

system_userGroups()
{
echo "===== Users and Groups ====="
whoami
id
groups
}

file_management()
{
echo "===== File Management ====="
echo "1- Create File"
echo "2- Create Directory"
echo "3- List Files"
echo "4- Delete File"
read -p "Choose: " file_choice
case $file_choice in
1)
read -p "Enter file name: " filename
if [ -z "$filename" ]
then
echo "File name cannot be empty"
elif [ -e "$filename" ]
then
echo "File already exists"
else
touch "$filename"
echo "File created successfully"
fi
;;
2)
read -p "Enter directory name: " dirname
if [ -z "$dirname" ]
then
echo "Directory name cannot be empty"
elif [ -d "$dirname" ]
then
echo "Directory already exists"
else
mkdir "$dirname"
echo "Directory created successfully"
fi
;;
3)
ls -la
;;
4)
read -p "Enter file name: " filename
if [ -f "$filename" ]
then
rm "$filename"
echo "File deleted successfully"
else
echo "File not found"
fi
;;
*)
echo "Wrong Option"
;;
esac
}

permission_audit()
{
echo "===== Permission Audit ====="
echo "1- View File Permissions"
echo "2- Change File Permissions"
read -p "Choose: " perm_choice
case $perm_choice in
1)
read -p "Enter file or directory name: " filename
if [ -e "$filename" ]
then
ls -ld "$filename"
else
echo "File or directory not found"
fi
;;
2)
read -p "Enter file or directory name: " filename
if [ -e "$filename" ]
then
read -p "Enter permission example 755: " permission
if [[ "$permission" =~ ^[0-7]{3}$ ]]
then
chmod "$permission" "$filename"
echo "Permission changed successfully"
ls -ld "$filename"
else
echo "Invalid permission"
fi
else
echo "File or directory not found"
fi
;;
*)
echo "Wrong Option"
;;
esac
}

log_analysis()
{
echo "===== Log Analysis ====="
echo "1- Search Word in File"
echo "2- Count Lines in File"
echo "3- Show First Column"
read -p "Choose: " log_choice
case $log_choice in
1)
read -p "Enter file name: " filename
if [ -f "$filename" ]
then
read -p "Enter word to search: " word
grep "$word" "$filename"
if [ $? -ne 0 ]
then
echo "Word not found"
fi
else
echo "File not found"
fi
;;
2)
read -p "Enter file name: " filename
if [ -f "$filename" ]
then
wc -l "$filename"
else
echo "File not found"
fi
;;
3)
read -p "Enter file name: " filename
if [ -f "$filename" ]
then
cut -d' ' -f1 "$filename"
else
echo "File not found"
fi
;;
*)
echo "Wrong Option"
;;
esac
}

backup_management()
{
echo "===== Backup Management ====="
echo "1- Backup File"
echo "2- Backup Directory"
read -p "Choose: " backup_choice
case $backup_choice in
1)
read -p "Enter file name: " filename
if [ -f "$filename" ]
then
cp "$filename" "$filename.bak"
echo "Backup created: $filename.bak"
else
echo "File not found"
fi
;;
2)
read -p "Enter directory name: " dirname
if [ -d "$dirname" ]
then
tar -czf "$dirname.tar.gz" "$dirname"
echo "Backup created: $dirname.tar.gz"
else
echo "Directory not found"
fi
;;
*)
echo "Wrong Option"
;;
esac
}

generate_report()
{
echo "===== Generate Report ====="
report="system_report.txt"
echo "Linux Admin Dashboard Report" > "$report"
echo "============================" >> "$report"
echo "Report Date:" >> "$report"
date >> "$report"
echo "Current User:" >> "$report"
whoami >> "$report"
echo "Hostname:" >> "$report"
hostname >> "$report"
echo "System Information:" >> "$report"
uname -a >> "$report"
echo "Disk Usage:" >> "$report"
df -h | grep "^/dev" >> "$report"
echo "User Groups:" >> "$report"
groups >> "$report"
echo "Report created: $report"
}

while true
do
clear
echo "**********************************************"
echo "          Linux Admin Dashboard"
echo "**********************************************"
echo "User: $(whoami)"
echo "Date: $(date)"
echo "**********************************************"
echo "1- System Information"
echo "2- Users and Groups"
echo "3- File Management"
echo "4- Permission Audit"
echo "5- Log Analysis"
echo "6- Backup Management"
echo "7- Generate Report"
echo "0- Exit"
read -p "Enter Your Option: " choice
case $choice in
1) system_info;;
2) system_userGroups;;
3) file_management;;
4) permission_audit;;
5) log_analysis;;
6) backup_management;;
7) generate_report;;
0) echo "Goodbye!"; exit;;
*) echo "Wrong Option";;
esac
read -p "Press Enter to continue..."
done
