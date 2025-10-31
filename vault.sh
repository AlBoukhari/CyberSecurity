#!/bin/bash

echo "🔐 Secure Credential Vault"

# Ask for action
echo "Choose an action:"
echo "1. Encrypt a file"
echo "2. Decrypt a file"
read -p "Enter 1 or 2: " action

# Ask for filename
read -p "Enter the filename: " filename

# Ask for password (hidden input)
read -s -p "Enter password: " password
echo ""

if [ "$action" == "1" ]; then
    openssl enc -aes-256-cbc -salt -in "$filename" -out "${filename}.enc" -pass pass:"$password"
    echo "✅ File encrypted as ${filename}.enc"
elif [ "$action" == "2" ]; then
    openssl enc -aes-256-cbc -d -in "$filename" -out "decrypted_${filename}" -pass pass:"$password"
    echo "✅ File decrypted as decrypted_${filename}"
else
    echo "❌ Invalid option"
fi


