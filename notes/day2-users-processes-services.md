# DAY 2 — USERS, PROCESSES, SERVICES & LOGS

## WHAT THIS DAY IS REALLY ABOUT

Day 1 taught us how to interact with Linux.

Day 2 teaches us how Linux behaves internally.

When you log into a Linux machine, many things are already happening behind the scenes.

Users are logged in.

Processes are running.

Services are active.

Logs are constantly being generated.

A DevOps engineer must understand all of these because most troubleshooting starts here.

When a production server fails, the first questions are usually:

* Which user is running the application?
* Is the process running?
* Is the service active?
* What do the logs say?

This lesson introduces the foundation needed to answer those questions.

---

# USERS IN LINUX

Linux is a multi-user operating system.

This means multiple users can use the same machine while maintaining separate permissions and access levels.

Examples:

* system administrators
* developers
* application accounts
* service accounts

Every action in Linux happens under a user account.

---

# WHOAMI

```bash
whoami
```

Displays the currently logged-in user.

Example:

```text
theresadev
```

### Why It Matters

When troubleshooting permissions or access issues, the first thing to verify is the user currently running commands.

---

# ID

```bash
id
```

Displays:

* User ID (UID)
* Group ID (GID)
* Groups the user belongs to

Example:

```text
uid=1000(theresadev)
gid=1000(theresadev)
```

### Why It Matters

Linux permissions depend heavily on users and groups.

The id command helps identify what level of access a user has.

---

# SUDO

```bash
sudo apt update
```

sudo means:

Super User Do

It temporarily gives administrative privileges.

### Why Linux Uses sudo

Linux protects critical parts of the operating system.

Without sudo, normal users cannot:

* install software
* modify system files
* manage services

This prevents accidental damage.

---

# ADDUSER

```bash
sudo adduser devopsuser
```

Creates a new Linux user.

During creation Linux requests:

* password
* full name
* account information

### Why It Matters

In companies, every engineer should have a separate account.

This improves:

* security
* auditing
* accountability

---

# PROCESSES

A process is a running program.

Examples:

* Google Chrome
* Docker
* Nginx
* SSH
* VS Code

Every process receives a unique Process ID (PID).

Linux constantly manages hundreds of processes simultaneously.

---

# PS AUX

```bash
ps aux
```

Displays all running processes.

Breakdown:

| Part | Meaning                      |
| ---- | ---------------------------- |
| ps   | process status               |
| a    | all users                    |
| u    | user-oriented format         |
| x    | include background processes |

---

## What You See

The output includes:

* user
* PID
* CPU usage
* memory usage
* command name

This command is one of the most important troubleshooting tools in Linux.

---

# TOP

```bash
top
```

Displays processes in real time.

Think of it as:

Task Manager for Linux.

Shows:

* CPU usage
* RAM usage
* active processes
* system load

### Why It Matters

When a server becomes slow:

top is often one of the first commands engineers run.

---

# PIPES ( | )

One of Linux's most powerful features.

Example:

```bash
ps aux | grep ssh
```

The pipe:

```text
|
```

takes output from one command and sends it into another.

Flow:

```text
ps aux
     ↓
grep ssh
```

Result:

Only SSH-related processes are displayed.

---

# GREP

```bash
grep ssh
```

Searches text.

Think of grep as Linux's search engine.

Used constantly for:

* logs
* configuration files
* process filtering

---

# KILL

```bash
kill 1234
```

Stops a process.

Where:

```text
1234
```

is the Process ID.

### Why It Matters

Sometimes applications become stuck or unresponsive.

Engineers may need to manually terminate them.

---

# SERVICES

Some processes run continuously in the background.

These are called services.

Examples:

* SSH
* Docker
* Nginx
* Apache

Services are managed using:

```text
systemd
```

and

```text
systemctl
```

---

# SYSTEMCTL STATUS

```bash
systemctl status ssh
```

Displays:

* service status
* uptime
* logs
* process information

### Common Statuses

```text
active
inactive
failed
```

---

# START A SERVICE

```bash
sudo systemctl start ssh
```

Starts a service immediately.

---

# STOP A SERVICE

```bash
sudo systemctl stop ssh
```

Stops the service.

---

# RESTART A SERVICE

```bash
sudo systemctl restart ssh
```

Commonly used after configuration changes.

---

# ENABLE A SERVICE

```bash
sudo systemctl enable ssh
```

Ensures the service starts automatically when the server boots.

Very important in production environments.

---

# LOGS

Logs are records of system events.

Think of them as a server's diary.

Logs record:

* errors
* warnings
* connections
* service failures
* login attempts

---

# LOG DIRECTORY

```bash
cd /var/log
```

Main Linux log storage location.

Many troubleshooting sessions begin here.

---

# VIEW LOG FILES

```bash
ls /var/log
```

Displays available logs.

---

# SEARCH LOGS

```bash
grep ssh /var/log/syslog
```

Searches for SSH-related events.

Very useful during troubleshooting.

---

# WHY DAY 2 MATTERS FOR DEVOPS

Every cloud server you manage later will involve:

* users
* permissions
* processes
* services
* logs

Whether you're using:

* AWS
* Azure
* Docker
* Kubernetes

you're still managing Linux underneath.

Cloud engineering is often just Linux at scale.

---

# COMMANDS PRACTICED

```bash
whoami
id
sudo apt update
sudo adduser devopsuser
ps aux
top
ps aux | grep ssh
kill PID
systemctl status ssh
systemctl restart ssh
systemctl enable ssh
cd /var/log
ls /var/log
grep ssh /var/log/syslog
```

---

# KEY TAKEAWAYS

* Linux is designed for multiple users.
* Every running application becomes a process.
* Services are long-running background processes.
* Logs are essential for troubleshooting.
* Understanding services and processes is a core DevOps skill.

---

# SCREENSHOTS TAKEN

* whoami output
* id output
* ps aux output
* top command running
* systemctl status ssh
* /var/log directory
* grep ssh results

---

# SUMMARY

Today focused on understanding how Linux manages users, processes, services, and logs.

These concepts are foundational for system administration, troubleshooting, cloud engineering, and DevOps operations.

The ability to identify users, monitor processes, manage services, and investigate logs is critical for maintaining reliable infrastructure.
