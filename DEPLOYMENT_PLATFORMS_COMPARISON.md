# Bytebot 部署平台对比与方案

## ClawCloud Run - MCP 支持平台

### 平台特点
- ✅ **支持 MCP 开发和部署** <mcreference link="https://ap-southeast-1.run.claw.cloud/" index="1">1</mcreference>
- ✅ 云原生平台，支持 Docker 部署
- ✅ 提供可视化工作流
- ✅ 支持弹性伸缩
- ✅ 集成 GitOps 和 Kubernetes
- ✅ 支持一键部署和自定义域名

### 部署方式
1. **Kubernetes YAML 部署**（推荐）
   - 使用我们已创建的 `clawcloud-deploy.yml`
   - 支持完整的微服务架构
   - 包含 PostgreSQL、UI、Agent、Desktop 服务

2. **Docker 镜像部署**
   - 直接部署单个服务
   - 适合简单应用

### 访问地址
- 主域名：`https://ap-southeast-1.run.claw.cloud/`
- 部署后可获得自定义子域名

---

## 免费部署平台对比

### 1. Render <mcreference link="https://blog.boltops.com/2025/05/01/heroku-vs-render-vs-vercel-vs-fly-io-vs-railway-meet-blossom-an-alternative/" index="1">1</mcreference>

**免费额度：**
- ✅ 750 小时/月免费使用
- ✅ 免费静态网站托管
- ✅ 免费 PostgreSQL 数据库
- ⚠️ 免费数据库 90 天后删除
- ⚠️ 15 分钟无活动后服务停止
- ⚠️ 冷启动需要 50+ 秒

**优点：**
- 支持 Docker 部署
- Git 自动部署
- 支持 Blueprint (IaC)
- 文档完善

**缺点：**
- 付费版本昂贵（$19/月起）
- 免费版限制较多

### 2. Railway <mcreference link="https://alexfranz.com/posts/deploying-container-apps-2024/" index="2">2</mcreference>

**免费额度：**
- ✅ $5 免费试用额度
- ⚠️ 额度用完后服务停止
- ⚠️ 无持续免费计划

**优点：**
- GitHub 自动检测 Dockerfile
- 部署速度快
- 界面友好
- 支持环境变量

**缺点：**
- 免费额度有限
- 缺乏后台任务支持
- 存储功能较新

### 3. Fly.io <mcreference link="https://northflank.com/blog/flyio-alternatives" index="3">3</mcreference>

**免费额度：**
- ✅ 有限的免费使用
- ✅ 全球边缘部署
- ⚠️ 需要信用卡验证

**优点：**
- CLI 优先的工作流
- 全球分布式部署
- 性能优秀
- 支持 Docker

**缺点：**
- 学习曲线陡峭
- 定价复杂
- 插件生态有限
- 2024年停止GPU支持

### 4. Vercel <mcreference link="https://blog.boltops.com/2025/05/01/heroku-vs-render-vs-vercel-vs-fly-io-vs-railway-meet-blossom-an-alternative/" index="1">1</mcreference>

**免费额度：**
- ✅ 100,000 次调用/月
- ✅ 100 GB-小时/月
- ✅ 6,000 构建分钟/月
- ⚠️ 仅限非商业用途

**优点：**
- 前端应用专家
- Next.js 原生支持
- CDN 全球分发
- 无服务器架构

**缺点：**
- 主要面向前端
- 后端支持有限
- 付费版昂贵（$20/月起）

### 5. Zeabur <mcreference link="https://linux.do/t/topic/47662" index="5">5</mcreference>

**免费额度：**
- ✅ Serverless 免费使用
- ⚠️ 容器服务随时可能暂停
- ✅ 支持 Dockerfile 和 Docker 镜像

**优点：**
- 类似 Railway 的体验
- 支持大部分项目类型
- 基于 GCP
- 中文支持

**缺点：**
- 不支持 docker-compose
- 免费版限制较多

---

## 推荐部署方案

### 方案一：ClawCloud Run（推荐）
**适合场景：** 需要 MCP 支持、完整功能、生产环境

**部署步骤：**
1. 使用已创建的 `clawcloud-deploy.yml`
2. 配置 API 密钥到 `clawcloud-secrets.yml`
3. 运行 `deploy-to-clawcloud.ps1` 脚本
4. 访问 `https://your-app.ap-southeast-1.run.claw.cloud/`

### 方案二：Render（免费测试）
**适合场景：** 开发测试、学习使用、短期项目

**特点：**
- 750 小时免费使用
- 支持完整的 Docker 部署
- 90 天数据库使用期

### 方案三：Railway（快速部署）
**适合场景：** 快速原型、短期演示

**特点：**
- $5 免费额度
- 部署速度快
- 界面友好

---

## 成本对比

| 平台 | 免费额度 | 付费起价 | 适用场景 |
|------|----------|----------|----------|
| ClawCloud Run | 未知 | 未知 | MCP 应用、生产环境 |
| Render | 750h/月 | $19/月 | 开发测试 |
| Railway | $5 试用 | 按用量 | 快速原型 |
| Fly.io | 有限免费 | 按用量 | 全球应用 |
| Vercel | 10万调用/月 | $20/月 | 前端应用 |
| Zeabur | Serverless | 按用量 | 中文用户 |

---

## 部署建议

### 立即可用的选择
1. **ClawCloud Run** - 如果需要 MCP 支持和完整功能
2. **Render** - 如果需要免费测试环境
3. **Railway** - 如果需要快速部署演示

### 注意事项
- 所有免费平台都有限制，生产环境建议使用付费服务
- 数据备份很重要，特别是使用免费数据库时
- 考虑域名和 SSL 证书的配置
- 监控应用性能和可用性

### 下一步
我将为您创建 Render 和 Railway 的具体部署配置文件，让您可以快速在这些平台上部署 Bytebot。