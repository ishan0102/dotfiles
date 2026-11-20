#!/bin/sh
# Ingestion is owned by engblogs.timer on the devbox. Keep this harmless
# for old crontabs; jobs/install.sh must not resurrect the Mac importer.
printf "%s\n" "engblogs moved to devbox: systemctl --user status engblogs.timer"
