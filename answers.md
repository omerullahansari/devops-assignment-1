# Answers
## Part 1
# Part 1 — DevOps concepts

## Part 1, Task 1 — Problems and DevOps solutions

**Problem 1: Development and operations work in silos.** Developers finish features, but operations deploys much later and the two teams blame each other when releases fail. DevOps encourages shared responsibility, collaboration, and common goals so both teams plan, build, test, release, and operate the software together.

**Problem 2: Releases are infrequent and risky.** Deploying only once every three months creates large changes that are difficult to test and troubleshoot. DevOps uses automation, continuous integration, continuous delivery, and smaller frequent releases. Automated tests and monitoring help detect problems earlier and make releases more reliable.

## Part 1, Task 2 — Eight stages of the DevOps lifecycle

1. **Plan** — GitHub Issues / GitHub Projects: plan tasks and track work.
2. **Code** — Git: manage source-code changes and versions.
3. **Build** — Maven: compile and package an application.
4. **Test** — JUnit: run automated tests.
5. **Release** — GitHub Releases: prepare and publish a version.
6. **Deploy** — Ansible: automate deployment steps.
7. **Operate** — Linux / systemd: run and manage application services.
8. **Monitor** — Prometheus: collect and monitor system/application metrics.

## Part 1, Task 3 — CALMS pillars

- **Culture:** Hold a short team meeting and share responsibility for both development and deployment.
- **Automation:** Use a script to run tests or repeat setup tasks instead of doing them manually.
- **Lean:** Break a large assignment feature into small tasks and deliver them incrementally.
- **Measurement:** Track build success, test failures, deployment time, and bugs.
- **Sharing:** Document solutions and share useful commands with teammates.

## Part 1, Task 4 — DORA metrics and Three Ways

**(a) Four DORA metrics**

- **Deployment Frequency** — how often the team deploys; speed.
- **Lead Time for Changes** — time from a code change being committed to being deployed; speed.
- **Change Failure Rate** — percentage of deployments that cause a failure or require remediation; stability.
- **Mean Time to Restore (MTTR)** — average time to restore service after a failure; stability.

**(b) Three Ways**

- Automated test that fails a push within minutes — **Feedback**.
- Blameless review after an outage — **Continual learning**.
- Releasing small changes every day instead of one large quarterly release — **Flow**.

# Part 2 — Linux command line

## Part 2, Task 1 — Create directory structure

**Commands:**
```bash
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
find ~/assignment/linux -type d
```

**Output:**
```text
/home/omer/assignment/linux:
data

/home/omer/assignment/linux/data:
archive  reports

/home/omer/assignment/linux/data/archive:

/home/omer/assignment/linux/data/reports:
```

**Explanation:** `mkdir -p` creates the requested directories and any missing parent directories. `find` displays the directory structure.

## Part 2, Task 2 — Create files and set permissions

**Commands:**
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

**Output:**
```text
total 4
drwxr-xr-x 4 omer omer 4096 Dec  7 11:01 data
-rw-r----- 1 omer omer    0 Dec  7 11:03 report.txt
-rwxr-xr-- 1 omer omer    0 Dec  7 11:03 run.sh
```

**Explanation:**

- `report.txt`: numeric permission **640** = owner `rw-` (read/write), group `r--` (read only), others `---` (no access).
- `run.sh`: numeric permission **754** = owner `rwx` (read/write/execute), group `r-x` (read/execute), others `r--` (read only).

**Screenshot:** `![Part 2 Task 2](screenshots/p2t2.png)`

## Part 2, Task 3 — grep, pipes and wc

**Commands:**
```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep -c 'ERROR' server.log
grep -c 'WARN' server.log
grep 'ERROR' server.log | grep 'disk'
```

**Output:**
```text
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

**Answers:**

- Lines containing `ERROR`: **5**
- Lines containing `WARN`: **2**
- Lines containing both `ERROR` and `disk`:
  - `ERROR disk full`
  - `ERROR disk full`
  - `ERROR disk full`

**Explanation:** `grep -c` counts matching lines. The pipe (`|`) sends the output of the first `grep` to the second `grep`, so only lines containing both terms are displayed.

## Part 2, Task 4 — Background processes and kill signals

**Commands (first process, normal kill):**
```bash
sleep 600 &
jobs -l
ps -ef | grep '[s]leep 600'
```

Find the PID in the `ps` output, then replace `FIRST_PID` below with that number:
```bash
kill FIRST_PID
ps -p FIRST_PID
```

**Commands (second process, force kill):**
```bash
sleep 600 &
jobs -l
ps -ef | grep '[s]leep 600'
```

Find the second PID, then run:
```bash
kill -9 SECOND_PID
ps -p SECOND_PID
```

**Output:**
```text
```

**Explanation:** `kill PID` sends SIGTERM (signal 15) by default, asking the process to terminate so it can clean up; use it first for normal shutdown. `kill -9 PID` sends SIGKILL, which cannot be caught or ignored, so use it only when a process does not stop with SIGTERM.

**Screenshot:** `![Part 2 Task 4](screenshots/p2t4.png)`

## Part 2, Task 5 — User, groups and sudo

**Commands:**
```bash
whoami
groups
sudo apt update
```

**Output:**
```text
omer
omer adm cdrom sudo dip plugdev users
[sudo: authenticate] Password:
Get:1 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:2 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:4 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Components [46.7 kB]
Get:5 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Components [62.7 kB]
Get:6 http://archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Get:7 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Packages [975 kB]
Get:8 http://archive.ubuntu.com/ubuntu resolute-updates/main Translation-en [215 kB]
Get:9 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Components [110 kB]
Get:10 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Components [208 kB]
Get:11 http://archive.ubuntu.com/ubuntu resolute-updates/restricted amd64 Packages [698 kB]
Get:12 http://archive.ubuntu.com/ubuntu resolute-updates/restricted Translation-en [145 kB]
Get:13 http://archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1060 B]
Fetched 2872 kB in 2s (1202 kB/s)
42 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

**Explanation:** `whoami` prints the current username and `groups` lists the groups to which the user belongs. Using `sudo` for one administrative command grants elevated privileges only for that command, reducing the risk of accidental system-wide changes compared with staying logged in as root.
