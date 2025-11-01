#!/bin/bash

# Demonstration script for Lampson's Access Matrix

echo "=================================================="
echo "  Lampson's Access Matrix - Demonstration"
echo "=================================================="
echo ""

# Clean up previous files
echo "Cleaning up previous test files..."
rm -f access_matrix.dat access_log.txt
echo ""

# Test 1: Run automated test cases
echo "Test 1: Running Automated Test Suite..."
echo "8" | ./access_matrix > /dev/null 2>&1
echo "✓ Test cases completed"
echo ""

# Display the generated logs
echo "Test 2: Viewing Generated Audit Logs..."
if [ -f access_log.txt ]; then
    echo "--- Audit Log Contents ---"
    tail -n 15 access_log.txt
    echo ""
else
    echo "No log file generated yet"
    echo ""
fi

echo "=================================================="
echo "  Demonstration Complete"
echo "=================================================="
echo ""
echo "You can now run './access_matrix' to interact with the system"
echo "The access matrix state has been persisted to 'access_matrix.dat'"
echo "All access logs are available in 'access_log.txt'"
echo ""

