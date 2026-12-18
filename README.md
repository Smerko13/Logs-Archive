Log Archive Tool - Project #2
-----------------------------

What does this script do?
Servers fill up with logs, and a basic sysadmin job is compressing old ones so they're kept but take less space.

How to run it:
* Run as `./log-archive.sh <log-directory>`, for example `./log-archive.sh /var/log`.
  This executes the following steps:
    1. Compresses the directory into a `.tar.gz` named with the date and time, like       `logs_archive_20261212_203500.tar.gz`.
    2. Saves the archive in a separate folder (`~/log-archives`), creating that folder if it doesn't exist.
    3. Adds a line to a log file inside that folder each time it runs, recording when it ran and which archive it  made. An example line: 
    'Log archive: logs_archive_20261212_203500.tar.gz moved to ~/log-archives'

More Options:
  1. Running `./log-archive.sh -d <days>` deletes archives older than that many days.

Adding the script as a cron job to run every day at midnight:
  1. crontab -e
  2. add the following line to the crontab file:
  3. 0 0 * * * /path/to/log-archive.sh /path/to/logs/directory
  4. This will run the script every day at midnight and archive the logs from the specified directory.

