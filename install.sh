#!/bin/bash

echo "Malicious Image Generator - Installation"
echo "========================================"
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python3 not found"
    echo "Please install Python 3.7 or higher"
    exit 1
fi

echo "Python version: $(python3 --version)"
echo ""

# Install dependencies
echo "Installing dependencies..."
pip3 install -r requirements.txt

if [ $? -eq 0 ]; then
    echo ""
    echo "Installation completed successfully!"
    echo ""
    echo "Usage:"
    echo "  ./malicious-image-generator.py --help"
    echo ""
else
    echo ""
    echo "ERROR: Installation failed"
    exit 1
fi
