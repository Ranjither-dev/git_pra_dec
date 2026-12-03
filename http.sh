
#!/bin/bash

# Check whether httpd service is active

if systemctl is-active --quiet httpd
then
    echo "HTTPD service is already running."
else
    echo "HTTPD service is inactive. Starting service..."

    systemctl start httpd

    if systemctl is-active --quiet httpd
    then
        echo "HTTPD service started successfully."
    else
        echo "ERROR: Failed to start HTTPD service."
        exit 1
    fi
fi

# Enable HTTPD service at boot

systemctl enable httpd

if systemctl is-enabled --quiet httpd
then
    echo "HTTPD service is enabled at boot."
else
    echo "ERROR: Failed to enable HTTPD service."
    exit 1
fi

echo "HTTPD service verification completed."
