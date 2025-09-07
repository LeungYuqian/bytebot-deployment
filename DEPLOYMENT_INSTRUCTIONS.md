# Bytebot 部署说明

## 项目已成功推送到GitHub

**GitHub仓库地址：** https://github.com/LeungYuqian/bytebot-deployment

## 推荐部署方式

### 1. ClawCloud Run 部署（推荐）

ClawCloud Run 是专门支持MCP开发和部署的云原生平台，最适合部署Bytebot。

**部署步骤：**

1. **访问 ClawCloud Run 控制台**
   - 地址：https://ap-southeast-1.run.claw.cloud/
   - 注册并登录账户

2. **准备API密钥**
   - 编辑 `clawcloud-secrets.yml` 文件
   - 填入您的实际API密钥（Anthropic Claude、OpenAI、Google Gemini中至少一个）

3. **创建新应用**
   - 点击"创建新应用"
   - 选择"从 Kubernetes YAML 部署"
   - 应用名称：`bytebot`
   - 选择区域：`ap-southeast-1`

4. **上传配置文件**
   - 先上传 `clawcloud-secrets.yml`
   - 再上传 `clawcloud-deploy.yml`

5. **获取访问地址**
   - 部署完成后，您将获得类似以下的访问地址：
   - 主界面：`https://your-app-name.ap-southeast-1.run.claw.cloud/`
   - API接口：`https://your-app-name.ap-southeast-1.run.claw.cloud/api`

### 2. Railway 部署（一键部署）

如果您想要快速部署，可以使用Railway的一键部署功能：

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/bytebot?referralCode=L9lKXQ)

### 3. 本地Docker部署

如果您想在本地运行：

```bash
# 克隆仓库
git clone https://github.com/LeungYuqian/bytebot-deployment.git
cd bytebot-deployment

# 使用Docker Compose启动
docker-compose -f docker/docker-compose.yml up -d

# 访问地址
# UI界面：http://localhost:9992
# Desktop环境：http://localhost:9990
# Agent API：http://localhost:9991
```

## 项目特点

- **AI桌面代理**：具有完整虚拟桌面环境的AI助手
- **多应用支持**：可以使用浏览器、办公软件、IDE等各种应用
- **文件管理**：拥有独立的文件系统，可以下载和组织文件
- **密码管理**：支持登录网站和应用程序
- **复杂工作流**：可以完成跨多个程序的复杂任务

## 技术栈

- **前端**：Next.js + React
- **后端**：NestJS + Node.js
- **数据库**：PostgreSQL
- **容器化**：Docker + Docker Compose
- **桌面环境**：Linux桌面 + noVNC

## 支持与文档

- **官方网站**：https://bytebot.ai
- **文档**：https://docs.bytebot.ai
- **Discord社区**：https://discord.com/invite/d9ewZkWPTP
- **Twitter**：https://x.com/bytebot_ai

---

**注意**：部署完成后，请根据您选择的平台获取相应的访问地址。