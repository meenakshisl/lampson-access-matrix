# Testing Guide for Lampson's Access Matrix

This guide provides step-by-step instructions for testing the access matrix implementation and capturing screenshots.

## Prerequisites

1. Compile the program:
   ```bash
   make
   ```

2. Ensure you have a clean state:
   ```bash
   make clean
   make
   ```

## Test Scenario 1: System Initialization and Basic Setup

### Steps:
1. Run the program: `./access_matrix`
2. You should see the welcome message and menu
3. **Screenshot 1**: Capture the startup screen

### Expected Output:
```
========================================
  Lampson's Access Matrix System
  Starting...
========================================

System loaded successfully
Default admin user created (username: admin)

========================================
  LAMPSON'S ACCESS MATRIX SYSTEM
========================================
[Menu options...]
```

## Test Scenario 2: Creating Users

### Steps:
1. Select option `1` (Add User)
2. Create user `alice` with role `1` (User)
3. Create user `bob` with role `1` (User)
4. Create user `guest` with role `0` (Guest)
5. **Screenshot 2**: Capture user creation process

### Input Sequence:
```
Choice: 1
Username: alice
Role (0=Guest, 1=User, 2=Admin): 1

Choice: 1
Username: bob
Role (0=Guest, 1=User, 2=Admin): 1

Choice: 1
Username: guest
Role (0=Guest, 1=User, 2=Admin): 0
```

## Test Scenario 3: Creating Resources

### Steps:
1. Select option `2` (Add Resource)
2. Create resource `document.txt` owned by `alice`
3. Create resource `script.sh` owned by `bob`
4. **Screenshot 3**: Capture resource creation

### Input Sequence:
```
Choice: 2
Resource name: document.txt
Owner username: alice

Choice: 2
Resource name: script.sh
Owner username: bob
```

## Test Scenario 4: Display Access Matrix

### Steps:
1. Select option `6` (Display Access Matrix)
2. **Screenshot 4**: Capture the complete access matrix showing:
   - All users with roles
   - All resources with owners
   - Current permissions

### Expected Output:
Shows complete matrix with users, resources, and permission assignments

## Test Scenario 5: Authorized Access (Owner Access)

### Steps:
1. Select option `3` (Check Access)
2. Test alice accessing her own document
3. **Screenshot 5**: Capture ACCESS GRANTED message

### Input Sequence:
```
Choice: 3
Username: alice
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✓ ACCESS GRANTED
User: alice (ID: X)
Resource: document.txt (ID: Y)
Operation: read
Timestamp: [current timestamp]
```

## Test Scenario 6: Unauthorized Access

### Steps:
1. Select option `3` (Check Access)
2. Test bob accessing alice's document (no permissions granted yet)
3. **Screenshot 6**: Capture ACCESS DENIED message with details

### Input Sequence:
```
Choice: 3
Username: bob
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✗ ACCESS DENIED
User: bob (ID: X)
Resource: document.txt (ID: Y)
Operation: read
Timestamp: [current timestamp]
Reason: Insufficient permissions
```

## Test Scenario 7: Granting Permissions (Owner Delegation)

### Steps:
1. Select option `4` (Grant Permission)
2. Alice grants read permission to bob
3. **Screenshot 7**: Capture successful permission grant

### Input Sequence:
```
Choice: 4
Your username (granter): alice
Username to grant to (grantee): bob
Resource name: document.txt
Permissions (read/write/execute/all): read
```

### Expected Result:
```
Permission granted successfully
```

## Test Scenario 8: Access After Permission Grant

### Steps:
1. Select option `3` (Check Access)
2. Test bob accessing alice's document (after permission granted)
3. **Screenshot 8**: Capture ACCESS GRANTED after delegation

### Input Sequence:
```
Choice: 3
Username: bob
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✓ ACCESS GRANTED
```

## Test Scenario 9: Guest Access (Minimal Permissions)

