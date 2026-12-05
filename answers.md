# DevOps Assignment 1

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

The `mkdir -p` command creates directories along with their parent directories if they do not already exist. The `ls -R` command displays all directories and subdirectories recursively.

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

PASTE YOUR ACTUAL TERMINAL OUTPUT HERE.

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
- run.sh has permission 754 (rwxr-xr--). The owner can read, write and execute, the group can read and execute, and others can only read.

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

A merge conflict occurs when Git cannot automatically combine changes made in different branches.

In this task, branch A and branch B modified the same line of greeting.txt differently. Git reported a content conflict.

The conflict markers are:

- `<<<<<<< HEAD`: Beginning of the current branch version.
- `=======`: Separates the two versions.
- `>>>>>>> branch-b`: End of the incoming branch version.

**Resolution:**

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
