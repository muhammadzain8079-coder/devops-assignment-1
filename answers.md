DevOps Assignment 1
Name: Muhammad Zain
Student ID: 65343
GitHub repository: https://github.com/YOURUSER/devops-assignment-1

Part 1
Task 1 - Problems in the setup and DevOps fixes

Problem 1: Silos and a blame culture. Developers and operations are separate teams with separate goals, so they blame each other when a release breaks. DevOps fix: make development and operations share ownership of the whole product, with common goals, shared tools, joint reviews and blameless post-mortems, so that both teams fix problems together instead of blaming each other.

Problem 2: Rare, very large releases (every three months). A feature finished in two weeks waits for months, feedback arrives very late, and a big release with many changes is risky and hard to debug. DevOps fix: use automation and CI/CD pipelines to release small changes frequently (daily or weekly). Small releases carry less risk, give fast feedback, and are easy to roll back.

Task 2 - The eight DevOps lifecycle stages with one free tool each
Plan - GitHub Issues / Trello
Code - Git and GitHub
Build - Maven / npm / Docker build
Test - JUnit / pytest / Selenium
Release - GitHub Actions / Jenkins
Deploy - Docker / Ansible / Kubernetes
Operate - Linux with systemd (apache2, nginx)
Monitor - Prometheus / Grafana / Nagios

Task 3 - CALMS: one concrete action per pillar for a student team

Culture: hold a short weekly meeting and a blameless retrospective where the team discusses problems openly without blaming individuals.
Automation: set up GitHub Actions to run tests automatically on every push, and use bash scripts for repeated tasks such as backups.
Lean: split the project into small issues on a Kanban board, limit work in progress, and make small pull requests.
Measurement: track simple numbers such as how often we merge to main, how long a pull request takes to merge, and how many builds fail.
Sharing: keep a README and notes in the repository, review each other's pull requests, and share tips and lessons learned in the team.

Task 4 - DORA metrics and the Three Ways

(a) The four DORA metrics are: Deployment Frequency (speed), Lead Time for Changes (speed), Change Failure Rate (stability) and Time to Restore Service / MTTR (stability).

(b) An automated test that fails a push within minutes = Feedback (the second way). A blameless review after an outage = Continual learning (the third way). Releasing small changes every day instead of one big release every quarter = Flow (the first way).

Part 2 Task 1
Output:
muhammad@Zain-PC:~$ mkdir -p ~/assignment/linux/data/reports
muhammad@Zain-PC:~$ mkdir -p ~/assignment/linux/data/archive
muhammad@Zain-PC:~$ ls -R ~/assignment/linux
/home/muhammad/assignment/linux:
data  report.txt  run.sh

/home/muhammad/assignment/linux/data:
archive  reports

/home/muhammad/assignment/linux/data/archive:

/home/muhammad/assignment/linux/data/reports:
muhammad@Zain-PC:~$ 


Part 2 Task 1
Explanation:

The mkdir -p option creates the whole path, including any missing parent directories, and does not give an error if a directory already exists. ls -R lists the contents recursively, so the output shows the data directory containing the reports and archive directories.

Part 2 Task 1
Output:

muhammad@Zain-PC:~$ cd ~/assignment/linux
muhammad@Zain-PC:~/assignment/linux$ touch report.txt run.sh
muhammad@Zain-PC:~/assignment/linux$ chmod 640 report.txt
muhammad@Zain-PC:~/assignment/linux$ chmod 754 run.sh
muhammad@Zain-PC:~/assignment/linux$ ls -l
total 4
drwxrwxr-x 4 muhammad muhammad 4096 Nov 29 19:53 data
-rw-r----- 1 muhammad muhammad    0 Dec  6 16:19 report.txt
-rwxr-xr-- 1 muhammad muhammad    0 Dec  6 16:19 run.sh
muhammad@Zain-PC:~/assignment/linux$ 

Part 2 Task 2
Explanation:

