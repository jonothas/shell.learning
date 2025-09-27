#!/usr/bin/env bash

echo ""
echo "Give me first the user login and after the user real name"
echo ""

sleep 1s

# Make sure the script is being executed with superuser privileges.

if [[ ${UID} -ne 0 ]]
 then 
   echo '!!Please make sure you have root privilegies to run this command!!' 
   exit 1
fi

# If the user doesn't supply at least one argument, then give them help.
if [[ ${#} -lt 2 ]]
 then
   echo 'You need to provide at least 2 parameters: '
   echo 'gmod@gmod: sudo ./add-new-local-user.sh USER_NAME REAL_NAME'
   echo ''
   exit 1
fi

#LOOP
while [[ "${#}" -gt 0 ]]
 do
   

# The first parameter is the user name.
USERLOGIN="${1}"

# The rest of the parameters are for the account comments.
USERNAME="${2} ${3}"

# Create the user.
useradd -c "${USERNAME}" -m "${USERLOGIN}" 

# Check to see if the useradd command succeeded.
if [[ "${?}" -ne 0 ]]
 then
  echo 'User add failed, exiting...'
  exit 1
 else 
  echo "Changing password for user ${USERLOGIN}"
fi

# Set the password.
PASSWD="$(date +%s%N${RANDOM} | sha256sum | head -c16)"
  
  echo "${PASSWD}" | passwd --stdin "${USERLOGIN}"


# Check to see if the passwd command succeeded.
if [[ "${?}" -ne 0 ]]
  then
   echo 'Password failed to create, exiting...'
   exit 1
  else  
   echo 'passwd: all authentication tokens updated successfully'
fi
# Force password change on first login.
 
passwd -e "${USERLOGIN}"

   echo "Expiring password for user: ${USERNAME}" 

# Display the username, password, and the host where the user was created.

   echo "User login: ${USERLOGIN}"
   echo "User password : ${PASSWD}"

   shift 3 
done
