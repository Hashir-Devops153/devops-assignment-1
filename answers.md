
# DevOps Assignment 1
# Student Information

- Full Name: S M Hashir
- Roll Number: 15487
- Section: Devops
- GitHub Repository: https://github.com/Hashir-Devops153/devops-assignment-1
- Partner Name: Abdullah
- My Pull Request: https://github.com/AbdullahRana18/devops-assignment-1/pull/2


## Part 1: DevOps Concepts

### Task 1: Problems in the Company's Setup

**Problem 1: Slow Deployment**

Operations deploys only once every three months. This delays the delivery of new features and updates.

**Solution:** DevOps uses Continuous Integration and Continuous Delivery (CI/CD) to automate testing and deployment, allowing smaller and more frequent releases.

**Problem 2: Lack of Collaboration**

Developers and operations blame each other when a release fails. This creates communication problems.

**Solution:** DevOps promotes teamwork, shared responsibility and communication between development and operations teams.

### Task 2: Eight Stages of DevOps Lifecycle

1. Plan – Trello
2. Code – Git
3. Build – Maven
4. Test – Selenium
5. Release – Git
6. Deploy – Ansible
7. Operate – Linux
8. Monitor – Nagios

### Task 3: Five CALMS Pillars

1. **Culture:** Team members communicate and work together.
2. **Automation:** Use scripts to automate repetitive tasks.
3. **Lean:** Remove unnecessary work and improve efficiency.
4. **Measurement:** Measure project progress and application performance.
5. **Sharing:** Share knowledge and solutions with team members.

### Task 4: DORA Metrics and Three Ways

**A. Four DORA Metrics**

| Metric | Category |
|---|---|
| Deployment Frequency | Speed |
| Lead Time for Changes | Speed |
| Change Failure Rate | Stability |
| Time to Restore Service | Stability |

**B. Three Ways**

1. Automated test that fails a push within minutes: Feedback.
2. Blameless review after an outage: Continual Learning.
3. Releasing small changes every day: Flow.

## Part 2: Linux Command Line

### Task 1: Create Directory Structure

**Commands:**

```bash
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

**Output:**

mkdir -p ~/assignment/linux/data/reports
hashir@DESKTOP-MVPABDH:~$ mkdir -p ~/assignment/linux/data/archive 
hashir@DESKTOP-MVPABDH:~$ ls -R
 ~/assignment/linux /home/hashir/assignment/linux: 
data/home/hashir/assignment/linux/data: archive  reports /home/hashir/assignment/linux/data/archive:
 /home/hashir/assignment/linux/data/reports:

**Explanation:**

The `mkdir -p` command creates directories along with their parent direcories if they do not already exist. The `ls -R` command displays all directories and subdirectories recursively.

### Task 2: File Permissions

**Commands:**

```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

**Output:**

-rw-r----- 1 hashir hashir 0 Dec  5 13:21 report.txt
-rwxr-xr-- 1 hashir hashir 0 Dec  5 13:21 run.sh

**Explanation:**

The chmod command is used to change file permissions.

- report.txt has permission 640 (rw-r-----). The owner can read and write, the group can read, and others have no permissions.
- run.sh has permission 754 (rwxr-xr--). The owner can read, write and execute, the group can read and execute, and others can only read.

**Screenshot:** ### Task 2: File Permissions

**Commands:**

```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

**Output:**

ls -l total 4 drwxr-xr-x 4 hashir hashir 4096 Dec  5 13:14 data -rw-r----- 1
hashir hashir    0 Dec  5 13:21 report.txt 
-rwxr-xr-- 1 hashir hashir    0 Dec  5 13:21 run.sh
**Explanation:**

The chmod command is used to change file permissions.
- report.txt has permission 640 (rw-r-----). The owner can read and write, the group can read, and others have no permissions.
- run.sh has permission 754 (rwxr-xr--). The owner can read, write and ex
**Screenshot:** screenshots/p2t2.png


### Task 3: Create and Search a Sample Log

**Commands:**

```bash
cd ~/assignment/linux

printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log

grep 'ERROR' server.log | wc -l
grep 'WARN' server.log | wc -l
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

**Explanation:**

