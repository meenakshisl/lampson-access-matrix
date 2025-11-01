#!/bin/bash

# Demo script for Lampson's Access Matrix
# This script demonstrates various features of the system

echo "=================================="
echo "Lampson's Access Matrix Demo"
echo "=================================="
echo ""
echo "This demo will run the test scenarios"
echo "and show example interactions."
echo ""
echo "Press Enter to continue..."
read

# Create input for automated test scenarios
# Menu option 9 runs all test scenarios
echo "Running automated test scenarios..."
echo ""

# Send option 9 (run test scenarios) then option 0 (exit)
echo -e "9\n4\n10\n0" | ./access_matrix

echo ""
echo "=================================="
echo "Demo complete!"
echo "=================================="
echo ""
echo "Generated files:"
echo "- access_matrix.dat (encrypted access matrix)"
echo "- access_log.txt (audit log)"
echo ""
echo "To view the audit log:"
echo "  cat access_log.txt"
echo ""
echo "To run the program interactively:"
echo "  ./access_matrix"
echo ""

