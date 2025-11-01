# Lampson's Access Matrix Implementation

A comprehensive implementation of Lampson's Access Control Matrix in C, featuring dynamic permission management, role-based access control (RBAC), audit logging, and secure persistence.

## 📋 Features

### Core Features
- **Access Control Matrix**: Users (subjects) have different access rights (Read, Write, Execute) for various resources (objects)
- **Dynamic Permission Management**: Check and modify access permissions at runtime
- **User Interaction**: Interactive CLI menu for all operations
- **Comprehensive Logging**: All access attempts (successful and failed) are logged with timestamps
- **Policy Enforcement**: Strict enforcement based on the access matrix model

### Advanced Features
1. **Access Control Verification**
   - Verifies user permissions before allowing operations
   - Logs all access attempts with details:
     - Timestamp
     - User ID and username
     - Requested operation (Read, Write, Execute)
     - Target resource
     - Access decision (Granted/Denied)

2. **Rights Transfer (Owner-Only Delegation)**
   - Owners can grant Read, Write, or Execute permissions to other users
   - Ownership itself cannot be delegated
   - Users cannot grant permissions they don't possess
   - Audit logs track every permission transfer
   - Immediate revocation capability

3. **Revocation of Access Rights**
   - Owners and administrators can revoke permissions dynamically
   - Revocation takes immediate effect
   - All revocations are logged with complete details
   - Revoked users are denied access immediately

4. **Role-Based Access Control (RBAC)**
   - **Admin**: Full control over all resources, can modify all access rights
   - **User**: Can access assigned resources based on permissions, cannot modify rights
   - **Guest**: Minimal or no access by default
   - Role-based automatic permission enforcement

5. **Matrix Persistence**
   - Access matrix stored in encrypted binary file (`access_matrix.dat`)
   - Simple XOR encryption to prevent tampering
   - Automatic save on modifications
   - Loads persisted state on startup
   - No data loss across program runs

6. **Security Logging and Auditing**
   - All access control events logged to `access_log.txt`
   - Logs include successful and failed attempts
   - Timestamps for all events
   - Permission grants and revocations tracked
   - Complete audit trail for security analysis

## 🛠️ Requirements

### System Requirements
- GCC compiler (C99 standard or later)
- Unix-like system (Linux, macOS) or Windows with MinGW
- Make (optional, for using Makefile)

### No External Dependencies
The program uses only standard C libraries:
- `stdio.h`
- `stdlib.h`
- `string.h`
- `time.h`
- `stdbool.h`

## 📦 Installation

### Clone the Repository
```bash
git clone https://github.com/yourusername/lampson-access-matrix.git
cd lampson-access-matrix
```

### Compile the Program

#### Using Make (Recommended)
```bash
make
```

#### Manual Compilation
```bash
gcc -Wall -Wextra -std=c99 -g -o access_matrix access_matrix.c
```

## 🚀 Usage

### Run the Program
```bash
./access_matrix
```

or with Make:
```bash
make run
```

### Main Menu Options

```
========================================
  LAMPSON'S ACCESS MATRIX SYSTEM
========================================
1.  Add User
2.  Add Resource
3.  Check Access
4.  Grant Permission
5.  Revoke Permission
6.  Display Access Matrix
7.  Display Logs
8.  Run Test Cases
9.  Save and Exit
========================================
```

## 📚 Detailed Usage Guide

### 1. Add User
Create new users with different roles:
- **Guest**: Minimal permissions (Role: 0)
- **User**: Standard user with assignable permissions (Role: 1)
- **Admin**: Full system access (Role: 2)

**Example:**
```
Add New User
Username: alice
Role (0=Guest, 1=User, 2=Admin): 1
User added successfully (ID: 2)
```

### 2. Add Resource
Create resources (files, objects) with an owner:
```
Add New Resource
Resource name: document.txt
Owner username: alice
Resource added successfully (ID: 1)
```

### 3. Check Access
Verify if a user can perform an operation on a resource:
```
Check Access
Username: alice
Resource name: document.txt
Operation (read/write/execute): read

✓ ACCESS GRANTED
User: alice (ID: 2)
Resource: document.txt (ID: 1)
Operation: read
Timestamp: 2025-11-01 14:30:45
```

### 4. Grant Permission
Owner or admin grants permissions to another user:
```
Grant Permission
Your username (granter): alice
Username to grant to (grantee): bob
Resource name: document.txt
Permissions (read/write/execute/all): read
Permission granted successfully
```

**Permission Options:**
- `read`: Grant read permission
- `write`: Grant write permission
- `execute`: Grant execute permission
- `all`: Grant all permissions (read, write, execute)