The grep command searches for specific text in a file. The pipe (|) sends the output of one command to another command. The wc -l command counts the matching lines. The first command counts ERROR lines, the second counts WARN lines, and the third finds ERROR lines containing disk.


### Task 4: Background Processes

**Commands:**

```bash
sleep 600 &
ps -ef | grep '[s]leep 600'
kill PID

sleep 600 &
ps -ef | grep '[s]leep 600'
kill -9 PID
```

**Output:**

    PID TTY          TIME CMD
[1]+  Terminated                 sleep 600

    PID TTY          TIME CMD
[1]+  Killed                     sleep 600

**Explanation:**

The ampersand (&) runs a process in the background. The ps command displays running processes and their process IDs (PIDs).

The kill command sends SIGTERM, which allows a process to terminate gracefully. The kill -9 command sends SIGKILL, which immediately terminates a process.


### Task 5: Users and Groups

**Commands:**

```bash
whoami
groups
sudo apt update
```

**Output:**

 whoami
hashir
hashir@DESKTOP-MVPABDH:~/assignment/linux$ groups
hashir adm cdrom sudo dip plugdev users
hashir@DESKTOP-MVPABDH:~/assignment/linux$ sudo apt update
All Packages are up to date

**Explanation:**

The whoami command displays the current username. The groups command displays the groups to which the user belongs.

The sudo command provides temporary administrative privileges to execute commands. It is safer than continuously working as the root user because privileges are elevated only when required



## Part 3: Git and GitHub

### Task 1: Initialize a Git Repository

**Commands:**

```bash
cd ~/assignment/devops-assignment-1
git init
git config user.name
git config user.email
git status
```

**Output:**

hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ git config user.name
Hashir-Devops153
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ git config user.email
hashir@cloudex.pk
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
        greeting.txt
        notes.md

**Explanation:**

The `git init` command initializes a Git repository. Git username and email identify the author of commits. The `git status` command displays the current state of the working directory.

### Task 2: Create Files and Configure .gitignore

**Commands:**

```bash
cd ~/assignment/devops-assignment-1
cat .gitignore
mkdir -p tmp
touch server.log tmp/file .env
git status --ignored
git check-ignore server.log tmp/file .env
```

**Output:**


**Explanation:**

The `.gitignore` file tells Git which files and folders should not be tracked. In this task, `*.log`, `tmp/` and `.env` are ignored. Other assignment files can be staged and committed normally.



### Task 3: Working Directory and Staging Area

**Commands:**

```bash
echo "Learning DevOps with Ubuntu and Git." >> README.md
git status
git add README.md
git status
git commit -m "Update assignment README"
git status
```

**Explanation:**

1. Working Directory: Contains modified files that are not staged.
2. Staging Area: Contains changes selected using git add for the next commit.
3. Repository: Stores committed changes in Git history.

The git status command displays the current state of files. The git add command stages changes, while git commit saves them permanently in the local repository.

### Task 4: Connect GitHub and Push

**Commands:**

```bash
git remote -v
git branch
git log --oneline
git push origin main
```

**Output:**
Enumerating objects: 15, done.
Counting objects: 100% (15/15), done.
Delta compression using up to 8 threads
Compressing objects: 100% (12/12), done.
Writing objects: 100% (15/15), 75.08 KiB | 5.00 MiB/s, done.
Total 15 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), done.
To github.com:Hashir-Devops153/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.

**GitHub Repository:**

https://github.com/Hashir-Devops153/devops-assignment-1

**Explanation:**

The `git remote` command displays the connected remote repository. The `git push` command uploads local commits to GitHub. The `git log` command displays the commit history.




## Part 4: Branching, Merge Conflicts and Pull Requests

### Task 1: Feature Branch and Fast-Forward Merge

**Commands:**

```bash
git switch main
git switch -c add-notes
echo "DevOps notes" > notes.md
git add notes.md
git commit -m "Add notes file"

echo "Small changes make releases safer." >> notes.md
git add notes.md
git commit -m "Expand DevOps notes"

git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

**Explanation:**

A branch is a separate line of development. It allows developers to work on changes without directly modifying the main branch.

A fast-forward merge happens when the main branch has no new commits since the feature branch was created. Git moves the main branch pointer forward without creating a separate merge commit.


### Task 2: Create and Resolve a Content Conflict

**Explanation:**

**Commands:**

```bash
git switch main
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add main greeting"

