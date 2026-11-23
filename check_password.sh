#!/bin/bash
# Simple password checker using Linux tools
# Usage: ./check_password.sh yourpassword

password=$1

if [ -z "$password" ]; then
    echo "Usage: ./check_password.sh <password>"
    exit 1
fi

echo "Checking password: $password"
echo ""

# check with cracklib
echo "---- cracklib-check ----"
echo "$password" | cracklib-check

# check with pwscore
echo ""
echo "---- pwscore ----"
echo "$password" | pwscore

# check Have I Been Pwned
echo ""
echo "---- Have I Been Pwned ----"
hash=$(echo -n "$password" | sha1sum | tr 'a-z' 'A-Z' | cut -d' ' -f1)
first5=${hash:0:5}
rest=${hash:5}

result=$(curl -s https://api.pwnedpasswords.com/range/$first5 | grep -i "$rest")

if [ -z "$result" ]; then
    echo "Not found in any known breach"
else
    echo "FOUND in a breach: $result"
fi

