#!/usr/bin/env bash
set -e

if pgrep -x Xvfb >/dev/null; then
    echo "Virtual display already running."
else
    nohup Xvfb :1 -screen 0 1600x900x24 \
      -ac +extension GLX +render -noreset \
      >/tmp/xvfb.log 2>&1 &
fi

export DISPLAY=:1
sleep 2

if ! pgrep -f "xfce4-session" >/dev/null; then
    nohup dbus-launch --exit-with-session startxfce4 \
      >/tmp/xfce.log 2>&1 &
fi

if ! pgrep -f "x11vnc.*5900" >/dev/null; then
    nohup x11vnc -display :1 -forever -shared \
      -rfbport 5900 -nopw -localhost \
      >/tmp/x11vnc.log 2>&1 &
fi

if ! pgrep -f "websockify.*6080" >/dev/null; then
    nohup websockify --web=/usr/share/novnc/ \
      6080 localhost:5900 \
      >/tmp/websockify.log 2>&1 &
fi

echo "Linux desktop startup requested."
