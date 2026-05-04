#  SPDX-License-Identifier: Apache License 2.0 
# Copyright (c) 2026 Oliver

#!/bin/bash
USER="{username}"
MESSAGE="您的会话将在60秒后注销，请保存工作！"
DELAY=60

# 发送桌面通知
sudo -u $USER \
  DISPLAY=:0 \
  DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u $USER)/bus \
  notify-send -u critical -i dialog-warning \
  "系统通知" "$MESSAGE" -t $(($DELAY * 1000))

# 等待用户保存
echo "等待 $DELAY 秒让用户保存工作..."
sleep $DELAY

# 执行注销
sudo loginctl terminate-user $USER
