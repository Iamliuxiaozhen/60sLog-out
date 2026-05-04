#  SPDX-License-Identifier: Apache License 2.0 
# Copyright (c) 2026 Olivery

#!/bin/bash
USER="{username}"
MESSAGE="Your session will be logged out in 60 seconds, please save your work!"
DELAY=60

# Send desktop notification
sudo -u $USER \
  DISPLAY=:0 \
  DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u $USER)/bus \
  notify-send -u critical -i dialog-warning \
  "System Notification" "$MESSAGE" -t $(($DELAY * 1000))

# Waiting for the user to save
echo "Waiting $DELAY s Let the user save work..."
sleep $DELAY

# Execute logout
sudo loginctl terminate-user $USER
