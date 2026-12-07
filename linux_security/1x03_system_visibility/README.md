
Introduction

    You cannot kill what you cannot see.

A Linux system is a bustling metropolis. At any given second, hundreds of processes are born, work, wait for resources and die. Malware, crypto-miners and backdoors hide in this noise, they disguise their names, detach from terminals and listen on obscure ports.

To secure a system, ls -la is not enough. You need to see the execution flow:
Layer 	Question 	Tools
Processes 	What code is running right now? 	ps, top, /proc
Network 	Which process opened that port? 	ss, lsof, netstat
Logs 	What happened before the crash? 	journalctl, dmesg

In this project you move beyond static files. You will audit the dynamic state of a system, tracking PIDs, correlating them with network sockets and terminating rogue processes using kernel signals.
Why It Matters

When you respond to an incident the attacker's malware is running right now. It's not sitting in a file waiting to be found, it's a process consuming CPU, holding network connections and writing to disk. If you can't identify it among hundreds of legitimate processes you can't stop it.

The commands you learn here, ps, ss, lsof, kill, journalctl, are what incident responders use in the first 10 minutes of a breach investigation.
Context

The Scenario: The Crypto-Jacking

FROM: Marcus Chen, IT Director, ACME Corp
TO: Security Engineer (You)
SUBJECT: Server Performance Degradation, Suspected Compromise
PRIORITY: High

Our main web server is sluggish. Fans spinning at 100%. CPU pegged.

The usual top command shows high usage but something feels wrong, the process names look generic. We suspect a crypto-miner was installed by a rogue contractor. It's hiding its name, listening for commands on a random high port and respawns if you try to kill it.

Your Mission:

    Identify the rogue processes consuming resources

    Map processes to their open network ports

    Terminate the threats using appropriate signals

    Investigate logs to determine how it started

Standard forensics rules apply: document everything and don't destroy evidence prematurely.
Learning Objectives

By the end of this project you will be able to explain to anyone without the help of Google:
Process Fundamentals

    Process hierarchy - What PID, PPID and process states (Running, Sleeping, Zombie) mean

    The /proc filesystem - Where ps and top actually get their data

    Process ownership - How to determine which user launched a process

Signal Management

    SIGTERM vs SIGKILL - Why you ask nicely first then force

    SIGSTOP/SIGCONT - Freezing processes for analysis

    Signal handling - Why malware can ignore SIGTERM but not SIGKILL

Network Visibility

    Socket states - What LISTEN, ESTABLISHED and TIME_WAIT mean

    Port-to-process mapping - Identifying which process owns which port

    The ss and lsof tools - Modern alternatives to netstat

Log Analysis

    systemd-journald - Querying structured logs with time filters

    Kernel ring buffer - Where hardware and low-level events are logged

    Log correlation - Connecting process activity to logged events