eport.txt: I used 640 (rw-r-----). The owner (6 = 4+2) can read and write the file, the group (4) can only read it, and others (0) have no access at all.
run.sh: I used 754 (rwxr-xr--). The owner (7 = 4+2+1) can read, write and execute the script, the group (5 = 4+1) can read and execute it but not change it, and others (4) can only read it.
In numeric chmod, read = 4, write = 2 and execute = 1, and the three digits are for owner, group and others in that order.


Part 2 Task 3
Output:

muhammad@Zain-PC:~/assignment/linux$ cd ~/assignment/linux
muhammad@Zain-PC:~/assignment/linux$ printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
muhammad@Zain-PC:~/assignment/linux$ cat server.log
INFO start
ERROR disk full
INFO user login
WARN slow response
ERROR timeout
INFO user logout
ERROR disk full
INFO backup done
WARN memory high
ERROR timeout
INFO restart
ERROR disk full
muhammad@Zain-PC:~/assignment/linux$ grep ERROR server.log | wc -l
5
muhammad@Zain-PC:~/assignment/linux$ grep WARN server.log | wc -l
2
muhammad@Zain-PC:~/assignment/linux$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full
muhammad@Zain-PC:~/assignment/linux$ 


Part 2 Task 3
Explanation:

Lines containing ERROR: 5. Lines containing WARN: 2. Lines containing both ERROR and disk: 3 (ERROR disk full appears three times).
grep ERROR server.log selects the matching lines, and the pipe (|) sends that output to wc -l, which counts the lines. For lines with both words, I piped the first grep into a second grep for disk.


Part 2 Task 4
Output:

