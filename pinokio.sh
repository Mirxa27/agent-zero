#!/bin/bash

# Pinokio Git Script for Local Launch
# This script performs a local launch of the Agent Zero project.

# Check if Python is installed
if ! command -v python3 &> /dev/null
then
    echo "Python3 could not be found. Please install Python3 to proceed."
    exit
fi

# Check if virtualenv is installed
if ! pip3 show virtualenv &> /dev/null
then
    echo "virtualenv is not installed. Installing virtualenv..."
    pip3 install virtualenv
fi

# Create a virtual environment
echo "Creating virtual environment..."
virtualenv venv

# Activate the virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install the required dependencies
echo "Installing dependencies..."
pip3 install -r requirements.txt

# Launch the application
echo "Launching the application..."
python3 main.py

# Deactivate the virtual environment
echo "Deactivating virtual environment..."
deactivate

echo "Local launch completed successfully."