### 5. Revoke Permission
Owner or admin revokes previously granted permissions:
```
Revoke Permission
Your username (revoker): alice
Username to revoke from (revokee): bob
Resource name: document.txt
Permissions to revoke (read/write/execute/all): read
Permission revoked successfully
Revocation takes immediate effect
```

### 6. Display Access Matrix
View complete system state:
- All users with their roles
- All resources with owners
- All access permissions

### 7. Display Logs
View recent audit logs (last 20 entries) showing:
- All access attempts
- Permission changes
- System events
- Timestamps

### 8. Run Test Cases
Automated test suite demonstrating:
- Authorized access scenarios
- Unauthorized access scenarios
- Permission granting
- Permission revocation
- Role-based access control
- Admin override capabilities

## 🧪 Test Cases

The program includes comprehensive automated test cases:

### Test Scenario 1: Setup
- Creates test users: alice (User), bob (User), guest (Guest)
- Creates test resource: document.txt (owned by alice)

### Test Scenario 2: Authorized Access
- Owner alice accesses her own document
- ✓ Expected: ACCESS GRANTED

### Test Scenario 3: Unauthorized Access
- Bob (no permissions) tries to access document
- ✓ Expected: ACCESS DENIED

### Test Scenario 4: Permission Grant
- Alice grants read permission to Bob
- ✓ Expected: Permission granted successfully

### Test Scenario 5: Access After Grant
- Bob accesses document after permission grant
- ✓ Expected: ACCESS GRANTED

### Test Scenario 6: Guest Access
- Guest tries to access document
- ✓ Expected: ACCESS DENIED

### Test Scenario 7: Permission Revocation
- Alice revokes Bob's permission
- ✓ Expected: Permission revoked

### Test Scenario 8: Access After Revocation
- Bob tries to access after revocation
- ✓ Expected: ACCESS DENIED (immediate effect)

### Test Scenario 9: Admin Override
- Admin accesses any resource
- ✓ Expected: ACCESS GRANTED (role-based)

### Test Scenario 10: Unauthorized Grant
- Non-owner tries to grant permissions
- ✓ Expected: Operation blocked

Run test cases by selecting option 8 from the main menu.

## 📊 System Architecture

### Data Structures

#### User
```c
typedef struct {
    int id;
    char username[50];
    Role role;  // ROLE_GUEST, ROLE_USER, ROLE_ADMIN
    bool active;
} User;
```

#### Resource
```c
typedef struct {
    int id;
    char name[50];
    int owner_id;
    bool active;
} Resource;
```

#### AccessEntry
```c
typedef struct {
    int user_id;
    int resource_id;
    int permissions;  // Bitwise: READ, WRITE, EXECUTE, OWNER
} AccessEntry;
```

### Permission Flags (Bitwise)
- `PERM_READ` (1): Read access
- `PERM_WRITE` (2): Write access
- `PERM_EXECUTE` (4): Execute access
- `PERM_OWNER` (8): Ownership flag

### File Structure
- `access_matrix.c`: Main program source code
- `access_matrix.dat`: Encrypted binary file storing the access matrix
- `access_log.txt`: Human-readable audit log file
- `Makefile`: Build configuration

## 🔒 Security Features

### Access Control
- Ownership verification before delegation
- Permission checks before all operations
- Role-based access enforcement
- Immediate revocation effect

### Logging
- Comprehensive audit trail
- Timestamp for all events
- Success and failure tracking
- Tamper-evident log file

### Data Protection
- XOR encryption for matrix file
- Prevention of unauthorized file modification
- Secure permission checking
- Input validation

## 📸 Screenshots Guide

To create comprehensive screenshots for your documentation:

### Screenshot 1: Program Startup
- Show the initial welcome message and menu

### Screenshot 2: Adding Users
- Demonstrate creating users with different roles
- Show admin, user, and guest creation

### Screenshot 3: Adding Resources
- Create multiple resources with different owners

### Screenshot 4: Access Matrix Display
- Show the complete matrix with users, resources, and permissions

### Screenshot 5: Successful Access
- Demonstrate an authorized user accessing a resource
- Show the "ACCESS GRANTED" message

### Screenshot 6: Denied Access
- Demonstrate an unauthorized access attempt
- Show the "ACCESS DENIED" message with details

### Screenshot 7: Granting Permissions
- Show owner granting permissions to another user

### Screenshot 8: Access After Grant
- Demonstrate successful access after permission grant

### Screenshot 9: Revoking Permissions
- Show permission revocation process

### Screenshot 10: Immediate Revocation Effect
- Demonstrate that revoked user is immediately denied access

### Screenshot 11: Audit Logs
- Display the log file showing all tracked events

