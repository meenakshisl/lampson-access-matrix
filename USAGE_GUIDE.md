# Lampson's Access Matrix - Complete Usage Guide with Screenshots

## Table of Contents
1. [Installation](#installation)
2. [First Run](#first-run)
3. [Main Menu](#main-menu)
4. [Feature Demonstrations](#feature-demonstrations)
5. [Test Scenarios](#test-scenarios)
6. [Audit Log Examples](#audit-log-examples)

---

## Installation

### Step 1: Navigate to the project directory
```bash
cd /Users/msreekumar/MTech/OSS/lampson-access-matrix
```

### Step 2: Build the program
```bash
make
```

**Expected Output:**
```
gcc -Wall -Wextra -pthread -std=c11 -o access_matrix access_matrix.c
Build successful! Run with: ./access_matrix
```

### Step 3: Run the program
```bash
./access_matrix
```

---

## First Run

When you run the program for the first time, it automatically initializes with sample data:

```
Loading access matrix...
System initialized with sample users and resources

╔════════════════════════════════════════════════╗
║    Lampson's Access Matrix Control System     ║
╚════════════════════════════════════════════════╝

1.  Verify and Execute Access
2.  Grant Permission
3.  Revoke Permission
4.  View Access Matrix
5.  View Users
6.  View Resources
7.  Add New User
8.  Add New Resource
9.  Run Test Scenarios
10. View Access Log
0.  Exit

Choice:
```

---

## Main Menu

The system provides 10 main operations plus an exit option:

| Option | Feature | Description |
|--------|---------|-------------|
| 1 | Verify and Execute Access | Test if a user can perform an operation |
| 2 | Grant Permission | Owner/Admin grants rights to users |
| 3 | Revoke Permission | Owner/Admin revokes rights from users |
| 4 | View Access Matrix | Display all current permissions |
| 5 | View Users | List all active users and their roles |
| 6 | View Resources | List all resources and their owners |
| 7 | Add New User | Create a new user with specified role |
| 8 | Add New Resource | Create a new resource with owner |
| 9 | Run Test Scenarios | Execute comprehensive automated tests |
| 10 | View Access Log | Display complete audit trail |
| 0 | Exit | Save and exit the program |

---

## Feature Demonstrations

### 1. View Users (Option 5)

**Input:**
```
Choice: 5
```

**Output:**
```
=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     
```

**Description:**
- Alice_Admin: Administrator with full control
- Bob_Owner: Regular user who owns resources
- Charlie_User: Regular user with assigned permissions
- Dave_Guest: Guest with minimal access

---

### 2. View Resources (Option 6)

**Input:**
```
Choice: 6
```

**Output:**
```
=== Active Resources ===
ID    Name                 Owner               
----------------------------------------
1     Document1.txt        Bob_Owner           
2     Database.db          Alice_Admin         
3     Config.cfg           Bob_Owner           
```

**Description:**
- Document1.txt: Owned by Bob_Owner
- Database.db: Owned by Alice_Admin (Admin)
- Config.cfg: Owned by Bob_Owner

---

### 3. View Access Matrix (Option 4)

**Input:**
```
Choice: 4
```

**Output:**
```
=== Access Matrix ===
User ID    User Name            Resource             Rights                        
--------------------------------------------------------------------------------
2          Bob_Owner            Document1.txt        OWNER READ WRITE EXECUTE      
1          Alice_Admin          Database.db          OWNER READ WRITE EXECUTE      
2          Bob_Owner            Config.cfg           OWNER READ WRITE EXECUTE      
3          Charlie_User         Database.db          WRITE                         
```

**Description:**
- Shows all permissions in the system
- Owners have full rights (OWNER READ WRITE EXECUTE)
- Charlie_User has WRITE permission on Database.db (granted by admin)

---

### 4. Verify and Execute Access (Option 1)

#### Example 4a: Authorized Access

**Input:**
```
Choice: 1
Enter User ID: 2
Enter Resource ID: 1
Select Operation:
1. READ
2. WRITE
3. EXECUTE
Choice: 1
```

**Output:**
```
✓ Access Granted: READ operation on 'Document1.txt' by Bob_Owner
```

**Description:**
- Bob_Owner is the owner of Document1.txt
- Has READ permission
- Access is granted and logged

#### Example 4b: Unauthorized Access

**Input:**
```
Choice: 1
Enter User ID: 4
Enter Resource ID: 1
Select Operation:
1. READ
2. WRITE
3. EXECUTE
Choice: 2
```

**Output:**
```
✗ Access Denied: Dave_Guest does not have WRITE permission for 'Document1.txt'
```

**Description:**
- Dave_Guest is not authorized
- Does not have WRITE permission
- Access is denied and logged

---

### 5. Grant Permission (Option 2)

#### Example 5a: Successful Grant by Owner

**Input:**
```
Choice: 2
Enter Granter User ID: 2
Enter Grantee User ID: 3
Enter Resource ID: 1
Select Permission to Grant:
1. READ
2. WRITE
3. EXECUTE
Choice: 1
```

**Output:**
```
✓ Permission granted successfully
```

**Description:**
- Bob_Owner (owner of Document1.txt) grants READ permission
- Charlie_User receives READ access
- Transaction logged in audit trail

#### Example 5b: Failed Grant (Not Owner)

**Input:**
```
Choice: 2
Enter Granter User ID: 3
Enter Grantee User ID: 4
Enter Resource ID: 2
Choice: 1
```

**Output:**
```
✗ Permission denied: Only resource owner or admin can grant access
```

**Description:**
- Charlie_User attempts to grant permission
- Not the owner of Database.db
- Request denied and logged

---

### 6. Revoke Permission (Option 3)

**Input:**
```
Choice: 3
Enter Revoker User ID: 2
Enter Target User ID: 3
Enter Resource ID: 1
Select Permission to Revoke:
1. READ
2. WRITE
3. EXECUTE
Choice: 1
```

**Output:**
```
✓ Permission revoked successfully
```

**Description:**
- Bob_Owner revokes Charlie_User's READ permission
- Revocation takes immediate effect
- Charlie_User can no longer read Document1.txt
- Action logged in audit trail

---

### 7. Add New User (Option 7)

**Input:**
```
Choice: 7
Enter user name: Emma_Developer
Select role:
1. Admin
2. User
3. Guest
Choice: 2
```

**Output:**
```
User added successfully
```

**Description:**
- New user "Emma_Developer" created with User role
- Can be assigned permissions by resource owners
- Changes saved to encrypted file

---

### 8. Add New Resource (Option 8)

**Input:**
```
Choice: 8
Enter resource name: Project.cpp
Enter owner user ID: 2
```

**Output:**
```
Resource added successfully
```

**Description:**
- New resource "Project.cpp" created
- Bob_Owner (ID=2) is the owner
- Owner automatically gets full rights (OWNER READ WRITE EXECUTE)
- Changes saved to encrypted file

---

## Test Scenarios

### Running Automated Tests (Option 9)

**Input:**
```
Choice: 9
```

**Complete Output:**

```
=== Running Test Scenarios ===

Test 1: Authorized access by owner

✓ Access Granted: READ operation on 'Document1.txt' by Bob_Owner

Test 2: Unauthorized access by guest

✗ Access Denied: Dave_Guest does not have WRITE permission for 'Document1.txt'

Test 3: Owner grants permission to regular user

✓ Permission granted successfully

Test 4: Regular user attempts authorized access after grant

✓ Access Granted: READ operation on 'Document1.txt' by Charlie_User

Test 5: Regular user attempts to grant permission (should fail)

✗ Permission denied: Only resource owner or admin can grant access

Test 6: Owner revokes permission from user

✓ Permission revoked successfully

Test 7: User attempts access after revocation (should fail)

✗ Access Denied: Charlie_User does not have READ permission for 'Document1.txt'

Test 8: Admin overrides and grants permission

✓ Permission granted successfully

Test 9: User accesses resource after admin grant

✓ Access Granted: WRITE operation on 'Database.db' by Charlie_User

=== Test Scenarios Complete ===
```

### Test Scenario Explanations

| Test # | Scenario | Expected Result | Description |
|--------|----------|----------------|-------------|
| 1 | Owner accesses own resource | ✓ Success | Owners have full access to their resources |
| 2 | Guest tries unauthorized access | ✗ Denied | Guests don't have permissions by default |
| 3 | Owner grants permission | ✓ Success | Owners can delegate their rights |
| 4 | User accesses with grant | ✓ Success | Granted permissions work correctly |
| 5 | Non-owner tries to grant | ✗ Denied | Only owners can grant permissions |
| 6 | Owner revokes permission | ✓ Success | Owners can revoke granted permissions |
| 7 | Access after revocation | ✗ Denied | Revocation takes immediate effect |
| 8 | Admin override | ✓ Success | Admins can grant any permission |
| 9 | Access with admin grant | ✓ Success | Admin-granted permissions work |

---

## Audit Log Examples

### Viewing the Audit Log (Option 10)

The system maintains a comprehensive audit log of all operations.

**Complete Audit Log Example:**

```
[2025-11-01 16:31:03] User added: ID=1, Name=Alice_Admin, Role=Admin
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] User added: ID=2, Name=Bob_Owner, Role=User
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] User added: ID=3, Name=Charlie_User, Role=User
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] User added: ID=4, Name=Dave_Guest, Role=Guest
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] Resource added: ID=1, Name=Document1.txt, Owner=Bob_Owner
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] Resource added: ID=2, Name=Database.db, Owner=Alice_Admin
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] Resource added: ID=3, Name=Config.cfg, Owner=Bob_Owner
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] System started
[2025-11-01 16:31:03] ACCESS GRANTED: User=Bob_Owner (ID=2), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 16:31:03] ACCESS DENIED: User=Dave_Guest (ID=4), Operation=WRITE, Resource=Document1.txt (ID=1)
[2025-11-01 16:31:03] PERMISSION GRANTED: Bob_Owner granted READ  to Charlie_User for resource Document1.txt
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] ACCESS GRANTED: User=Charlie_User (ID=3), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 16:31:03] PERMISSION DENIED: Charlie_User attempted to grant access to resource Document1.txt (not owner)
[2025-11-01 16:31:03] PERMISSION REVOKED: Bob_Owner revoked READ  from Charlie_User for resource Document1.txt
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] ACCESS DENIED: User=Charlie_User (ID=3), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 16:31:03] PERMISSION GRANTED: Alice_Admin granted WRITE  to Charlie_User for resource Database.db
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] ACCESS GRANTED: User=Charlie_User (ID=3), Operation=WRITE, Resource=Database.db (ID=2)
[2025-11-01 16:31:03] Access matrix saved and encrypted
[2025-11-01 16:31:03] System shutdown
```

### Audit Log Entry Types

| Entry Type | Example | Purpose |
|------------|---------|---------|
| User Management | `User added: ID=1, Name=Alice_Admin, Role=Admin` | Track user creation |
| Resource Management | `Resource added: ID=1, Name=Document1.txt, Owner=Bob_Owner` | Track resource creation |
| Access Grant | `ACCESS GRANTED: User=Bob_Owner (ID=2), Operation=READ, Resource=Document1.txt (ID=1)` | Log successful access |
| Access Denial | `ACCESS DENIED: User=Dave_Guest (ID=4), Operation=WRITE, Resource=Document1.txt (ID=1)` | Log failed access attempts |
| Permission Grant | `PERMISSION GRANTED: Bob_Owner granted READ to Charlie_User for resource Document1.txt` | Track permission delegation |
| Permission Denial | `PERMISSION DENIED: Charlie_User attempted to grant access to resource Document1.txt (not owner)` | Log unauthorized grant attempts |
| Permission Revoke | `PERMISSION REVOKED: Bob_Owner revoked READ from Charlie_User for resource Document1.txt` | Track permission revocation |
| System Events | `System started` / `System shutdown` | Track system lifecycle |
| Persistence | `Access matrix saved and encrypted` | Track data persistence |

---

## Exit and Persistence

### Exiting the Program

**Input:**
```
Choice: 0
```

**Output:**
```
Saving and exiting...
Goodbye!
```

**What Happens:**
1. Access matrix saved to `access_matrix.dat` (encrypted)
2. All user data, resources, and permissions preserved
3. Audit log remains in `access_log.txt`
4. Program exits gracefully

### Next Run

On the next execution, the system automatically loads the saved state:

```bash
./access_matrix
```

**Output:**
```
Loading access matrix...

╔════════════════════════════════════════════════╗
║    Lampson's Access Matrix Control System     ║
╚════════════════════════════════════════════════╝
```

All users, resources, and permissions are restored from the encrypted file.

---

## Generated Files

After running the program, the following files are created:

1. **access_matrix.dat**
   - Encrypted binary file
   - Contains all users, resources, and permissions
   - Persists across program runs
   - Protected with XOR encryption

2. **access_log.txt**
   - Human-readable text file
   - Complete audit trail
   - Append-only for security
   - Contains timestamps for all events

3. **access_matrix** (executable)
   - The compiled program
   - Generated by `make`

---

## Security Features Demonstrated

### 1. Access Control
- ✓ Owner-based permissions
- ✓ Role-based access (Admin/User/Guest)
- ✓ Operation-level granularity (READ/WRITE/EXECUTE)

### 2. Audit Logging
- ✓ All operations logged with timestamp
- ✓ Success and failure both recorded
- ✓ User, resource, and operation details captured

### 3. Permission Management
- ✓ Dynamic grant/revoke
- ✓ Immediate effect
- ✓ Owner-only delegation
- ✓ Admin override capability

### 4. Data Persistence
- ✓ Encrypted storage
- ✓ Automatic save on changes
- ✓ State restoration on startup

### 5. Concurrency Safety
- ✓ Mutex-protected operations
- ✓ Thread-safe access matrix
- ✓ Race condition prevention

---

## Quick Reference Commands

```bash
# Build the program
make

# Run the program
./access_matrix

# View audit log
cat access_log.txt

# Clean everything
make clean

# Clean only data files
make clean-data

# Run automated demo
./demo_script.sh
```

---

## Troubleshooting

### Program won't compile
```bash
# Check GCC version
gcc --version

# Install build tools if needed
# macOS: xcode-select --install
# Linux: sudo apt-get install build-essential
```

### Can't load matrix file
```bash
# Remove corrupted file
rm access_matrix.dat

# Program will reinitialize on next run
./access_matrix
```

### View log file
```bash
# View entire log
cat access_log.txt

# View last 20 lines
tail -20 access_log.txt

# Search for specific user
grep "Bob_Owner" access_log.txt
```

---

## Summary

This implementation successfully demonstrates all requirements of Lampson's Access Matrix:

✅ Access control verification with comprehensive logging  
✅ Owner-only permission delegation  
✅ Dynamic permission revocation  
✅ Role-based access control (Admin/User/Guest)  
✅ Encrypted matrix persistence  
✅ Complete security audit trail  
✅ Thread-safe concurrent operations  
✅ Interactive CLI interface  
✅ Comprehensive test scenarios  

The system is ready for demonstration and testing in your Operating Systems Security coursework.

