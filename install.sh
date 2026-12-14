#!/bin/sh
set -e
mkdir -p ~/.local/bin ~/.local/share/applications
cp "$(dirname "$0")/sysmon-tool" ~/.local/bin/sysmon-tool
chmod +x ~/.local/bin/sysmon-tool
cat > ~/.local/share/applications/sysmon-tool.desktop <<DESK
[Desktop Entry]
Type=Application
Name=占用
Comment=CPU 内存 显存占用与清理
Exec=$HOME/.local/bin/sysmon-tool
Icon=org.gnome.SystemMonitor
Terminal=false
Categories=System;Monitor;
DESK
echo "已安装，在应用列表搜「占用」"