### Screenshot 12: Test Cases Execution
- Run the automated test suite and show results

### Screenshot 13: Role-Based Access
- Demonstrate admin override capabilities

### Screenshot 14: Unauthorized Grant Attempt
- Show a non-owner trying to grant permissions (blocked)

### Screenshot 15: Persistence
- Exit and restart program to show state persistence

## 🔍 Example Session

```bash
$ ./access_matrix

========================================
  Lampson's Access Matrix System
  Starting...
========================================

System loaded successfully
Default admin user created (username: admin)

========================================
  LAMPSON'S ACCESS MATRIX SYSTEM
========================================
1.  Add User
2.  Add Resource
3.  Check Access
4.  Grant Permission
5.  Revoke Permission
6.  Display Access Matrix
7.  Display Logs
8.  Run Test Cases
9.  Save and Exit
========================================
Choice: 1

Add New User
Username: alice
Role (0=Guest, 1=User, 2=Admin): 1
User added successfully (ID: 2)

Choice: 2

Add New Resource
Resource name: document.txt
Owner username: alice
Resource added successfully (ID: 1)

Choice: 3

Check Access
Username: alice
Resource name: document.txt
Operation (read/write/execute): read

✓ ACCESS GRANTED
User: alice (ID: 2)
Resource: document.txt (ID: 1)
Operation: read
Timestamp: 2025-11-01 14:30:45

Choice: 8

========================================
    RUNNING TEST CASES
========================================

Test 1: Setting up test environment...
  ✓ Created user: alice (User)
  ✓ Created user: bob (User)
  ✓ Created user: guest (Guest)

Test 2: Creating test resource...
  ✓ Created resource: document.txt (Owner: alice)

Test 3: Alice (owner) accessing her document...
  ✓ Alice can read document.txt - ACCESS GRANTED

[... more test results ...]

========================================
    ALL TEST CASES COMPLETED
========================================
```

## 🧹 Cleanup

Remove all generated files:
```bash
make clean
```

This removes:
- Compiled binary (`access_matrix`)
- Access matrix data file (`access_matrix.dat`)
- Log file (`access_log.txt`)

## 📝 Implementation Details

### Key Functions

- `init_system()`: Initialize system with default admin
- `load_matrix()`: Load encrypted access matrix from file
- `save_matrix()`: Save and encrypt access matrix to file
- `log_access()`: Log events to audit file
- `has_permission()`: Check if user has required permission
- `grant_permission()`: Delegate permissions (owner only)
- `revoke_permission()`: Remove permissions (owner/admin only)
- `check_access()`: Verify and log access attempts
- `simulate_test_cases()`: Run automated test suite

### Design Principles

1. **Principle of Least Privilege**: Users have minimal permissions by default
2. **Need-to-Know Basis**: Access granted only when necessary
3. **Separation of Duties**: Different roles have different capabilities
4. **Accountability**: All actions are logged and auditable
5. **Fail-Safe Defaults**: Access denied unless explicitly granted

## 🤝 Contributing

This is an educational implementation of Lampson's Access Control Matrix. Feel free to extend it with:
- Concurrent access handling with mutexes
- Group-based permissions
- More sophisticated encryption
- Network-based access control
- GUI interface

## 📄 License

This project is for educational purposes.

## 👤 Author

Created as part of MTech Operating System Security coursework.

## 📚 References

- Butler W. Lampson, "Protection", *ACM Operating Systems Review*, 1974
- Access Control Matrix Model
- Role-Based Access Control (RBAC)

## ⚠️ Important Notes

1. **Default Admin**: The system creates a default admin user on first run (username: `admin`)
2. **Owner Rights**: Only resource owners and admins can grant/revoke permissions
3. **Role Hierarchy**: Admin > User > Guest
4. **Persistence**: All changes are automatically saved to disk
5. **Encryption**: The matrix file uses simple XOR encryption (for demonstration purposes)
6. **Logging**: All access attempts are logged for audit purposes
7. **Immediate Effect**: Revocations take effect immediately

## 🐛 Troubleshooting

### Compilation Errors
```bash
# If you get compilation errors, ensure you have GCC installed
gcc --version

# Install GCC if needed (macOS)
xcode-select --install

# Install GCC if needed (Ubuntu/Debian)
sudo apt-get install build-essential
```

### File Permission Issues
```bash
# If you can't create log files, check permissions
chmod +w .

# If you can't run the program
chmod +x access_matrix
```

### Clean Start
```bash
# To start fresh, remove all data files
make clean
./access_matrix
```

## 📞 Support

For questions or issues with this implementation, please refer to the course materials or contact your instructor.

---

**Happy Access Control Management!** 🔐
