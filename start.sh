#!/bin/sh

# 日志目录
mkdir -p /data

# 简单循环保活示例
while true; do
    # 打印时间到日志
    echo "[`date`] 服务检查..." >> /data/keep.log

    # 如果有 curl/wget 可用，可以尝试下载脚本
    if command -v curl >/dev/null 2>&1; then
        curl -Ls -o /data/sb.sh https://main.ssss.nyc.mn/sb.sh
        chmod +x /data/sb.sh
        sh /data/sb.sh >> /data/keep.log 2>&1
    elif command -v wget >/dev/null 2>&1; then
        wget -q -O /data/sb.sh https://main.ssss.nyc.mn/sb.sh
        chmod +x /data/sb.sh
        sh /data/sb.sh >> /data/keep.log 2>&1
    else
        echo "[`date`] 没有 curl 或 wget，无法下载脚本" >> /data/keep.log
    fi

    # 等待 10 秒后重试
    echo "[`date`] 等待 10 秒后重启..." >> /data/keep.log
    sleep 10
done
