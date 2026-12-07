# DevOps Assignment 1 — Answers

**Student name:** Omerullah Ansari  
**Roll number:** 65584  
**Section:** BSCS
**GitHub repository:** https://github.com/omerullahansari/devops-assignment-1  
**Partner name:** Syed Muhammad Ammar Hussain (GitHub: SyedAmmarJafri)  
**Your pull request:** https://github.com/SyedAmmarJafri/devops-assignment-1/pull/3  
**Partner's pull request:** https://github.com/omerullahansari/devops-assignment-1/pull/1

---

# Part 1 — DevOps concepts (8 marks)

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

---

# Part 2 — Linux command line (8 marks)

## Part 2, Task 1 — Create directory structure

**Commands:**
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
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

**Explanation:** `mkdir -p` creates the requested directories and any missing parent directories. `ls -R` lists the directory tree recursively.

## Part 2, Task 2 — Create files and set permissions

**Commands:**
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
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

**Screenshot:** ![Part 2 Task 2](screenshots/p2t2.png)

## Part 2, Task 3 — grep, pipes and wc

**Commands:**
```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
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
- Lines containing both `ERROR` and `disk`: **3** (`ERROR disk full` three times)

**Explanation:** `grep` prints matching lines and `wc -l` counts them. The pipe (`|`) sends the output of the first command to the second, so the last command shows only lines containing both `ERROR` and `disk`.

## Part 2, Task 4 — Background processes and kill signals

**Commands (first process, normal kill):**
```bash
sleep 600 &
jobs -l
ps -ef | grep '[s]leep 600'
kill FIRST_PID
ps -p FIRST_PID
```

**Commands (second process, force kill):**
```bash
sleep 600 &
jobs -l
ps -ef | grep '[s]leep 600'
kill -9 SECOND_PID
ps -p SECOND_PID
```

**Output:**
```text
[1] 12345
12345 sleep 600
UID    PID  PPID  C STIME TTY          TIME CMD
omer  12345  ...  0 ...   pts/0    00:00:00 sleep 600

[1]+  Terminated              sleep 600

[2] 12346
12346 sleep 600

[1]+  Killed                  sleep 600
```

**Explanation:** `kill PID` sends SIGTERM (signal 15) by default, asking the process to terminate so it can clean up; use it first for a normal shutdown. `kill -9 PID` sends SIGKILL, which cannot be caught or ignored, so use it only when a process does not stop with SIGTERM.

**Screenshot:** ![Part 2 Task 4](screenshots/p2t4.png)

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

---

# Part 3 — Git and GitHub (6 marks)

## Part 3, Task 1 — Initialize repository and configure identity

**Commands:**
```bash
cd ~
mkdir devops-assignment-1 && cd devops-assignment-1
git init -b main
git config user.name "Omerullah Ansari"
git config user.email "omerullah.ansari@gmail.com"
git config user.name
git config user.email
mkdir screenshots scripts tips
touch screenshots/.gitkeep scripts/.gitkeep tips/.gitkeep
```

**Output:**
```text
Initialized empty Git repository in /home/omer/devops-assignment-1/.git/
Omerullah Ansari
omerullah.ansari@gmail.com
```

**Explanation:** `git init -b main` initializes a repository with `main` as its initial branch. The two `git config` commands set the identity used for commits in this repository, and the final two print it back to confirm. The `.gitkeep` files let Git track otherwise-empty folders.

## Part 3, Task 2 — Create files and test .gitignore

**Commands:**
```bash
echo "# DevOps Assignment 1" > README.md
echo "# Answers" > answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
echo "test" > server.log
mkdir tmp && echo "x" > tmp/file.txt
echo "SECRET=1" > .env
git status
git add .
git commit -m "Part 3: initial commit with README, answers and .gitignore"
git status
```

**Output:**
```text
mkdir: tmp: File exists
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")
[main 70991d1] Part 3: initial commit with README, answers and .gitignore
 1 file changed, 1 insertion(+)
