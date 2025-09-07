# Bytebot ClawCloud Run 部署指南

本指南将帮助您在 ClawCloud Run 平台上部署 Bytebot 应用。

## 前置要求

1. ClawCloud Run 账户
2. API 密钥（Anthropic Claude、OpenAI、Google Gemini 中至少一个）
3. Git 仓库（可选，用于 GitOps 部署）

## 部署方式

### 方式一：通过 ClawCloud Run 控制台部署

#### 步骤 1：准备 API 密钥

1. 编辑 `clawcloud-secrets.yml` 文件
2. 在 `stringData` 部分填入您的实际 API 密钥：

```yaml
stringData:
  anthropic-api-key: "sk-ant-your-actual-key-here"
  openai-api-key: "sk-your-actual-openai-key-here"
  gemini-api-key: "your-actual-gemini-key-here"
```

#### 步骤 2：登录 ClawCloud Run

1. 访问 [https://ap-southeast-1.run.claw.cloud/](https://ap-southeast-1.run.claw.cloud/)
2. 登录您的账户
3. 进入应用部署页面

#### 步骤 3：创建新应用

1. 点击 "创建新应用" 或 "Deploy New App"
2. 选择 "从 Kubernetes YAML 部署" 选项
3. 应用名称：`bytebot`
4. 选择区域：`ap-southeast-1`（亚太地区）

#### 步骤 4：上传配置文件

1. 首先上传 `clawcloud-secrets.yml`（API 密钥配置）
2. 然后上传 `clawcloud-deploy.yml`（主要部署配置）

#### 步骤 5：配置域名

1. 在部署完成后，ClawCloud Run 会自动分配一个域名
2. 您的 Bytebot 将可通过以下地址访问：
   - 主界面：`https://your-app-name.ap-southeast-1.run.claw.cloud/`
   - API 接口：`https://your-app-name.ap-southeast-1.run.claw.cloud/api`
   - VNC 桌面：`https://your-app-name.ap-southeast-1.run.claw.cloud/vnc`

### 方式二：通过 Docker 镜像部署

#### 步骤 1：选择 Docker 部署

1. 在 ClawCloud Run 控制台选择 "从 Docker 镜像部署"
2. 依次部署以下镜像：

**PostgreSQL 数据库：**
- 镜像：`postgres:16-alpine`
- 端口：`5432`
- 环境变量：
  - `POSTGRES_PASSWORD=postgres`
  - `POSTGRES_USER=postgres`
  - `POSTGRES_DB=bytebotdb`

**Bytebot Desktop：**
- 镜像：`ghcr.io/bytebot-ai/bytebot-desktop:edge`
- 端口：`9990`
- 资源：CPU 2核，内存 4GB
- 特权模式：启用

**Bytebot Agent：**
- 镜像：`ghcr.io/bytebot-ai/bytebot-agent:edge`
- 端口：`9991`
- 环境变量：
  - `DATABASE_URL=postgresql://postgres:postgres@bytebot-postgres:5432/bytebotdb`
  - `BYTEBOT_DESKTOP_BASE_URL=http://bytebot-desktop:9990`
  - `ANTHROPIC_API_KEY=your-key`
  - `GEMINI_API_KEY=your-key`

**Bytebot UI：**
- 镜像：`ghcr.io/bytebot-ai/bytebot-ui:edge`
- 端口：`9992`
- 环境变量：
  - `BYTEBOT_AGENT_BASE_URL=http://bytebot-agent:9991`
  - `BYTEBOT_DESKTOP_VNC_URL=http://bytebot-desktop:9990/websockify`

## 访问应用

部署完成后，您可以通过以下方式访问 Bytebot：

- **主界面**：`https://your-app-name.ap-southeast-1.run.claw.cloud/`
- **API 文档**：`https://your-app-name.ap-southeast-1.run.claw.cloud/api/docs`
- **VNC 桌面**：`https://your-app-name.ap-southeast-1.run.claw.cloud/vnc`

## 配置说明

### 资源配置

- **PostgreSQL**：512MB 内存，0.25 CPU
- **Bytebot Desktop**：4GB 内存，2 CPU（需要较高资源）
- **Bytebot Agent**：2GB 内存，1 CPU
- **Bytebot UI**：1GB 内存，0.5 CPU

### 网络配置

- 所有服务通过内部网络通信
- 只有 UI 服务对外暴露（通过 Ingress）
- 支持 HTTPS 自动证书

### 存储配置

- PostgreSQL 数据存储在临时卷中
- 如需持久化，请配置 PVC（持久卷声明）

## 故障排除

### 常见问题

1. **服务启动失败**
   - 检查资源配置是否足够
   - 确认 API 密钥配置正确
   - 查看容器日志

2. **无法访问界面**
   - 确认 Ingress 配置正确
   - 检查域名解析
   - 验证防火墙设置

3. **API 调用失败**
   - 检查 API 密钥是否有效
   - 确认网络连接正常
   - 查看 Agent 服务日志

### 查看日志

在 ClawCloud Run 控制台中：
1. 进入应用详情页
2. 选择对应的服务
3. 点击 "日志" 标签页
4. 查看实时日志输出

### 扩容和监控

- ClawCloud Run 支持自动扩容
- 可以设置 CPU 和内存使用率阈值
- 提供详细的监控指标和告警

## 成本优化

1. **按需付费**：ClawCloud Run 采用按使用量计费
2. **自动休眠**：可配置空闲时自动休眠以节省成本
3. **资源调优**：根据实际使用情况调整资源配置

## 安全建议

1. **API 密钥管理**：使用 Secret 存储敏感信息
2. **网络隔离**：配置适当的网络策略
3. **访问控制**：设置 IP 白名单（如需要）
4. **定期更新**：保持镜像版本最新

## 支持

如遇到问题，请：
1. 查看 ClawCloud Run 官方文档
2. 联系 ClawCloud Run 技术支持
3. 参考 Bytebot 官方文档

---

**注意**：本部署配置适用于生产环境，如需开发环境配置，请相应调整资源限制和副本数量。