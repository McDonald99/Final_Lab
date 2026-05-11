#!/bin/bash

# function to check if a directory exists
check_dir (){
local dirname=$1
if [[ -d $dirname ]] 
 then
  echo "$dirname directory already exists"
else
 echo "$dirname does not exist" 
 mkdir $dirname
 cd $dirname
 for i in {1..2}
  do
   touch file$i 
  done 
 echo "$dirname directory created with two files"
 cd ..
fi
}

# function to print basic info
basic_info() {
  echo "Hostname: " $(hostname)
  echo "Current user: " $(whoami)
  echo "Current directory: " $(pwd)
}

# Start of main menu
while true
do
echo ""
echo "Please select a menu option"
echo "1: Basic info"
echo "2: Disk info"
echo "3: Create new directory"
echo "4: Exit"
echo ""

read menuoption
case $menuoption in
1) basic_info;;
2) while true # sub-menu
    do
    echo ""
    echo "Please select a menu option"
    echo "1: Free memory"
    echo "2: Percentage of disk space used"
    echo "3: Exit"
    echo ""
    read option
    case $option in
    1) echo "Free space on memory:"$(free -h | awk 'NR==2{print $4}');;
    2) echo "Percentage of disk space used:" $(df / | grep / | awk '{print $5}');;
    3) break;;
    *) echo invalid option;;
    esac
    done;;
3) read -p "Enter directory name: " dirname
check_dir $dirname;;
4) break;;
*) echo invalid option;;
esac
done
