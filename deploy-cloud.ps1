# Bytebot 云部署脚本 (Windows PowerShell)
# 此脚本用于在 Windows 云服务器上部署 Bytebot

Write-Host "🚀 开始部署 Bytebot 到云端..." -ForegroundColor Green

# 检查 Docker 是否安装
try {
    docker --version | Out-Null
    Write-Host "✅ Docker 已安装" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker 未安装，请先安装 Docker Desktop" -ForegroundColor Red
    exit 1
}

# 检查 Docker Compose 是否可用
try {
    docker-compose --version | Out-Null
    Write-Host "✅ Docker Compose 已安装" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker Compose 未安装，请先安装 Docker Compose" -ForegroundColor Red
    exit 1
}

# 检查环境变量文件
if (-not (Test-Path "docker\.env")) {
    Write-Host "❌ 未找到 .env 文件，请先配置 API 密钥" -ForegroundColor Red
    Write-Host "请复制 docker\.env.example 到 docker\.env 并填入您的 API 密钥" -ForegroundColor Yellow
    exit 1
}

# 停止现有服务（如果存在）
Write-Host "🛑 停止现有服务..." -ForegroundColor Yellow
try {
    docker-compose -f docker/docker-compose.cloud.yml down --remove-orphans
} catch {
    Write-Host "ℹ️ 没有运行中的服务需要停止" -ForegroundColor Blue
}

# 拉取最新镜像
Write-Host "📥 拉取最新镜像..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose.cloud.yml pull

# 启动服务
Write-Host "🔄 启动服务..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose.cloud.yml up -d

# 等待服务启动
Write-Host "⏳ 等待服务启动..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# 检查服务状态
Write-Host "📊 检查服务状态..." -ForegroundColor Yellow
docker-compose -f docker/docker-compose.cloud.yml ps

# 获取服务器 IP
try {
    $ServerIP = (Invoke-RestMethod -Uri "https://ifconfig.me" -TimeoutSec 10).Trim()
} catch {
    try {
        $ServerIP = (Invoke-RestMethod -Uri "https://ipinfo.io/ip" -TimeoutSec 10).Trim()
    } catch {
        $ServerIP = "YOUR_SERVER_IP"
    }
}

Write-Host ""
Write-Host "✅ 部署完成！" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 访问地址：" -ForegroundColor Cyan
Write-Host "   主界面: http://$ServerIP" -ForegroundColor White
Write-Host "   API:   http://$ServerIP/api" -ForegroundColor White
Write-Host "   VNC:   http://$ServerIP/vnc" -ForegroundColor White
Write-Host ""
Write-Host "📝 注意事项：" -ForegroundColor Yellow
Write-Host "   1. 请确保服务器防火墙已开放 80 端口" -ForegroundColor White
Write-Host "   2. 如需 HTTPS，请配置 SSL 证书" -ForegroundColor White
Write-Host "   3. 建议使用域名并配置 DNS 解析" -ForegroundColor White
Write-Host ""
Write-Host "🔧 管理命令：" -ForegroundColor Cyan
Write-Host "   查看日志: docker-compose -f docker/docker-compose.cloud.yml logs -f" -ForegroundColor White
Write-Host "   停止服务: docker-compose -f docker/docker-compose.cloud.yml down" -ForegroundColor White
Write-Host "   重启服务: docker-compose -f docker/docker-compose.cloud.yml restart" -ForegroundColor White
Write-Host ""