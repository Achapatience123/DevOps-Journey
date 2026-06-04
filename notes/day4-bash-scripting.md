# Day 4 — Bash Scripting & Automation

## Objective

Today focused on understanding Bash scripting and the automation mindset in DevOps engineering.

The goal was to learn:

* how Bash scripts work
* how automation reduces manual work
* variables
* user input
* conditions
* loops
* cron jobs
* output redirection

---

# What is Bash?

Bash stands for:

> Bourne Again Shell

It is a command-line interpreter used in Linux systems.

Bash allows engineers to:

* automate repetitive tasks
* manage systems efficiently
* write executable scripts
* interact directly with Linux

Bash scripting is heavily used in:

* DevOps
* cloud engineering
* system administration
* CI/CD pipelines

---

# Why Automation Matters in DevOps

Automation helps engineers:

* reduce repetitive manual tasks
* avoid human errors
* improve speed
* maintain consistency
* manage infrastructure efficiently

Examples of DevOps automation:

* backups
* deployments
* server monitoring
* cleanup scripts
* scheduled maintenance tasks

---

# Variables in Bash

Variables store data temporarily.

## Example

```bash
name="Theresa"
echo $name
```

### Explanation

* `name="Theresa"` stores data in a variable
* `$name` retrieves the stored value

---

# Script 1 — welcome.sh

## Script

```bash
#!/bin/bash

name="Theresa"

echo "Welcome $name"
echo "Today you are learning Bash scripting"
echo "Current user: $(whoami)"
echo "Today's date: $(date)"
```

---

## Concepts Learned

* variables
* command substitution
* echo command

---

## Explanation

* `$(whoami)` runs command and inserts output
* `$(date)` displays current system date
* `echo` prints messages to terminal

---

# Script 2 — user-input.sh

## Script

```bash
#!/bin/bash

echo "What is your name?"
read name

echo "Hello $name"
echo "Welcome to DevOps engineering"
```

---

## Concepts Learned

* user input
* read command
* interactive scripts

---

# Script 3 — age-check.sh

## Script

```bash
#!/bin/bash

echo "Enter your age:"
read age

if [ $age -ge 18 ]
then
    echo "Adult"
else
    echo "Minor"
fi
```

---

## Concepts Learned

* conditions
* if statements
* comparison operators

---

## Explanation

* `-ge` means greater than or equal
* `if` starts conditional logic
* `fi` ends the condition block

---

# Script 4 — loop.sh

## Script

```bash
#!/bin/bash

for i in 1 2 3 4 5
do
    echo "DevOps is fun - $i"
done
```

---

## Concepts Learned

* loops
* repetitive execution
* iteration

---

# Script 5 — health-check.sh

## Script

```bash
#!/bin/bash

echo "===== SYSTEM HEALTH CHECK ====="

echo ""
echo "DATE:"
date

echo ""
echo "UPTIME:"
uptime

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "DISK USAGE:"
df -h

echo ""
echo "TOP RUNNING PROCESSES:"
ps aux --sort=-%mem | head
```

---

## Concepts Learned

* system monitoring
* process inspection
* disk monitoring
* memory monitoring

---

## Explanation of Commands

| Command   | Purpose                 |
| --------- | ----------------------- |
| `date`    | shows current date/time |
| `uptime`  | shows system uptime     |
| `free -h` | displays RAM usage      |
| `df -h`   | displays disk usage     |
| `ps aux`  | shows running processes |
| `head`    | limits output           |

---

# Output Redirection

## Command Used

```bash
./health-check.sh > report.txt
```

---

## Explanation

This saves script output into a file called:
`report.txt`

---

# Cron Jobs

Cron allows Linux to run scripts automatically at scheduled times.

## Command

```bash
crontab -e
```

---

## Example Cron Job

```bash
*/5 * * * * /home/theresa/health-check.sh
```

### Meaning

Runs the script every 5 minutes.

---

# Challenges Faced

* Understanding Bash syntax initially
* Remembering execute permissions
* Understanding loops and conditions

---

# Solutions

* Practiced scripts repeatedly
* Broke scripts into smaller sections
* Re-ran commands multiple times

---

# Key Takeaways

* Automation is a core DevOps skill
* Bash scripting simplifies repetitive tasks
* Linux scripting is powerful for infrastructure management
* Monitoring scripts are important in real environments

---

# Screenshots Taken

* Script creation in nano
* Running scripts
* health-check.sh output
* report.txt output
* cron job setup
* terminal commands

---

# GitHub Repository Structure

```text
devops-journey/
│
├── notes/
├── scripts/
├── projects/
├── screenshots/
└── README.md
```

---

# Summary

Today introduced Bash scripting and automation fundamentals.

The lesson focused on:

* writing executable scripts
* handling user input
* conditions and loops
* monitoring systems
* automating repetitive tasks

These concepts form part of the foundation of DevOps engineering and infrastructure automation.
