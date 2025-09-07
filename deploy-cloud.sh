#!/bin/bash

# Bytebot 云部署脚本
# 此脚本用于在云服务器上部署 Bytebot

set -e

echo "🚀 开始部署 Bytebot 到云端..."

# 检查 Docker 和 Docker Compose 是否安装
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装 Docker Compose"
    exit 1
fi

# 检查环境变量文件
if [ ! -f "docker/.env" ]; then
    echo "❌ 未找到 .env 文件，请先配置 API 密钥"
    echo "请复制 docker/.env.example 到 docker/.env 并填入您的 API 密钥"
    exit 1
fi

# 停止现有服务（如果存在）
echo "🛑 停止现有服务..."
docker-compose -f docker/docker-compose.cloud.yml down --remove-orphans || true

# 拉取最新镜像
echo "📥 拉取最新镜像..."
docker-compose -f docker/docker-compose.cloud.yml pull

# 启动服务
echo "🔄 启动服务..."
docker-compose -f docker/docker-compose.cloud.yml up -d

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 30

# 检查服务状态
echo "📊 检查服务状态..."
docker-compose -f docker/docker-compose.cloud.yml ps

# 获取服务器 IP
SERVER_IP=$(curl -s ifconfig.me || curl -s ipinfo.io/ip || echo "YOUR_SERVER_IP")

echo ""
echo "✅ 部署完成！"
echo ""
echo "🌐 访问地址："
echo "   主界面: http://${SERVER_IP}"
echo "   API:   http://${SERVER_IP}/api"
echo "   VNC:   http://${SERVER_IP}/vnc"
echo ""
echo "📝 注意事项："
echo "   1. 请确保服务器防火墙已开放 80 端口"
echo "   2. 如需 HTTPS，请配置 SSL 证书"
echo "   3. 建议使用域名并配置 DNS 解析"
echo ""
echo "🔧 管理命令："
echo "   查看日志: docker-compose -f docker/docker-compose.cloud.yml logs -f"
echo "   停止服务: docker-compose -f docker/docker-compose.cloud.yml down"
echo "   重启服务: docker-compose -f docker/docker-compose.cloud.yml restart"
echo ""