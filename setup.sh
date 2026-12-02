#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
done
#creates homework directories

echo "Successfully created users"
sudo mkdir /home/atanaka/homework
sudo mkdir /home/alee/homework
sudo mkdir /home/rpatel/homework
sudo mkdir /home/atanaka/projects
sudo mkdir /home/alee/projects
sudo mkdir /home/rpatel/projects
echo "Sucessfully created directories"
sudo touch /home/atanaka/homework/homework1
echo "My Answers" > /home/atanaka/homework/homework1
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
cat /home/atanaka/homework/homework1
cat /home/alee/homework/homework1
cat /home/rpatel/homework/homework1