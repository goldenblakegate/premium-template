#!/bin/bash

echo "=== Generate Client Website ==="

# Ask for client details
read -p "Business Name: " BUSINESS
read -p "WhatsApp Number (without +): " WA
read -p "City/Location: " CITY

# Create new client folder
CLIENT_FOLDER="client_${BUSINESS// /_}"
mkdir "$CLIENT_FOLDER"

# Copy all template files to client folder
cp -r ./* "$CLIENT_FOLDER/"

# Replace placeholders in index.html
sed -i "s/Elite Barber/$BUSINESS/g" "$CLIENT_FOLDER/index.html"
sed -i "s/233XXXXXXXXX/$WA/g" "$CLIENT_FOLDER/index.html"
sed -i "s/Accra/$CITY/g" "$CLIENT_FOLDER/index.html"

echo "✅ Client site generated in folder: $CLIENT_FOLDER"