git switch -c branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Change greeting on branch A"

git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Change greeting on branch B"

git merge branch-a
git merge branch-b
cat greeting.txt
```

A merge conflict occurs when Git cannot automatically combine changes made in different branches.

In this task, branch A and branch B modified the same line of greeting.txt differently. Git reported a content conflict.

The conflict markers are:

- `<<<<<<< HEAD`: Beginning of the current branch version.
- `=======`: Separates the two versions.
- `>>>>>>> branch-b`: End of the incoming branch version.

**Resolution:**
nano greeting.txt
git add greeting.txt
git commit -m "Resolve greeting merge conflict"
cat greeting.txt

I manually edited greeting.txt and kept both greetings:

```text
Hello from A
Hello from B
```

I removed the conflict markers, staged the file using git add and completed the merge using git commit.

### Task 3: Fork, Pull Request and Code Review

**Objective:** Fork a partner's repository, make changes, create a pull request and review a partner's pull request.

**Steps Performed:**

1. Forked Abdullah's repository into my GitHub account.
2. Cloned the forked repository to my Ubuntu system.
3. Created a new branch named `add-hashir-tip`.
4. Created a file `tips/hashir.md`.
5. Added three DevOps tips to the file.
6. Committed and pushed the changes to GitHub.
7. Created a pull request to the original repository.

**Original Repository:**

https://github.com/AbdullahRana18/devops-assignment-1

**My Fork:**

https://github.com/Hashir-Devops153/abdullah-devops-assignment

**My Pull Request:**

https://github.com/AbdullahRana18/devops-assignment-1/pull/2

**Code Review:**

The partner's pull request will be reviewed by providing at least two useful review comments, including a comment on a specific changed line.

**Conclusion:**

Forking and pull requests allow developers to contribute to other repositories without directly modifying the original project. Code reviews help improve code quality and collaboration.



### Task 4: GitHub Issue and Automatic Closing

**Issue Title:** Add Part 6 notes

**Label:** documentation

**Issue URL:**

https://github.com/Hashir-Devops153/devops-assignment-1/issues/1

**Commands Used to Close the Issue:**

```bash
git commit --allow-empty -m "Closes #1"
git push origin main
```


**Explanation:**

GitHub recognizes issue references such as `Closes #1` in commit messages. When the commit is pushed to the repository's default branch, GitHub automatically closes the referenced issu


### Part 5:

### Task 1: Apache2 Service Management

**Steps Performed:**
1. Installed Apache2 using `sudo apt install apache2 -y`.
2. Checked service status using `systemctl status apache2`.
3. Stopped Apache2 using `sudo systemctl stop apache2`.
4. Verified service status using `sudo systemctl is-active apache2`.
5. Started Apache2 again using `sudo systemctl start apache2`.
6. Enabled Apache2 using `sudo systemctl enable apache2`.
7. Verified startup status using `sudo systemctl is-enabled apache2`.
8. Checked logs using `sudo journalctl -u apache2 --since today`.

**Result:** Apache2 was successfully installed, started, stopped, restarted and enabled. Service logs confirmed these operations.

### Task 2: Environment Variables

**Steps Performed:**
1. Created an environment variable using `export APP_ENV=staging`.
2. Displayed its value using `echo $APP_ENV`.
3. Verified it using `printenv APP_ENV`.

**Result:** The environment variable `APP_ENV` was successfully created and displayed with the value `staging`.

### Task 3: Password-less SSH Setup

**Steps Performed:**
1. Installed OpenSSH server and client.
2. Generated a separate ED25519 SSH key pair for localhost.
3. Used ssh-copy-id to install the public key.
4. Tested password-less SSH login to localhost.
5. Created hello-from-hashir.txt and transferred it using scp.
6. Verified the transferred file and checked ~/.ssh/authorized_keys.

**Result:** Successfully configured SSH key authentication and transferred a file to localhost without using SCP password authentication.

**Note:** My partner was unavailable, so I used ssh localhost as permitted by the assignment.

**Security:** The private key must never be shared. Anyone who obtains it may gain access to systems where its matching public key is authorized.

### Part 6:


### Task 1: System Report Script