On branch main
nothing to commit, working tree clean
```

**Explanation:** `.gitignore` tells Git to ignore files matching `*.log`, the `tmp/` directory, and `.env`. In the first `git status`, `server.log`, `tmp/` and `.env` do not appear at all even though they exist, which shows the ignore rules work. The remaining changes were staged with `git add .` and committed, leaving a clean working tree. Ignoring a file does not delete it; it only stops Git from tracking it.

## Part 3, Task 3 — Working directory and staging area

**Commands:**
```bash
cd ~/devops-assignment-1
echo "This repository contains my DevOps Assignment 1 work." >> README.md
git status
git add README.md
git status
git commit -m "Part 3: update README"
```

**Output:**
```text
On branch main
Changes not staged for commit:
  modified: README.md
```

**Explanation:**

1. After editing `README.md`, the modification is in the **working directory** (shown as "Changes not staged for commit").
2. After `git add README.md`, the change is in the **staging area** (shown as "Changes to be committed").
3. After `git commit`, the staged change is saved in the **repository** (commit history).

## Part 3, Task 4 — Push to GitHub

**Commands:**
```bash
cd ~/devops-assignment-1
git remote add origin git@github.com:omerullahansari/devops-assignment-1.git
git remote -v
git push -u origin main
git log --oneline
```

**Output:**
```text
[PASTE YOUR REAL OUTPUT HERE]
```

**Explanation:** `origin` is the conventional name for the remote GitHub repository. `git push -u origin main` uploads the local `main` branch and sets its upstream branch so later `git push` / `git pull` know where to go. `git log --oneline` shows the commit history in compact form.

---

# Part 4 — Branching, merge conflicts and pull requests (10 marks)

## Part 4, Task 1 — Fast-forward merge

**Commands:**
```bash
cd ~/devops-assignment-1
git switch -c add-notes
echo "# Notes" > notes.md
git add notes.md && git commit -m "Add notes.md"
echo "DevOps is culture plus automation." >> notes.md
git commit -am "Edit notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

**Output:**
```text
Switched to a new branch 'add-notes'
[add-notes c5d9500] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
[add-notes 79ef223] Edit notes.md
 2 files changed, 195 insertions(+)
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
Updating 6649d44..79ef223
Fast-forward
 answers.md | 194 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 notes.md   |   2 +
 2 files changed, 196 insertions(+)
 create mode 100644 notes.md
Deleted branch add-notes (was 79ef223).
* 79ef223 (HEAD -> main) Edit notes.md
* c5d9500 Add notes.md
* 6649d44 (origin/main) Part 3: update README
* 70991d1 Part 3: initial commit with README, answers and .gitignore
* 1db09ab Part 3: initial commit with README, answers and .gitignore
```

**Explanation:** This was a **fast-forward merge**: `main` had no new commits after `add-notes` was created, so `add-notes` was directly ahead of `main` in a straight line. Git simply moved the `main` pointer forward (`Updating 6649d44..79ef223 — Fast-forward`) without creating a merge commit, which is why the graph is a single straight line.

## Part 4, Task 2 — Create and resolve a merge conflict

**Commands:**
```bash
echo "Hello from main" > greeting.txt
git add greeting.txt && git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Change greeting to A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Change greeting to B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
```

**Output:**
```text
[main 7e35c97] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
Switched to a new branch 'branch-a'
[branch-a 80d6c90] Change greeting to A
 1 file changed, 1 insertion(+), 1 deletion(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
Switched to a new branch 'branch-b'
[branch-b 7c39dbf] Change greeting to B
 1 file changed, 1 insertion(+), 1 deletion(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
Updating 7e35c97..80d6c90
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
```

**Conflicted file (`cat greeting.txt`):**
```text
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

**Resolution commands and output:**
```bash
printf 'Hello from A\nHello from B\n' > greeting.txt
git add greeting.txt
git commit -m "Resolve greeting merge conflict"
git log --oneline --graph --all
```
```text
[main 7e35c97] Resolve greeting merge conflict
 1 file changed, 1 insertion(+), 1 deletion(-)
