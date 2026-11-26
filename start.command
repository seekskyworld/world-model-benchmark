#!/bin/bash
# 双击运行：在本机 8796 端口打开四方对比总入口与 3 个可游玩 3D 网页
cd "$(dirname "$0")"
(sleep 1; open "http://127.0.0.1:8796/index.html") &
python3 -m http.server 8796 --bind 127.0.0.1
