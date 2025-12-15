# Make script executable
chmod +x csv2db.sh
chmod +x cp-access-logs.sh
chmod +x cron-job.sh


# Set up cron job to run the ETL script every minute
echo "Setting up cron job to run ETL script every minute"


# Run the script every minute using cron
echo "1 * * * * /bin/bash /workspaces/etl_network_toolbox/csv2db.sh >> /workspaces/etl_network_toolbox/cron-log.txt 2>&1" | crontab -
echo "1 * * * * /bin/bash /workspaces/etl_network_toolbox/cp-access-logs.sh >> /workspaces/etl_network_toolbox/cron-log.txt 2>&1" | crontab -

# Verify cron job is set
crontab -l