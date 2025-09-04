#!/bin/bash

# 确保日志目录存在
mkdir -p /data

# 循环保活
while true; do
    echo "[$(date)] 启动服务..." >> /data/keep.log

    # 下载最新 sb.sh
    curl -Ls -o /data/sb.sh https://main.ssss.nyc.mn/sb.sh
    chmod +x /data/sb.sh

    # 启动节点
    ARGO_PORT=$ARGO_PORT \
    NEZHA_SERVER=$NEZHA_SERVER \
    NEZHA_KEY=$NEZHA_KEY \
    UUID=$UUID \
    ARGO_DOMAIN=$ARGO_DOMAIN \
    ARGO_AUTH=$ARGO_AUTH \
    bash /data/sb.sh >> /data/keep.log 2>&1

    echo "[$(date)] 服务退出，10 秒后重启" >> /data/keep.log
    sleep 10
done