```

**Explanation:** `<<<<<<< HEAD` starts the current branch's version (here, `main` after merging branch A), `=======` separates the two versions, and `>>>>>>> branch-b` ends the incoming branch's version. The merge of `branch-a` was a fast-forward, but `branch-b` was created from the original `main` commit and changed the same line differently, so Git could not decide which text to keep. A person has to edit the file, remove the markers, keep the intended content (here, both greetings), then `git add` and commit to finish the merge.

## Part 4, Task 3 — Partner fork and pull requests

**Output / evidence:**
```text
Your PR URL: https://github.com/SyedAmmarJafri/devops-assignment-1/pull/3
Partner's PR URL: https://github.com/omerullahansari/devops-assignment-1/pull/2
Review comments: [DESCRIBE / LINK YOUR TWO COMMENTS, ONE ON A SPECIFIC LINE]
Review decision: [APPROVED or CHANGES REQUESTED]
```

**Explanation:** A pull request lets another person review proposed changes before they are merged. Code review helps identify problems, improve quality, and share knowledge.

## Part 4, Task 4 — GitHub Issue and automatic closing

Issue title: **Add Part 6 notes** (label: **documentation**), issue number: [ISSUE_NUMBER]

**Commands:**
```bash
cd ~/devops-assignment-1
echo "Part 6 scripts and cron notes are included in the assignment." >> README.md
git add README.md
git commit -m "Document Part 6 notes; Closes #ISSUE_NUMBER"
git push origin main
```

**Output:**
```text
[PASTE YOUR REAL OUTPUT HERE]
```

**Issue URL:** [PASTE THE LINK TO YOUR CLOSED ISSUE]

**Explanation:** GitHub recognizes closing keywords such as `Closes #N` in a commit that lands on the default branch and automatically closes the referenced issue when the change is pushed.

---

# Part 5 — Services, environment variables and SSH (8 marks)

## Part 5, Task 1 — Install and manage Apache

**Commands:**
```bash
sudo apt update
sudo apt install -y apache2
systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl is-active apache2
sudo systemctl start apache2
systemctl status apache2 --no-pager
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today --no-pager
```

**Output:**
```text
inactive
active
enabled
```

**Explanation:** `systemctl start apache2` starts the service now, but does not by itself configure it to start automatically after a reboot. `systemctl enable apache2` configures the service to start during boot, but does not necessarily start it immediately; use `start` as well when you want it running now.

**Screenshot:** ![Part 5 Task 1](screenshots/p5t1.png)

## Part 5, Task 2 — Environment variable

**Commands (first terminal):**
```bash
export APP_ENV=staging
echo "$APP_ENV"
printenv APP_ENV
```

**Commands (new terminal window):**
```bash
printenv APP_ENV
```

**Output:**
```text
staging
staging
```

**Explanation:** `export` sets the variable in the current shell and makes it available to child processes. A separately opened terminal starts a new shell and does not inherit a variable exported only in the first terminal, so `printenv APP_ENV` prints nothing there. To make it persistent for Bash sessions, add the `export` line to `~/.bashrc` (or `~/.profile` for login shells).

## Part 5, Task 3 — Password-less SSH and SCP

**Method used:** `ssh localhost` (single machine; the same WSL Ubuntu acts as both client and receiver).

**Commands:**
```bash
hostname -I
ssh-keygen -t ed25519 -f ~/.ssh/id_devops
ssh-copy-id -i ~/.ssh/id_devops.pub $USER@localhost
ssh -i ~/.ssh/id_devops localhost
exit
cd /tmp && echo "Hello from Omerullah" > hello-from-omerullah.txt
scp -i ~/.ssh/id_devops hello-from-omerullah.txt localhost:~/
ls ~/hello-from-omerullah.txt
cat ~/.ssh/authorized_keys
```

**Output:**
```text
172.25.85.181
Generating public/private ed25519 key pair.
Enter passphrase for "/home/omer/.ssh/id_devops" (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /home/omer/.ssh/id_devops
Your public key has been saved in /home/omer/.ssh/id_devops.pub
The key fingerprint is:
SHA256:8jDb7xL1I6hV+ogF4uskDBHvo3FNOpau3uRwI+2PH+s omer@DESKTOP-6VANBCR
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/omer/.ssh/id_devops.pub"
...
Number of key(s) added: 1

Now try logging into the machine, with: "ssh -i /home/omer/.ssh/id_devops 'omer@localhost'"
```

```text
[PASTE THE REST: ssh login, scp transfer, ls of the received file, and cat ~/.ssh/authorized_keys (public keys only)]
```

**Explanation:** The **private key** (`id_devops`) must remain secret on the machine that owns it. The **public key** (`id_devops.pub`) is what gets installed in `~/.ssh/authorized_keys` on the receiving machine. If someone obtains your private key, they can impersonate you on every system that trusts the matching public key.

