# Lampson's Access Matrix Implementation - Documentation

## Overview

This program implements Lampson's Access Matrix model for access control, featuring role-based access control (RBAC), dynamic permission management, audit logging, and encrypted persistence.

## Features Implemented

### 1. Core Access Matrix
- **Users (Subjects)**: Can have different roles (Admin, User, Guest)
- **Resources (Objects)**: Files, databases, configurations owned by users
- **Access Rights**: READ, WRITE, EXECUTE, OWNER
- **Access Matrix**: Maps users to resources with specific permissions

### 2. Access Control Verification
- Verifies user permissions before allowing operationș


- [Lampson's Access Matrix Implementation - Documentation](#lampsons-access-matrix-implementation---documentation)
  - [Overview](#overview)
  - [Features Implemented](#features-implemented)
    - [1. Core Access Matrix](#1-core-access-matrix)
    - [2. Access Control Verification](#2-access-control-verification)
    - [3. Permission Delegation (Owner-Only)](#3-permission-delegation-owner-only)
    - [4. Permission Revocation](#4-permission-revocation)
    - [5. Role-Based Access Control (RBAC)](#5-role-based-access-control-rbac)
    - [6. Matrix Persistence](#6-matrix-persistence)
    - [7. Security Logging and Auditing](#7-security-logging-and-auditing)
    - [8. Concurrency Handling](#8-concurrency-handling)
    - [9. Command-Line Interface](#9-command-line-interface)
  - [Compilation and Execution](#compilation-and-execution)
    - [Prerequisites](#prerequisites)
    - [Build Instructions](#build-instructions)
    - [Clean Up](#clean-up)
  - [Usage Guide](#usage-guide)
    - [Initial Setup](#initial-setup)
    - [Menu Options](#menu-options)
      - [1. Verify and Execute Access](#1-verify-and-execute-access)
      - [2. Grant Permission](#2-grant-permission)
      - [3. Revoke Permission](#3-revoke-permission)
      - [4. View Access Matrix](#4-view-access-matrix)
      - [5. View Users](#5-view-users)
      - [6. View Resources](#6-view-resources)
      - [7. Add New User](#7-add-new-user)
      - [8. Add New Resource](#8-add-new-resource)
      - [9. Run Test Scenarios](#9-run-test-scenarios)
      - [10. View Access Log](#10-view-access-log)
  - [Security Features](#security-features)
    - [Encryption](#encryption)
    - [Audit Logging](#audit-logging)
    - [Role-Based Security](#role-based-security)
    - [Input Validation](#input-validation)
  - [Test Scenarios](#test-scenarios)
  - [File Structure](#file-structure)
  - [Design Decisions](#design-decisions)
    - [Data Structures](#data-structures)
    - [Concurrency](#concurrency)
    - [Persistence](#persistence)
    - [Logging](#logging)
  - [Limitations and Future Enhancements](#limitations-and-future-enhancements)
    - [Current Limitations](#current-limitations)
    - [Potential Enhancements](#potential-enhancements)
  - [Security Best Practices](#security-best-practices)
  - [Troubleshooting](#troubleshooting)
    - [Program won't compile](#program-wont-compile)
    - [Can't load matrix file](#cant-load-matrix-file)
    - [Permission denied errors](#permission-denied-errors)
    - [Log file too large](#log-file-too-large)
  - [References](#references)
  - [Author](#author)
  - [License](#license)

<!-- /code_chunk_output -->


- Logs all access attempts (successful and failed)
- Log includes:
  - Timestamp
  - User ID and name
  - Requested operation
  - Target resource
  - Access decision (granted/denied)

### 3. Permission Delegation (Owner-Only)
- Resource owners can grant permissions to other users
- Owners cannot delegate ownership itself
- Users cannot grant permissions they don't possess
- All delegations are logged with full audit trail

### 4. Permission Revocation
- Owners and admins can revoke permissions
- Revocation takes immediate effect
- All revocations are logged
- Revoked users are denied access on next attempt

### 5. Role-Based Access Control (RBAC)
- **Admin**: Full control over all resources, can override any permission
- **User**: Can access assigned resources based on permissions
- **Guest**: Minimal or no access by default

### 6. Matrix Persistence
- Access matrix is saved to encrypted file (`access_matrix.dat`)
- XOR encryption protects data from tampering
- Matrix loads on startup
- Automatic save after any modification

### 7. Security Logging and Auditing
- All events logged to `access_log.txt`
- Includes timestamps for all operations
- Tracks:
  - User additions
  - Resource creations
  - Permission grants/revocations
  - Access attempts (allowed/denied)
  - System start/shutdown

### 8. Concurrency Handling
- Mutex locks prevent race conditions
- Thread-safe access to access matrix
- Safe concurrent permission modifications

### 9. Command-Line Interface
- Interactive menu system
- Easy-to-use operations:
  - Verify and execute access
  - Grant/revoke permissions
  - View access matrix
  - Manage users and resources
  - Run automated test scenarios
  - View audit logs

## Compilation and Execution

### Prerequisites
- GCC compiler with pthread support
- Standard C libraries
- Unix-like environment (Linux, macOS)

### Build Instructions

```bash
# Compile the program
make

# Or compile manually
gcc -Wall -Wextra -pthread -std=c11 -o access_matrix access_matrix.c

# Run the program
./access_matrix

# Or use make
make run
```

### Clean Up

```bash
# Remove all generated files
make clean

# Remove only executable
make clean-exe

# Remove only data files
make clean-data
```

## Usage Guide

### Initial Setup

On first run, the system automatically creates:
- 4 sample users:
  - Alice_Admin (Admin)
  - Bob_Owner (User)
  - Charlie_User (User)
  - Dave_Guest (Guest)

- 3 sample resources:
  - Document1.txt (owned by Bob)
  - Database.db (owned by Alice)
  - Config.cfg (owned by Bob)

### Menu Options

#### 1. Verify and Execute Access
Tests if a user can perform an operation on a resource.

**Steps:**
1. Select user from the list
2. Select resource
3. Choose operation (READ/WRITE/EXECUTE)
4. System checks permission and logs the attempt

**Example:**
```
User: Bob_Owner (ID=2)
Resource: Document1.txt (ID=1)
Operation: READ
Result: ✓ Access Granted
```

#### 2. Grant Permission
Allows resource owners to grant permissions to other users.

**Steps:**
1. Enter granter's user ID (must be owner or admin)
2. Enter grantee's user ID
3. Select resource
4. Choose permission to grant

**Example:**
```
Granter: Bob_Owner (ID=2) - Owner of Document1.txt
Grantee: Charlie_User (ID=3)
Resource: Document1.txt (ID=1)
Permission: READ
Result: ✓ Permission granted successfully
```

#### 3. Revoke Permission
Allows owners/admins to revoke permissions.

**Steps:**
1. Enter revoker's user ID (must be owner or admin)
2. Enter target user ID
3. Select resource
4. Choose permission to revoke

#### 4. View Access Matrix
Displays current access rights for all users and resources.

**Output:**
```
User ID    User Name            Resource             Rights
--------------------------------------------------------------------------------
1          Alice_Admin          Database.db          OWNER READ WRITE EXECUTE
2          Bob_Owner            Document1.txt        OWNER READ WRITE EXECUTE
3          Charlie_User         Document1.txt        READ
```

#### 5. View Users
Lists all active users with their roles.

#### 6. View Resources
Lists all active resources with their owners.

#### 7. Add New User
Creates a new user with specified role.

#### 8. Add New Resource
Creates a new resource with specified owner.

#### 9. Run Test Scenarios
Executes comprehensive test suite demonstrating:
- Authorized access by owner
- Unauthorized access by guest
- Permission granting
- Permission revocation
- Admin override
- Access after revocation (denied)

#### 10. View Access Log
Displays the complete audit log.

## Security Features

### Encryption
- Access matrix file is encrypted using XOR cipher
- Prevents unauthorized modification of permissions
- Decrypted only in memory during operations

### Audit Logging
- All security events are logged
- Immutable log file
- Includes timestamps for forensic analysis

### Role-Based Security
- Admins have override capabilities
- Users restricted to assigned resources
- Guests have minimal access by default

### Input Validation
- Validates user and resource IDs
- Checks permission ownership
- Prevents privilege escalation

## Test Scenarios

The program includes 9 automated test scenarios:

1. **Test 1**: Owner accesses their own resource (SUCCESS)
2. **Test 2**: Guest tries to write to protected resource (DENIED)
3. **Test 3**: Owner grants READ permission to regular user
4. **Test 4**: User accesses resource with granted permission (SUCCESS)
5. **Test 5**: Regular user tries to grant permission (DENIED)
6. **Test 6**: Owner revokes permission from user
7. **Test 7**: User tries to access after revocation (DENIED)
8. **Test 8**: Admin overrides and grants permission
9. **Test 9**: User accesses with admin-granted permission (SUCCESS)

Run these with menu option 9.

## File Structure

```
lampson-access-matrix/
├── access_matrix.c          # Main program source
├── Makefile                 # Build automation
├── DOCUMENTATION.md         # This file
├── README.md                # Project overview
├── SCREENSHOTS.md           # Screenshots and examples
├── access_matrix.dat        # Encrypted access matrix (generated)
└── access_log.txt          # Audit log (generated)
```

## Design Decisions

### Data Structures
- **Array-based storage**: Efficient for small to medium datasets
- **Bitmask for rights**: Compact representation, easy bitwise operations
- **Separate structures**: Users, Resources, and Matrix entries for clarity

### Concurrency
- **Pthread mutex**: Protects shared access matrix
- **Lock granularity**: Single mutex for simplicity
- **Thread-safe operations**: All critical sections protected

### Persistence
- **Binary format**: Compact storage
- **Immediate save**: Updates saved after every modification
- **Encryption**: Simple XOR for demonstration (production should use AES)

### Logging
- **Append-only**: Preserves audit trail
- **Structured format**: Easy parsing
- **Timestamps**: ISO 8601 format

## Limitations and Future Enhancements

### Current Limitations
1. Maximum 50 users and 50 resources (easily adjustable)
2. Simple XOR encryption (not cryptographically secure)
3. No networking capabilities
4. Single-process model

### Potential Enhancements
1. **Stronger encryption**: AES-256 for production use
2. **Database backend**: PostgreSQL or SQLite for scalability
3. **Network API**: REST interface for distributed systems
4. **Fine-grained locking**: Per-resource locks for better concurrency
5. **ACL inheritance**: Hierarchical resource permissions
6. **Time-based access**: Temporary permissions with expiration
7. **Attribute-based access control (ABAC)**: More flexible policies
8. **Web interface**: GUI for easier management

## Security Best Practices

1. **Run with appropriate privileges**: Don't run as root
2. **Protect log files**: Set proper file permissions
3. **Regular backups**: Backup access_matrix.dat
4. **Monitor logs**: Regularly review access_log.txt
5. **Update regularly**: Keep system and dependencies updated

## Troubleshooting

### Program won't compile
- Ensure GCC is installed: `gcc --version`
- Check pthread support: `gcc -pthread test.c`
- Install build essentials if needed

### Can't load matrix file
- Delete corrupted file: `rm access_matrix.dat`
- Program will reinitialize on next run

### Permission denied errors
- Check file permissions: `ls -l access_matrix.dat`
- Ensure write access to current directory

### Log file too large
- Archive old logs: `mv access_log.txt access_log.txt.old`
- Program will create new log file

## References

- Butler W. Lampson, "Protection", Operating Systems Review, 8(1), January 1974
- Sandhu, R. S., & Samarati, P., "Access control: principle and practice", IEEE Communications Magazine, 1994

## Author

Created for Operating Systems Security coursework demonstrating Lampson's Access Matrix implementation with modern security features.

## License

This is educational software. Use and modify as needed for learning purposes.

