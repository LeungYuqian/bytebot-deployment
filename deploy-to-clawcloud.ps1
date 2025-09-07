# Bytebot ClawCloud Run 一键部署脚本
# 此脚本帮助您快速在 ClawCloud Run 平台部署 Bytebot

param(
    [Parameter(Mandatory=$true)]
    [string]$AppName,
    
    [Parameter(Mandatory=$false)]
    [string]$AnthropicApiKey = "",
    
    [Parameter(Mandatory=$false)]
    [string]$OpenAiApiKey = "",
    
    [Parameter(Mandatory=$false)]
    [string]$GeminiApiKey = ""
)

Write-Host "🚀 开始部署 Bytebot 到 ClawCloud Run..." -ForegroundColor Green
Write-Host "应用名称: $AppName" -ForegroundColor Cyan

# 检查是否至少提供了一个 API 密钥
if ([string]::IsNullOrEmpty($AnthropicApiKey) -and [string]::IsNullOrEmpty($OpenAiApiKey) -and [string]::IsNullOrEmpty($GeminiApiKey)) {
    Write-Host "❌ 错误：至少需要提供一个 API 密钥" -ForegroundColor Red
    Write-Host "使用方法：" -ForegroundColor Yellow
    Write-Host "  .\deploy-to-clawcloud.ps1 -AppName 'my-bytebot' -GeminiApiKey 'your-key'" -ForegroundColor White
    exit 1
}

# 创建临时的 secrets 文件
$secretsContent = @"
apiVersion: v1
kind: Secret
metadata:
  name: bytebot-secrets
type: Opaque
stringData:
"@

if (![string]::IsNullOrEmpty($AnthropicApiKey)) {
    $secretsContent += "`n  anthropic-api-key: `"$AnthropicApiKey`""
}

if (![string]::IsNullOrEmpty($OpenAiApiKey)) {
    $secretsContent += "`n  openai-api-key: `"$OpenAiApiKey`""
}

if (![string]::IsNullOrEmpty($GeminiApiKey)) {
    $secretsContent += "`n  gemini-api-key: `"$GeminiApiKey`""
}

# 写入临时 secrets 文件
$secretsFile = "temp-secrets-$AppName.yml"
$secretsContent | Out-File -FilePath $secretsFile -Encoding UTF8

Write-Host "✅ 已生成 API 密钥配置文件: $secretsFile" -ForegroundColor Green

# 更新部署文件中的域名
$deployContent = Get-Content "clawcloud-deploy.yml" -Raw
$deployContent = $deployContent -replace "bytebot\.ap-southeast-1\.run\.claw\.cloud", "$AppName.ap-southeast-1.run.claw.cloud"

$deployFile = "temp-deploy-$AppName.yml"
$deployContent | Out-File -FilePath $deployFile -Encoding UTF8

Write-Host "✅ 已生成部署配置文件: $deployFile" -ForegroundColor Green

Write-Host ""
Write-Host "📋 部署步骤：" -ForegroundColor Cyan
Write-Host "1. 访问 ClawCloud Run 控制台: https://ap-southeast-1.run.claw.cloud/" -ForegroundColor White
Write-Host "2. 登录您的账户" -ForegroundColor White
Write-Host "3. 点击 '创建新应用' 或 'Deploy New App'" -ForegroundColor White
Write-Host "4. 选择 '从 Kubernetes YAML 部署'" -ForegroundColor White
Write-Host "5. 应用名称填入: $AppName" -ForegroundColor Yellow
Write-Host "6. 先上传 API 密钥文件: $secretsFile" -ForegroundColor Yellow
Write-Host "7. 再上传部署配置文件: $deployFile" -ForegroundColor Yellow
Write-Host "8. 点击 '部署' 按钮" -ForegroundColor White

Write-Host ""
Write-Host "🌐 部署完成后的访问地址：" -ForegroundColor Cyan
Write-Host "   主界面: https://$AppName.ap-southeast-1.run.claw.cloud/" -ForegroundColor Green
Write-Host "   API:   https://$AppName.ap-southeast-1.run.claw.cloud/api" -ForegroundColor Green
Write-Host "   VNC:   https://$AppName.ap-southeast-1.run.claw.cloud/vnc" -ForegroundColor Green

Write-Host ""
Write-Host "📝 注意事项：" -ForegroundColor Yellow
Write-Host "   • 部署可能需要 5-10 分钟时间" -ForegroundColor White
Write-Host "   • 首次启动可能较慢，请耐心等待" -ForegroundColor White
Write-Host "   • 如遇问题，请查看 ClawCloud Run 控制台的日志" -ForegroundColor White

Write-Host ""
Write-Host "🔧 管理命令（在 ClawCloud Run 控制台中）：" -ForegroundColor Cyan
Write-Host "   • 查看日志：应用详情 -> 服务 -> 日志" -ForegroundColor White
Write-Host "   • 重启服务：应用详情 -> 服务 -> 重启" -ForegroundColor White
Write-Host "   • 扩容服务：应用详情 -> 服务 -> 扩容" -ForegroundColor White

Write-Host ""
Write-Host "✨ 部署配置文件已准备完成！请按照上述步骤在 ClawCloud Run 控制台进行部署。" -ForegroundColor Green

# 询问是否要清理临时文件
$cleanup = Read-Host "是否要清理临时文件？(y/N)"
if ($cleanup -eq 'y' -or $cleanup -eq 'Y') {
    Remove-Item $secretsFile -ErrorAction SilentlyContinue
    Remove-Item $deployFile -ErrorAction SilentlyContinue
    Write-Host "🧹 临时文件已清理" -ForegroundColor Green
} else {
    Write-Host "📁 临时文件保留在当前目录，您可以手动删除" -ForegroundColor Blue
}