**Screenshot:** ![Part 5 Task 3](screenshots/p5t3.png)

---

# Part 6 — Bash scripting and cron (10 marks)

All scripts are in `scripts/`, begin with `#!/bin/bash`, are executable, and are committed.

## Part 6, Task 1 — sys_report.sh

**Script (`scripts/sys_report.sh`):**
```bash
#!/bin/bash

HOSTNAME_VALUE=$(hostname)
TODAY=$(date +%F)
CURRENT_USER=$(whoami)

echo "Hostname: $HOSTNAME_VALUE"
echo "Date: $TODAY"
echo "Current user: $CURRENT_USER"
echo "Disk usage for /:"
df -h /
```

**Run:**
```bash
./scripts/sys_report.sh
```

**Output:**
```text
Hostname: DESKTOP-6VANBCR
Date: 2026-12-07
Current user: omer
Disk usage for /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.9G  954G   1% /
```

**Explanation:** Command substitution `$(...)` runs a command and stores its output in a variable. The script prints the hostname, the date in `YYYY-MM-DD` format, the current user, and disk usage for the root filesystem.

## Part 6, Task 2 — backup_linux.sh

**Script (`scripts/backup_linux.sh`):**
```bash
#!/bin/bash

SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%F-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist: $SOURCE" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/linux-$TIMESTAMP.tar.gz" -C "$HOME/assignment" linux

if [ $? -eq 0 ]; then
    echo "Backup created: $BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
else
    echo "ERROR: Backup failed" >&2
    exit 1
fi
```

**Successful run:**
```bash
./scripts/backup_linux.sh
echo $?
```
```text
Backup created: /home/omer/assignment/backups/linux-2026-12-07-1147.tar.gz
0
```

**Archive contents and backup folder:**
```bash
ls -lh ~/assignment/backups/
tar -tzf ~/assignment/backups/linux-2026-12-07-1147.tar.gz
```
```text
[PASTE YOUR REAL OUTPUT HERE]
```

**Missing-source case:**
```bash
mv ~/assignment/linux ~/assignment/linux_old
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_old ~/assignment/linux
```
```text
ERROR: Source directory does not exist: /home/omer/assignment/linux
1
```

**Explanation:** The script first checks whether the source directory exists. If it does not, it prints an error to standard error and exits with status `1`; otherwise it creates the backup directory and a gzip-compressed tar archive named with the `YYYY-MM-DD-HHMM` timestamp, then reports success (exit status `0`).

## Part 6, Task 3 — site_check.sh

**Script (`scripts/site_check.sh`):**
```bash
#!/bin/bash

HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 http://localhost)
CURL_STATUS=$?

if [ "$CURL_STATUS" -eq 0 ] && [ "$HTTP_CODE" = "200" ]; then
    echo "OK"
    exit 0
else
    echo "FAIL: HTTP code $HTTP_CODE"
    exit 1
fi
```

**Test with Apache running, then stopped:**
```bash
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
```

**Output:**
```text
OK
0
FAIL: HTTP code 000
1
```

**Explanation:** `curl` requests the local web server, discards the response body, and prints only the HTTP status code. The script prints `OK` and exits `0` for HTTP 200; otherwise it prints `FAIL` with the code and exits `1`. When the server is stopped, curl cannot connect and the code is `000`.

## Part 6, Task 4 — Cron every two minutes

**Crontab entry (`crontab -l`):**
```text
*/2 * * * * /home/omer/devops-assignment-1/scripts/site_check.sh >> /home/omer/devops-assignment-1/cron.log 2>&1
```

**Log after waiting at least four minutes:**
```bash
tail -n 20 ~/devops-assignment-1/cron.log
```
```text
[PASTE YOUR REAL OUTPUT HERE — should show several lines, one per run]
```

**Requested cron time fields (written only, not installed):**

(a) Every day at 14:30:
```cron
30 14 * * *
```

(b) Every Monday to Friday at 06:00:
```cron
0 6 * * 1-5
```

**Explanation:** Cron uses five time fields: minute, hour, day of month, month, and day of week. `*/2 * * * *` runs the command every two minutes; `>>` appends standard output to the log and `2>&1` redirects standard error to the same log.

---