**Script:** `scripts/sys_report.sh`

**Script Code:**

```bash
#!/bin/bash

HOSTNAME_VALUE=$(hostname)
TODAY=$(date +%Y-%m-%d)
CURRENT_USER=$(whoami)

echo "System Report"
echo "Hostname: $HOSTNAME_VALUE"
echo "Date: $TODAY"
echo "Current User: $CURRENT_USER"
echo "Disk Usage:"
df -h /
```

**Commands:**

```bash
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

**Output:**

```text
System Report
Hostname: DESKTOP-MVPABDH
Date: 2026-12-05
Current User: hashir
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.8G  954G   1%
```

**Explanation:**

The script uses command substitution to collect the hostname, current date and username. The `df -h /` command displays disk usage of the root filesystem in a human-readable format.

### Task 2: Linux Backup Script

**Script:** `scripts/backup_linux.sh`

**Script Code:**

```bash
#!/bin/bash

SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_DIR/linux-$TIMESTAMP.tar.gz" -C "$HOME/assignment" linux

echo "Backup created successfully: linux-$TIMESTAMP.tar.gz"
```

**Commands:**

```bash
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
ls -lh ~/assignment/backups/
tar -tzf ~/assignment/backups/linux-*.tar.gz
```

**Output:**

hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ ./scripts/backup_linux.sh
Backup created successfully: linux-2026-12-05-1541.tar.gz
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ ls -lh ~/assignment/backups/
total 4.0K
-rw-r--r-- 1 hashir hashir 360 Dec  5 15:41 linux-2026-12-05-1541.tar.gz
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ tar -tzf ~/assignment/backups/linux-*.tar.gz
linux/
linux/data/
linux/data/archive/
linux/data/reports/
linux/report.txt
linux/server.log
linux/run.sh

**Missing Source Test:**

```bash
mv ~/assignment/linux ~/assignment/linux-temp
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux-temp ~/assignment/linux
```

**Output:**

hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ mv ~/assignment/linux ~/assignment/linux-temp
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ ./scripts/backup_linux.sh
Error: Source folder does not exist.
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ echo $?
1
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ mv ~/assignment/linux-temp ~/assignment/linux

**Explanation:**

The script creates a compressed tar.gz archive of the Linux assignment folder. It creates the backup directory if it does not exist. If the source directory is missing, the script displays an error and exits with status 1.


### Task 3: Website Availability Check Script

**Script:** `scripts/site_check.sh`

**Script Code:**

```bash
#!/bin/bash

CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" = "200" ]; then
    echo "OK"
else
    echo "FAIL: HTTP $CODE"
    exit 1
fi
```

**Commands:**

```bash
chmod +x scripts/site_check.sh
sudo systemctl start apache2
./scripts/site_check.sh
echo $?

sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
```

**Output:**

 ./scripts/site_check.sh
OK
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ echo $?
0
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ sudo systemctl stop apache2
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ ./scripts/site_check.sh
FAIL: HTTP 000
hashir@DESKTOP-MVPABDH:~/assignment/devops-assignment-1$ echo $?
1

**Explanation:**

The script uses curl to check the HTTP status code of localhost. If the status code is 200, it prints OK and exits successfully. Otherwise, it prints FAIL with the HTTP status code and exits with status 1.

### Task 4: Schedule a Cron Job

**Cron Expression:**

```cron
*/2 * * * * /bin/bash /home/hashir/assignment/devops-assignment-1/scripts/sys_report.sh >> /home/hashir/assignment/cron.log 2>&1
```

**Commands:**

```bash
crontab -e
crontab -l
tail -n 30 ~/assignment/cron.log
```

**Output:**

System Report
Hostname: DESKTOP-MVPABDH
Date: 2026-12-05
Current User: hashir
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.8G  954G   1% /
System Report
Hostname: DESKTOP-MVPABDH
Date: 2026-12-05
Current User: hashir
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.8G  954G   1% /

**Additional Cron Expressions:**

```cron
30 14 * * * command
0 6 * * 1-5 command
```

**Explanation:**

The first expression schedules a job every day at 2:30 PM. The second schedules a job from Monday to Friday at 6:00 AM. The installed cron job runs the system report every two minutes and appends its output to cron.log.

