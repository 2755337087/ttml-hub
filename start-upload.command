#!/bin/bash
# 一键启动 TTML 上传服务并打开浏览器
# 双击本文件即可运行（macOS Terminal）

cd "/Users/robin/Documents/网页设计/TTML歌词站" || exit 1

# 后台启动上传服务
npm run upload &
SERVER_PID=$!

# 等待端口就绪（最多 15 秒）
for i in $(seq 1 30); do
  if curl -s -o /dev/null "http://127.0.0.1:4173"; then
    break
  fi
  sleep 0.5
done

# 打开浏览器
open "http://127.0.0.1:4173"

# 保持前台显示服务日志，Ctrl+C 或关闭终端窗口即可停止服务
wait $SERVER_PID