### Steps:
1. Select option `3` (Check Access)
2. Test guest accessing any resource
3. **Screenshot 9**: Capture ACCESS DENIED for guest

### Input Sequence:
```
Choice: 3
Username: guest
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✗ ACCESS DENIED
Reason: Insufficient permissions
```

## Test Scenario 10: Revoking Permissions

### Steps:
1. Select option `5` (Revoke Permission)
2. Alice revokes bob's read permission
3. **Screenshot 10**: Capture successful revocation

### Input Sequence:
```
Choice: 5
Your username (revoker): alice
Username to revoke from (revokee): bob
Resource name: document.txt
Permissions to revoke (read/write/execute/all): read
```

### Expected Result:
```
Permission revoked successfully
Revocation takes immediate effect
```

## Test Scenario 11: Access After Revocation

### Steps:
1. Select option `3` (Check Access)
2. Test bob accessing alice's document (after revocation)
3. **Screenshot 11**: Capture ACCESS DENIED showing immediate revocation effect

### Input Sequence:
```
Choice: 3
Username: bob
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✗ ACCESS DENIED
Reason: Insufficient permissions
```

## Test Scenario 12: Admin Override

### Steps:
1. Select option `3` (Check Access)
2. Test admin accessing any resource
3. **Screenshot 12**: Capture admin role-based access

### Input Sequence:
```
Choice: 3
Username: admin
Resource name: document.txt
Operation (read/write/execute): read
```

### Expected Result:
```
✓ ACCESS GRANTED
(Admin has access to all resources by role)
```

## Test Scenario 13: Unauthorized Permission Grant Attempt

### Steps:
1. Select option `4` (Grant Permission)
2. Try having bob (non-owner) grant permissions
3. **Screenshot 13**: Capture error message blocking unauthorized grant

### Input Sequence:
```
Choice: 4
Your username (granter): bob
Username to grant to (grantee): guest
Resource name: document.txt
Permissions (read/write/execute/all): read
```

### Expected Result:
```
Error: Only the owner or admin can grant permissions
```

## Test Scenario 14: View Audit Logs

### Steps:
1. Select option `7` (Display Logs)
2. **Screenshot 14**: Capture audit log showing:
   - Timestamps
   - User actions
   - Access attempts (granted and denied)
   - Permission changes

### Expected Output:
Shows last 20 log entries with all recorded events

## Test Scenario 15: Updated Access Matrix

### Steps:
1. Select option `6` (Display Access Matrix)
2. **Screenshot 15**: Capture matrix showing all changes made during testing

### Shows:
- All users created
- All resources created
- Current permission state after grants and revocations

## Test Scenario 16: Persistence Test

### Steps:
1. Select option `9` (Save and Exit)
2. **Screenshot 16**: Capture save and exit message
3. Restart the program: `./access_matrix`
4. Select option `6` (Display Access Matrix)
5. **Screenshot 17**: Capture matrix showing persisted state
6. This demonstrates that all changes were saved and loaded correctly

### Expected:
- All users, resources, and permissions should be preserved
- Log file should contain all previous entries

## Advanced Test Scenarios

### Test 18: Multiple Permission Types

Test granting and using different permission types:
```
- Grant write permission
- Grant execute permission
- Grant all permissions
- Test each permission type separately
```

### Test 19: Complex Delegation Chain

```
1. Admin creates resource
2. Admin grants all permissions to alice
3. Alice grants read to bob
4. Test access at each level
```

### Test 20: Mass Operations

Create multiple users and resources, then:
- View the complete matrix
- Grant various permissions
- Revoke some permissions
- Verify final state

## Viewing Log Files

### View complete audit log:
```bash
cat access_log.txt
```

### View recent logs:
```bash
tail -n 20 access_log.txt
```

### Search for specific events:
```bash
grep "ACCESS DENIED" access_log.txt
grep "PERMISSION GRANTED" access_log.txt
grep "alice" access_log.txt
```

