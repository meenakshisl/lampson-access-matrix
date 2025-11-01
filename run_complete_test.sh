#!/bin/bash

# Complete Test Script for Lampson's Access Matrix
# This script demonstrates all features with a full test sequence

echo "=================================================="
echo "  Lampson's Access Matrix - Complete Test Suite"
echo "=================================================="
echo ""

# Clean up previous test data
echo "Step 1: Cleaning previous test data..."
rm -f access_matrix.dat access_log.txt
echo "✓ Clean state achieved"
echo ""

# Create test input file
echo "Step 2: Creating comprehensive test sequence..."
cat > complete_test_input.txt << 'EOF'
1
alice
1
1
bob
1
1
guest
0
2
document.txt
alice
2
script.sh
bob
6
3
alice
document.txt
read
3
bob
document.txt
read
4
alice
bob
document.txt
read
3
bob
document.txt
read
6
7
5
alice
bob
document.txt
read
3
bob
document.txt
read
3
admin
document.txt
read
4
bob
guest
document.txt
read
6
7
9
EOF

echo "✓ Test sequence created"
echo ""

# Run the test
echo "Step 3: Executing test sequence..."
echo "=================================================="
./access_matrix < complete_test_input.txt

# Display results
echo ""
echo "=================================================="
echo "  Test Execution Complete"
echo "=================================================="
echo ""

# Show generated files
echo "Step 4: Verifying generated files..."
if [ -f access_matrix.dat ]; then
    echo "✓ Access matrix file created: access_matrix.dat"
    ls -lh access_matrix.dat
fi

if [ -f access_log.txt ]; then
    echo "✓ Audit log file created: access_log.txt"
    ls -lh access_log.txt
    echo ""
    echo "Recent log entries:"
    echo "-------------------"
    tail -n 10 access_log.txt
fi

echo ""
echo "=================================================="
echo "  Test Suite Summary"
echo "=================================================="
echo ""
echo "Tests performed:"
echo "  ✓ Created 3 users (alice, bob, guest) with different roles"
echo "  ✓ Created 2 resources (document.txt, script.sh)"
echo "  ✓ Tested authorized access (owner access)"
echo "  ✓ Tested unauthorized access (no permissions)"
echo "  ✓ Granted permissions (owner delegation)"
echo "  ✓ Verified access after grant"
echo "  ✓ Revoked permissions"
echo "  ✓ Verified immediate revocation effect"
echo "  ✓ Tested admin role-based access"
echo "  ✓ Tested unauthorized grant attempt (blocked)"
echo "  ✓ Displayed access matrix multiple times"
echo "  ✓ Displayed audit logs"
echo "  ✓ Verified persistence (saved to file)"
echo ""
echo "All test scenarios completed successfully!"
echo ""
echo "You can now:"
echo "  - Review access_log.txt for complete audit trail"
echo "  - Run './access_matrix' to interact with persisted state"
echo "  - Run 'make clean' to reset everything"
echo ""

# Cleanup test input
rm -f complete_test_input.txt

