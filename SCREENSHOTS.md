# Screenshots and Examples

This document contains example outputs and demonstrations of the Lampson's Access Matrix implementation.

## Table of Contents
1. [Program Startup](#program-startup)
2. [Main Menu](#main-menu)
3. [Access Verification Examples](#access-verification-examples)
4. [Permission Granting](#permission-granting)
5. [Permission Revocation](#permission-revocation)
6. [Access Matrix View](#access-matrix-view)
7. [Test Scenarios](#test-scenarios)
8. [Audit Log](#audit-log)

## Program Startup

When you first run the program, it initializes with sample data:

```
Loading access matrix...
System initialized with sample users and resources
```

## Main Menu

The main menu provides access to all features:

```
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

## View Users (Option 5)

```
=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     
```

## View Resources (Option 6)

```
=== Active Resources ===
ID    Name                 Owner               
----------------------------------------
1     Document1.txt        Bob_Owner           
2     Database.db          Alice_Admin         
3     Config.cfg           Bob_Owner           
```

## Access Verification Examples

### Example 1: Authorized Access (Owner accessing their resource)

```
Choice: 1

=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     

Enter User ID: 2

=== Active Resources ===
ID    Name                 Owner               
----------------------------------------
1     Document1.txt        Bob_Owner           
2     Database.db          Alice_Admin         
3     Config.cfg           Bob_Owner           

Enter Resource ID: 1

Select Operation:
1. READ
2. WRITE
3. EXECUTE
Choice: 1

✓ Access Granted: READ operation on 'Document1.txt' by Bob_Owner
```

### Example 2: Unauthorized Access (Guest trying to access protected resource)

```
Choice: 1

Enter User ID: 4
Enter Resource ID: 1

Select Operation:
1. READ
2. WRITE
3. EXECUTE
Choice: 2

✗ Access Denied: Dave_Guest does not have WRITE permission for 'Document1.txt'
```

## Permission Granting

### Example: Owner grants READ permission to another user

```
Choice: 2

=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     

Enter Granter User ID: 2
Enter Grantee User ID: 3

=== Active Resources ===
ID    Name                 Owner               
----------------------------------------
1     Document1.txt        Bob_Owner           
2     Database.db          Alice_Admin         
3     Config.cfg           Bob_Owner           

Enter Resource ID: 1

Select Permission to Grant:
1. READ
2. WRITE
3. EXECUTE
Choice: 1

✓ Permission granted successfully
```

### Example: Unauthorized grant attempt

```
Choice: 2

Enter Granter User ID: 3
Enter Grantee User ID: 4
Enter Resource ID: 2

Select Permission to Grant:
1. READ
2. WRITE
3. EXECUTE
Choice: 1

✗ Permission denied: Only resource owner or admin can grant access
```

## Permission Revocation

### Example: Owner revokes permission

```
Choice: 3

=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     

Enter Revoker User ID: 2
Enter Target User ID: 3

=== Active Resources ===
ID    Name                 Owner               
----------------------------------------
1     Document1.txt        Bob_Owner           
2     Database.db          Alice_Admin         
3     Config.cfg           Bob_Owner           

Enter Resource ID: 1

Select Permission to Revoke:
1. READ
2. WRITE
3. EXECUTE
Choice: 1

✓ Permission revoked successfully
```

## Access Matrix View

```
Choice: 4

=== Access Matrix ===
User ID    User Name            Resource             Rights                        
--------------------------------------------------------------------------------
1          Alice_Admin          Database.db          OWNER READ WRITE EXECUTE      
2          Bob_Owner            Document1.txt        OWNER READ WRITE EXECUTE      
2          Bob_Owner            Config.cfg           OWNER READ WRITE EXECUTE      
3          Charlie_User         Document1.txt        READ                          
```

## Test Scenarios

Running the automated test scenarios (Option 9):

```
Choice: 9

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

## Audit Log

Example audit log entries (Option 10):

```
[2025-11-01 14:23:45] System started
[2025-11-01 14:23:45] User added: ID=1, Name=Alice_Admin, Role=Admin
[2025-11-01 14:23:45] User added: ID=2, Name=Bob_Owner, Role=User
[2025-11-01 14:23:45] User added: ID=3, Name=Charlie_User, Role=User
[2025-11-01 14:23:45] User added: ID=4, Name=Dave_Guest, Role=Guest
[2025-11-01 14:23:45] Resource added: ID=1, Name=Document1.txt, Owner=Bob_Owner
[2025-11-01 14:23:45] Resource added: ID=2, Name=Database.db, Owner=Alice_Admin
[2025-11-01 14:23:45] Resource added: ID=3, Name=Config.cfg, Owner=Bob_Owner
[2025-11-01 14:24:12] ACCESS GRANTED: User=Bob_Owner (ID=2), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 14:24:35] ACCESS DENIED: User=Dave_Guest (ID=4), Operation=WRITE, Resource=Document1.txt (ID=1)
[2025-11-01 14:25:01] PERMISSION GRANTED: Bob_Owner granted READ to Charlie_User for resource Document1.txt
[2025-11-01 14:25:18] ACCESS GRANTED: User=Charlie_User (ID=3), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 14:25:42] PERMISSION DENIED: Charlie_User attempted to grant access to resource Database.db (not owner)
[2025-11-01 14:26:05] PERMISSION REVOKED: Bob_Owner revoked READ from Charlie_User for resource Document1.txt
[2025-11-01 14:26:23] ACCESS DENIED: User=Charlie_User (ID=3), Operation=READ, Resource=Document1.txt (ID=1)
[2025-11-01 14:26:50] PERMISSION GRANTED: Alice_Admin granted WRITE to Charlie_User for resource Database.db
[2025-11-01 14:27:08] ACCESS GRANTED: User=Charlie_User (ID=3), Operation=WRITE, Resource=Database.db (ID=2)
[2025-11-01 14:30:15] Access matrix saved and encrypted
[2025-11-01 14:30:15] System shutdown
```

## Adding New Users

```
Choice: 7

Enter user name: Emma_Developer
Select role:
1. Admin
2. User
3. Guest
Choice: 2
User added successfully
```

## Adding New Resources

```
Choice: 8

=== Active Users ===
ID    Name                 Role      
----------------------------------------
1     Alice_Admin          Admin     
2     Bob_Owner            User      
3     Charlie_User         User      
4     Dave_Guest           Guest     
5     Emma_Developer       User      

Enter resource name: Project.cpp
Enter owner user ID: 5
Resource added successfully
```

## Security Features Demonstrated

### 1. Ownership Protection
- Only resource owners can grant/revoke permissions
- Owners cannot delegate ownership itself

### 2. Admin Override
- Admins can grant/revoke permissions on any resource
- Admins have full access to all resources

### 3. Role-Based Restrictions
- Guests have minimal access by default
- Regular users limited to assigned resources
- Admins have override capabilities

### 4. Audit Trail
- All operations logged with timestamp
- Success and failure both recorded
- Comprehensive security audit capability

### 5. Immediate Effect
- Permission changes take effect immediately
- No caching or delayed updates
- Consistent security state

## Exit and Persistence

When exiting the program:

```
Choice: 0

Saving and exiting...
Goodbye!
```

The access matrix is encrypted and saved. On next run, all users, resources, and permissions are restored:

```
$ ./access_matrix
Loading access matrix...
```

All previous state is maintained across program executions.

## File Artifacts

After running the program, you'll find:

1. **access_matrix.dat** - Encrypted binary file containing all state
2. **access_log.txt** - Human-readable audit log
3. **access_matrix** - The executable program

These files persist across runs, maintaining system state and audit history.

