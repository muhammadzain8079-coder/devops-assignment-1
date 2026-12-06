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