## Screenshot Checklist

Create a document with the following screenshots and descriptions:

- [ ] Screenshot 1: System startup and main menu
- [ ] Screenshot 2: User creation (multiple users with different roles)
- [ ] Screenshot 3: Resource creation (multiple resources with owners)
- [ ] Screenshot 4: Initial access matrix display
- [ ] Screenshot 5: Successful access (owner accessing own resource)
- [ ] Screenshot 6: Denied access (user without permissions)
- [ ] Screenshot 7: Granting permissions (owner delegation)
- [ ] Screenshot 8: Successful access after grant
- [ ] Screenshot 9: Guest denied access
- [ ] Screenshot 10: Revoking permissions
- [ ] Screenshot 11: Denied access after revocation (immediate effect)
- [ ] Screenshot 12: Admin role-based access
- [ ] Screenshot 13: Unauthorized grant attempt blocked
- [ ] Screenshot 14: Audit log display
- [ ] Screenshot 15: Updated access matrix
- [ ] Screenshot 16: Save and exit
- [ ] Screenshot 17: Persistence verification (reload)
- [ ] Screenshot 18: Log file contents (external view)

## Adding Descriptions

For each screenshot, include:

1. **Title**: What the screenshot demonstrates
2. **Context**: What was done before this screenshot
3. **Input**: What commands/options were used
4. **Result**: What the output shows
5. **Significance**: Why this demonstrates the requirement

### Example Description Format:

```
Screenshot 5: Authorized Access - Owner Accessing Resource

Context: User 'alice' was created and owns 'document.txt'
Input: Check access for alice on document.txt with 'read' operation
Result: ACCESS GRANTED with complete details including:
  - User ID and name
  - Resource ID and name
  - Operation performed
  - Timestamp
Significance: Demonstrates that the access control verification function
properly authorizes legitimate operations and logs the attempt with all
required details (timestamp, user ID, operation, resource).
```

## Validation Checklist

Ensure your testing covers all requirements:

- [x] Access control verification with logging
- [x] Timestamp logging
- [x] User ID logging
- [x] Operation logging (Read/Write/Execute)
- [x] Resource logging
- [x] Authorized access allowed
- [x] Unauthorized access denied
- [x] Owner-only delegation
- [x] Rights transfer capability
- [x] Cannot delegate ownership
- [x] Cannot grant unpossessed permissions
- [x] Permission transfer audit logging
- [x] Immediate revocation
- [x] Revocation logging
- [x] Access denied after revocation
- [x] Admin full control
- [x] User limited access
- [x] Guest minimal access
- [x] Role-based automatic permissions
- [x] Admin override capability
- [x] Matrix persistence (file storage)
- [x] Encrypted storage
- [x] Load on startup
- [x] Save on modifications
- [x] Comprehensive audit logging
- [x] Success and failure logging

## Tips for Screenshots

1. **Terminal Setup**: Use a terminal with good contrast and readable font
2. **Window Size**: Make terminal window large enough to show complete output
3. **Annotations**: Consider adding arrows or highlights to important parts
4. **Sequence**: Number screenshots clearly to show the flow
5. **Clarity**: Ensure timestamps and IDs are visible
6. **Context**: Include the menu/prompt to show what was selected

## Running All Tests Quickly

For demonstration purposes, you can create a script with all inputs:

```bash
# Create a complete test sequence
cat > full_test.txt << 'EOF'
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
7
6
9
EOF

# Run the program with all inputs
./access_matrix < full_test.txt
```

Then examine the output and log files!

## Final Notes

- Always start with `make clean` for a fresh test
- Each test scenario should be clear and reproducible
- Log files provide evidence of all operations
- Persistence test is crucial to show matrix storage works
- Admin override demonstrates role-based access control
- Revocation immediate effect is a key security feature

Good luck with your testing and documentation!