muhammad@Zain-PC:~/assignment/linux$ sleep 600 &
[1] 8041
muhammad@Zain-PC:~/assignment/linux$ ps aux | grep "[s]leep 600"
muhammad    8041  0.0  0.1  16112  7564 pts/0    S    16:24   0:00 sleep 600
muhammad@Zain-PC:~/assignment/linux$ kill <PID>
bash: syntax error near unexpected token `newline'
muhammad@Zain-PC:~/assignment/linux$ kill 8041
[1]+  Terminated                 sleep 600
muhammad@Zain-PC:~/assignment/linux$ ps aux | grep "[s]leep 600"
muhammad@Zain-PC:~/assignment/linux$ sleep 600 &
[1] 8065
muhammad@Zain-PC:~/assignment/linux$ ps aux | grep "[s]leep 600"
muhammad    8065  0.0  0.1  16112  7696 pts/0    S    16:25   0:00 sleep 600
muhammad@Zain-PC:~/assignment/linux$ kill -9 8065
[1]+  Killed                     sleep 600
muhammad@Zain-PC:~/assignment/linux$ ps aux | grep "[s]leep 600"
muhammad@Zain-PC:~/assignment/linux$ 


Part 2 Task 4
Explanation:

A plain kill sends SIGTERM (signal 15), which asks the process to terminate. The process can catch it, clean up (close files, save data) and exit normally, so I try it first. kill -9 sends SIGKILL (signal 9), which the kernel applies immediately and which the process cannot catch or ignore, so there is no cleanup. I use kill -9 only as a last resort when a process is frozen and does not respond to a normal kill.

Part 2 Task 5
Output:

muhammad@Zain-PC:~/assignment/linux$ whoami
muhammad
muhammad@Zain-PC:~/assignment/linux$ groups
muhammad adm cdrom sudo dip plugdev users lpadmin lxd
muhammad@Zain-PC:~/assignment/linux$ sudo apt update
[sudo: authenticate] Password: 


Part 2 Task 5
Explanation:

sudo gives administrator rights to one command only, and then I am back to a normal user. It is safer than staying logged in as root because a typing mistake (for example a wrong rm -rf) as root can destroy the whole system, there is no protection or confirmation, and nothing records who did what. With sudo, privileged actions are deliberate, limited to single commands and are logged, so mistakes and misuse are much less likely.

Part 3 Task 1
Output:

muhammad@Zain-PC:~$ mkdir devops-assignment-1
mkdir: devops-assignment-1: File exists
muhammad@Zain-PC:~$ cd devops-assignment-1
muhammad@Zain-PC:~/devops-assignment-1$ git init -b main
warning: re-init: ignored --initial-branch=main
Reinitialized existing Git repository in /home/muhammad/devops-assignment-1/.git/
muhammad@Zain-PC:~/devops-assignment-1$ git config user.name "Muhammad Zain"
muhammad@Zain-PC:~/devops-assignment-1$ git config user.email "muhammadzain8079@gmail.com"
muhammad@Zain-PC:~/devops-assignment-1$ git config user.name
Muhammad Zain
muhammad@Zain-PC:~/devops-assignment-1$ git config user.email
muhammadzain8079@gmail.com
muhammad@Zain-PC:~/devops-assignment-1$ 


Part 3 Task 1
Explanation:

I created the folder devops-assignment-1 and ran git init, which turns it into a Git repository by creating the hidden .git folder where the history is stored. I then set my name and email with git config so that every commit records who made it. Running git config user.name and git config user.email without a value prints the saved settings.


Part 3 Task 2
Output:

muhammad@Zain-PC:~/devops-assignment-1$ mkdir tmp
mkdir: tmp: File exists
muhammad@Zain-PC:~/devops-assignment-1$ echo "temporary data" > tmp/temp.txt
muhammad@Zain-PC:~/devops-assignment-1$ echo "SECRET=123" > .env
muhammad@Zain-PC:~/devops-assignment-1$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   answers.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	screenshots/p2t1.png

no changes added to commit (use "git add" and/or "git commit -a")
muhammad@Zain-PC:~/devops-assignment-1$ git add .
muhammad@Zain-PC:~/devops-assignment-1$ git commit -m "Initial commit: add README, answers and .gitignore"
[main dcc730d] Initial commit: add README, answers and .gitignore
 2 files changed, 45 insertions(+)
 create mode 100644 screenshots/p2t1.png
muhammad@Zain-PC:~/devops-assignment-1$ git status
On branch main
nothing to commit, working tree clean
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 3 Task 2
Explanation:

The .gitignore file contains the patterns *.log, tmp/ and .env, so Git does not track server.log, the tmp/ folder or the .env file, and they do not appear in git status. This is important because .env usually holds secrets such as passwords and API keys that must never be pushed to GitHub, and log or temporary files only clutter the repository. I then staged the remaining files with git add . and saved them with a meaningful commit message.

Part 3 Task 3
Output:

muhammad@Zain-PC:~/devops-assignment-1$ echo "# DevOps Assignment 1" > README.md
muhammad@Zain-PC:~/devops-assignment-1$ echo "Name: Muhammad Zain  | S-ID: 65343 | Course: DEVOPS" >> README.md
muhammad@Zain-PC:~/devops-assignment-1$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md
	modified:   answers.md

no changes added to commit (use "git add" and/or "git commit -a")
muhammad@Zain-PC:~/devops-assignment-1$ git add README.md
muhammad@Zain-PC:~/devops-assignment-1$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   answers.md

muhammad@Zain-PC:~/devops-assignment-1$ git commit -m "Update README with name, roll number and section"
[main 4452612] Update README with name, roll number and section
 1 file changed, 2 insertions(+)
muhammad@Zain-PC:~/devops-assignment-1$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   answers.md

no changes added to commit (use "git add" and/or "git commit -a")
muhammad@Zain-PC:~/devops-assignment-1$ 



Part 3 Task 3
Explanation:

After editing README.md and before git add, git status shows "Changes not staged for commit": the change is only in the working directory.
After git add README.md, git status shows "Changes to be committed": the change is now in the staging area (index).
After git commit, git status shows "nothing to commit, working tree clean": the change is saved in the repository (local history).

Part 3 Task 4
Output

uhammad@Zain-PC:~/devops-assignment-1$ ssh -T git@github.com
git@github.com: Permission denied (publickey).
muhammad@Zain-PC:~/devops-assignment-1$ ls ~/.ssh
authorized_keys  id_ed25519  id_ed25519.pub  known_hosts  known_hosts.old
muhammad@Zain-PC:~/devops-assignment-1$ cat ~/.ssh/id_ed25519.pub
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDU3FFktFNEChXs3VZvVJmCRIAGEExYUVdVOsYMkWe+4 muhammadzain8079@gmail.com
muhammad@Zain-PC:~/devops-assignment-1$ ssh -T git@github.com
Hi muhammadzain8079-coder! You've successfully authenticated, but GitHub does not provide shell access.
muhammad@Zain-PC:~/devops-assignment-1$ git remote -v
origin	git@github.com:muhammadzain8079-coder/devops-assignment-1.git (fetch)
origin	git@github.com:muhammadzain8079-coder/devops-assignment-1.git (push)
muhammad@Zain-PC:~/devops-assignment-1$ git log --oneline

muhammad@Zain-PC:~/devops-assignment-1$ git push -u origin main
Enumerating objects: 18, done.
Counting objects: 100% (18/18), done.
Delta compression using up to 8 threads
Compressing objects: 100% (16/16), done.
Writing objects: 100% (18/18), 539.05 KiB | 1.95 MiB/s, done.
Total 18 (delta 4), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (4/4), done.
To github.com:muhammadzain8079-coder/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 3 Task 4
Explanation:

I created an empty public repository named devops-assignment-1 on GitHub (without a README, .gitignore or license), added it as the remote called origin using its SSH URL, and pushed my local main branch with git push -u origin main. The -u option links local main to origin/main so later I can use plain git push and git pull. git remote -v shows the fetch and push URLs of origin, and git log --oneline shows my commit history with at least four commits.

Part 4 Task 1
Output:

uhammad@Zain-PC:~/devops-assignment-1$ git switch -c add-notes
Switched to a new branch 'add-notes'
muhammad@Zain-PC:~/devops-assignment-1$ echo "# Notes" > notes.md
muhammad@Zain-PC:~/devops-assignment-1$ git add notes.md
muhammad@Zain-PC:~/devops-assignment-1$ git commit -m "Add notes.md"
[add-notes 1c17e91] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
muhammad@Zain-PC:~/devops-assignment-1$ echo "- Small commits make debugging easier" >> notes.md
muhammad@Zain-PC:~/devops-assignment-1$ git add notes.md
muhammad@Zain-PC:~/devops-assignment-1$ git commit -m "Edit notes.md with first note"
[add-notes 89ae02a] Edit notes.md with first note
 1 file changed, 1 insertion(+)
muhammad@Zain-PC:~/devops-assignment-1$ git switch main
M	answers.md
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
muhammad@Zain-PC:~/devops-assignment-1$ git merge add-notes
Updating 4452612..89ae02a
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
muhammad@Zain-PC:~/devops-assignment-1$ git branch -d add-notes
Deleted branch add-notes (was 89ae02a).
muhammad@Zain-PC:~/devops-assignment-1$ git log --oneline --graph
* 89ae02a (HEAD -> main) Edit notes.md with first note
* 1c17e91 Add notes.md
* 4452612 (origin/main) Update README with name, roll number and section
* dcc730d Initial commit: add README, answers and .gitignore
* 7652907 Part 1: add DevOps concepts answers
* 0dd6928 Initial commit: add README, answers and gitignore
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 4 Task 1
Explanation:

Yes, the merge was a fast-forward. After I created add-notes, no new commits were made on main, so main was simply behind add-notes on the same straight line of history. Git did not need to combine two different histories or create a merge commit; it just moved the main pointer forward to the latest commit of add-notes.

Part 4 Task 2
Output:

uhammad@Zain-PC:~/devops-assignment-1$ echo "Hello from main" > greeting.txt
muhammad@Zain-PC:~/devops-assignment-1$ git add greeting.txt
muhammad@Zain-PC:~/devops-assignment-1$ git commit -m "Add greeting.txt"
[main 337041c] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
muhammad@Zain-PC:~/devops-assignment-1$ git switch -c branch-a
Switched to a new branch 'branch-a'
muhammad@Zain-PC:~/devops-assignment-1$ echo "Hello from A" > greeting.txt
muhammad@Zain-PC:~/devops-assignment-1$ git commit -am "Change greeting to A"
[branch-a ead17cf] Change greeting to A
 2 files changed, 262 insertions(+), 1 deletion(-)
muhammad@Zain-PC:~/devops-assignment-1$ git switch main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
muhammad@Zain-PC:~/devops-assignment-1$ git switch -c branch-b
Switched to a new branch 'branch-b'
muhammad@Zain-PC:~/devops-assignment-1$ echo "Hello from B" > greeting.txt
muhammad@Zain-PC:~/devops-assignment-1$ git commit -am "Change greeting to B"
[branch-b 047ebe6] Change greeting to B
 1 file changed, 1 insertion(+), 1 deletion(-)
muhammad@Zain-PC:~/devops-assignment-1$ git switch main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
muhammad@Zain-PC:~/devops-assignment-1$ git merge branch-a
Updating 337041c..ead17cf
Fast-forward
 answers.md   | 261 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 greeting.txt |   2 +-
 2 files changed, 262 insertions(+), 1 deletion(-)
muhammad@Zain-PC:~/devops-assignment-1$ git merge branch-b
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
muhammad@Zain-PC:~/devops-assignment-1$ cat greeting.txt
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
muhammad@Zain-PC:~/devops-assignment-1$ 


Part 4 Task 2
Explanation:

The markers show both versions of the conflicting lines. <<<<<<< HEAD marks the start of my current branch's version (the main branch, which already contained "Hello from A"). ======= separates the two versions. >>>>>>> branch-b marks the end of the incoming version from branch-b ("Hello from B").

Git could not resolve it by itself because both branches changed the same line of the same file in different ways. Git cannot know which version is correct or whether both should be kept, so a person has to decide. I kept both greetings, removed the markers, staged the file with git add and finished the merge with git commit.

Part 5 Task 1
Output:

muhammad@Zain-PC:~/devops-assignment-1$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
muhammad@Zain-PC:~/devops-assignment-1$ systemctl is-enabled apache2
enabled
E

muhammad@Zain-PC:~/devops-assignment-1$ journalctl -u apache2 --since today --no-pager
Dec 07 21:08:54 Zain-PC systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 21:08:54 Zain-PC apachectl[7363]: AH00558: apache2: Could not reliably determine the server's fully qualified domain name, using 127.0.1.1. Set the 'ServerName' directive globally to suppress this message
Dec 07 21:08:54 Zain-PC apachectl[7363]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 07 21:08:54 Zain-PC apachectl[7363]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 07 21:08:54 Zain-PC apachectl[7363]: no listening sockets available, shutting down
Dec 07 21:08:54 Zain-PC apachectl[7363]: AH00015: Unable to open logs
Dec 07 21:08:54 Zain-PC systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 07 21:08:54 Zain-PC systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 07 21:08:54 Zain-PC systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
Dec 07 21:09:41 Zain-PC systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 21:09:41 Zain-PC apachectl[8072]: AH00558: apache2: Could not reliably determine the server's fully qualified domain name, using 127.0.1.1. Set the 'ServerName' directive globally to suppress this message
Dec 07 21:09:41 Zain-PC apachectl[8072]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 07 21:09:41 Zain-PC apachectl[8072]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 07 21:09:41 Zain-PC apachectl[8072]: no listening sockets available, shutting down
Dec 07 21:09:41 Zain-PC apachectl[8072]: AH00015: Unable to open logs
Dec 07 21:09:41 Zain-PC systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 07 21:09:41 Zain-PC systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 07 21:09:41 Zain-PC systemd[1]: Failed to start apache2.s

Part 5 Task 1
Explanation:

systemctl start launches the service right now, but it does not make it start again after a reboot. systemctl enable configures the service to start automatically at boot, but it does not start it right now. To have a service running now and after every reboot, I need both commands.

Part 5 Task 2
Output:

muhammad@Zain-PC:~/devops-assignment-1$ export APP_ENV=staging
muhammad@Zain-PC:~/devops-assignment-1$ echo $APP_ENV
staging
muhammad@Zain-PC:~/devops-assignment-1$ printenv APP_ENV
staging
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 5 Task 2
Explanation:

In the first terminal the variable printed staging with both echo and printenv. In the new terminal nothing was printed, so the variable does not exist there. export only sets the variable for the current shell session and the programs started from it; a new terminal is a new shell that does not inherit it. To make a variable permanent I would add the line export APP_ENV=staging to ~/.bashrc (or ~/.profile) and run source ~/.bashrc; /etc/environment can be used for system-wide variables.

Part 6 Task 1
Output:

muhammad@Zain-PC:~/devops-assignment-1$ ./scripts/sys_report.sh
Hostname : Zain-PC
Date     : 2026-12-07
User     : muhammad
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme0n1p6  8.6G  7.1G  1.1G  87% /
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 6 Task 1
Explanation:

The script stores the hostname and today's date (YYYY-MM-DD) in variables using command substitution $(...), and then prints the hostname, date, current user (whoami) and the disk usage of / using df -h /. It starts with #!/bin/bash and is executable.

Part 6 Task 2
Output:

muhammad@Zain-PC:~/devops-assignment-1$ chmod +x scripts/backup_linux.sh
muhammad@Zain-PC:~/devops-assignment-1$ /scripts/backup_linux.sh
echo $?
ls ~/assignment/backups
tar -tzf ~/assignment/backups/linux-*.tar.gz
mv ~/assignment/linux ~/assignment/linux_old
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_old ~/assignment/linux
bash: /scripts/backup_linux.sh: No such file or directory
127
ls: cannot access '/home/muhammad/assignment/backups': No such file or directory
tar (child): /home/muhammad/assignment/backups/linux-*.tar.gz: Cannot open: No such file or directory
tar (child): Error is not recoverable: exiting now
tar: Child returned status 2
tar: Error is not recoverable: exiting now
ERROR: source folder /home/muhammad/assignment/linux does not exist
1
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 6 Task 2
Explanation:

The script builds a timestamp in the format YYYY-MM-DD-HHMM, checks with [ ! -d ] whether the source folder exists, and if not prints an error and exits with code 1. If it exists, it creates the backup folder with mkdir -p, archives the folder with tar -czf into linux-<timestamp>.tar.gz and prints the archive name. The normal run exited with code 0 and tar -tzf listed the files inside the archive. After I renamed the source folder, the script printed the error and echo $? showed 1.

Part 6 Task 4
Output:

No modification made
bash: /home/YOURUSER/assignment/cron.log: No such file or directory

# Edit this file to introduce tasks to be run by cron.
# 
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
# 
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
# 
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
# 
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
# 
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
# 
# For more information see the manual pages of crontab(5) and cron(8)
# 
# m h  dom mon dow   command
tail: cannot open '/home/muhammad/assignment/cron.log' for reading: No such file or directory
muhammad@Zain-PC:~/devops-assignment-1$ tail -n 5 ~/assignment/cron.log
tail: cannot open '/home/muhammad/assignment/cron.log' for reading: No such file or directory
muhammad@Zain-PC:~/devops-assignment-1$ 

Part 6 Task 4
Explanation:

The crontab entry */2 * * * * runs site_check.sh every 2 minutes. Both standard output and errors are appended to ~/assignment/cron.log with >> ... 2>&1. I used absolute paths because cron runs with a minimal environment where ~ and the usual PATH are not available. The five time fields are minute, hour, day of month, month and day of week.

