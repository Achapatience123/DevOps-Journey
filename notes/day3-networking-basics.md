# DAY 3 — LINUX NETWORKING FUNDAMENTALS

## WHAT THIS DAY IS REALLY ABOUT

Today is where Linux starts communicating with the outside world.

Everything in modern DevOps depends on networking.

When you open a website:

```text
www.google.com
```

networking happens.

When an application connects to a database:

networking happens.

When Docker containers communicate:

networking happens.

When Kubernetes pods talk to each other:

networking happens.

When CI/CD pipelines deploy code:

networking happens.

A huge percentage of production issues eventually come down to networking.

This lesson introduces the foundation.

---

# WHAT IS NETWORKING?

Networking is simply:

communication between devices.

Examples:

* laptop to website
* application to database
* server to server
* container to container

Without networking:

cloud computing would not exist.

---

# IP ADDRESSES

Every device connected to a network needs an address.

Think of an IP address as:

a house address for computers.

Without an address:

data would not know where to go.

Example:

```text
192.168.1.10
```

---

# VIEW YOUR IP ADDRESS

```bash
ip addr
```

Displays:

* network interfaces
* IP addresses
* interface status

---

# BREAKING DOWN THE COMMAND

```bash
ip
```

Linux networking utility.

```bash
addr
```

Shows address information.

Together:

```bash
ip addr
```

shows network configuration.

---

# NETWORK INTERFACES

A network interface allows communication.

Examples:

```text
eth0
ens33
wlan0
lo
```

---

# LOOPBACK INTERFACE

One special interface exists:

```text
lo
```

Loopback.

Address:

```text
127.0.0.1
```

Also called:

```text
localhost
```

---

# WHY LOCALHOST MATTERS

When applications communicate internally:

they often use:

```text
127.0.0.1
```

instead of external addresses.

Example:

web application talking to local database.

---

# PING

One of the most famous networking commands.

```bash
ping google.com
```

Purpose:

checks connectivity.

---

# WHAT HAPPENS DURING PING?

Your machine sends packets.

Google responds.

Successful response means:

* DNS worked
* network works
* remote host is reachable

---

# SAMPLE OUTPUT

```text
64 bytes from google.com
```

Means:

communication succeeded.

---

# WHY DEVOPS ENGINEERS USE PING

First troubleshooting step.

Questions answered:

* Internet working?
* Server reachable?
* DNS functioning?

Simple but powerful.

---

# DNS

DNS stands for:

Domain Name System

Humans prefer names.

Computers prefer IP addresses.

DNS translates names into IP addresses.

Example:

```text
google.com
```

becomes:

```text
142.x.x.x
```

---

# WHY DNS EXISTS

Imagine memorizing:

```text
172.217.170.46
```

for every website.

Terrible.

DNS solves that problem.

---

# NSLOOKUP

```bash
nslookup google.com
```

Displays:

* DNS server
* IP address
* resolution information

---

# REAL WORLD DEVOPS EXAMPLE

User reports:

```text
Website is down.
```

Application works.

Server works.

Network works.

Problem?

DNS.

This happens surprisingly often.

---

# PORTS

One machine can run many services.

Ports help identify which service should receive traffic.

Think of:

IP address = apartment building

Port = apartment number

---

# COMMON PORTS

| Service    | Port |
| ---------- | ---- |
| SSH        | 22   |
| HTTP       | 80   |
| HTTPS      | 443  |
| DNS        | 53   |
| MySQL      | 3306 |
| PostgreSQL | 5432 |

These numbers appear everywhere in cloud engineering.

---

# VIEW OPEN PORTS

```bash
ss -tuln
```

Displays:

* listening ports
* active connections
* protocols

---

# BREAKDOWN

```bash
ss
```

Socket statistics.

---

```bash
-t
```

TCP connections.

---

```bash
-u
```

UDP connections.

---

```bash
-l
```

Listening services.

---

```bash
-n
```

Display numeric values.

---

# WHY THIS COMMAND MATTERS

Suppose Nginx should be listening on:

```text
80
```

but isn't.

This command helps verify.

Very common troubleshooting scenario.

---

# CURL

Another important command.

```bash
curl https://google.com
```

Downloads webpage content.

Think of curl as:

a browser inside the terminal.

---

# WHY DEVOPS ENGINEERS LOVE CURL

Testing:

* APIs
* websites
* load balancers
* applications

without opening a browser.

---

# TRACEROUTE

Shows path traffic takes.

Example:

```bash
traceroute google.com
```

Displays:

every network hop between you and destination.

Useful for diagnosing routing issues.

---

# NETWORK TROUBLESHOOTING WORKFLOW

When something breaks:

Step 1

Check IP:

```bash
ip addr
```

---

Step 2

Check connectivity:

```bash
ping google.com
```

---

Step 3

Check DNS:

```bash
nslookup google.com
```

---

Step 4

Check ports:

```bash
ss -tuln
```

---

Step 5

Test application:

```bash
curl http://server-ip
```

This workflow is used constantly in production environments.

---

# WHY DAY 3 MATTERS FOR DEVOPS

Every major DevOps tool depends on networking.

Examples:

Docker
Kubernetes
AWS
Load Balancers
Terraform
CI/CD Pipelines

Networking is not optional.

It is one of the core skills that separates engineers from people who simply memorize commands.

---

# COMMANDS PRACTICED

```bash
ip addr
ping google.com
nslookup google.com
ss -tuln
curl https://google.com
traceroute google.com
```

---

# KEY TAKEAWAYS

* Every device needs an IP address.
* DNS converts names into IP addresses.
* Ports allow multiple services to operate on one machine.
* Networking is a fundamental DevOps skill.
* Most troubleshooting starts with connectivity checks.
* Understanding networking makes cloud platforms easier to understand.

---

# SCREENSHOTS TAKEN

* ip addr output
* ping google.com
* nslookup google.com
* ss -tuln output
* curl output
* traceroute output

---

# SUMMARY

Today's lesson introduced networking fundamentals and troubleshooting techniques.

Understanding IP addresses, DNS, ports, and connectivity testing provides the foundation required for cloud engineering, containerization, Kubernetes, CI/CD, and infrastructure management.

Networking is one of the most important skills in DevOps because every application, service, and cloud platform depends on reliable communication between systems.
