# KernelCPR 1.0 
# Copyright 2026 Pf-A
# A script for debian linux that attemps to fix the kernel of windows 10
# by replacing corrupted or missing kernel files with healthy ones
# from the files inside the proper-kernel folder.

#!/bin/bash

echo "KernelCPR 1.0 - Windows 10 Kernel Repair Script"
echo "Created by Pf-A on github - mike if you know me"
echo ""
echo "THIS SCRIPT DOES NOT GARANTEE A FIX FOR YOUR SYSTEM."
echo "USE AT YOUR OWN RISK. BACKUP YOUR DATA BEFORE PROCEEDING."
echo "THIS PROGRAM COMES WITH ABSOLUTELY ZERO (0) WARRANTY."
echo ""
echo "Starting:"
echo "-----------------------------------------------"
echo "Checking for sudo access (you NEED this to use this script)...:" 
if [ "$EUID" -ne 0 ]
  then echo "this program NEEDS sudo to run. Please run again with sudo."
  exit
fi
echo "Sudo access confirmed."
echo "Checking if this folder is in the top of a windows drive..."
ls ../Windows > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "This script must be run from the top of a windows drive (the folder that contains the Windows folder). Please move the script to the correct location and run again."
    exit
fi
echo "Windows folder found."

echo "Press Enter to start the kernel repair process..."
read
clear
echo "Starting repair in 5 seconds. Press Ctrl+C to cancel, or close the terminal."
sleep 1
echo "4..."
sleep 1
echo "3..."
sleep 1
echo "2..."
sleep 1
echo "1..."
sleep 1
echo "Starting repair now."
echo "-----------------------------------------------"
KERNEL_SOURCE="./proper-kernel"
KERNEL_SOURCE_SYSWOW64="./proper-kernel-syswow64"
KERNEL_DESTINATION="../Windos/System32"
KERNEL_DESTINATION_SYSWOW64="../Windows/SysWOW64"
echo "Defined sources and destinations."
echo "=> Going to copy files from $KERNEL_SOURCE to $KERNEL_DESTINATION"
echo "=> BE PATIENT! THIS CAN TAKE SOME SOME TIME!"
echo "Copying kernel files to System32..."
sudo cp -v "$KERNEL_SOURCE/"* "$KERNEL_DESTINATION/"
echo "Kernel files copied to System32."
echo "Copying kernel files to SysWOW64..."
sudo cp -v "$KERNEL_SOURCE_SYSWOW64/"* "$KERNEL_DESTINATION_SYSWOW64/"
echo "Kernel files copied to SysWOW64."
echo "-----------------------------------------------"
echo "Kernel files have been copied."
echo "Would you like to verify the copied files? (y/n)"
read VERIFY_CHOICE
if [ "$VERIFY_CHOICE" == "y" ] || [ "$VERIFY_CHOICE" == "Y" ]; then
    echo "Verifying copied files..."
    for FILE in "$KERNEL_SOURCE/"*; do
        FILENAME=$(basename "$FILE")
        SOURCE_HASH=$(sha256sum "$FILE" | awk '{print $1}')
        DESTINATION_FILE="$KERNEL_DESTINATION/$FILENAME"
        if [ -f "$DESTINATION_FILE" ]; then     
            DESTINATION_HASH=$(sha256sum "$DESTINATION_FILE" | awk '{print $1}')
            if [ "$SOURCE_HASH" == "$DESTINATION_HASH" ]; then
                echo "File $FILENAME verified successfully."
            else
                echo "File $FILENAME verification failed!"
            fi
        else
            echo "File $FILENAME does not exist in destination!"
        fi
    done
    for FILE in "$KERNEL_SOURCE_SYSWOW64/"*; do
        FILENAME=$(basename "$FILE")
        SOURCE_HASH=$(sha256sum "$FILE" | awk '{print $1}')
        DESTINATION_FILE="$KERNEL_DESTINATION_SYSWOW64/$FILENAME"
        if [ -f "$DESTINATION_FILE" ]; then     
            DESTINATION_HASH=$(sha256sum "$DESTINATION_FILE" | awk '{print $1}')
            if [ "$SOURCE_HASH" == "$DESTINATION_HASH" ]; then  
                echo "File $FILENAME verified successfully."
            else
                echo "File $FILENAME verification failed!"
            fi
        else
            echo "File $FILENAME does not exist in destination!"
        fi
    done
    echo "Verification process completed."
else
    echo "Skipping verification process."
fi
echo "Kernel repair process completed."
echo "-----------------------------------------------"
echo "Would you like to restart now? (y/n)"
read RESTART_CHOICE
if [ "$RESTART_CHOICE" == "y" ] || [ "$RESTART_CHOICE" == "Y" ]; then
    echo "Thanks for using KernelCPR!"
    echo "Restarting in 5 seconds..."
    sleep 5
    sudo reboot
    exit
fi
echo "Please restart your computer to apply the changes."
echo "Thank you for using KernelCPR!"
echo "-----------------------------------------------"
