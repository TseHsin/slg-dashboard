# 🚀 Vercel 部署指南

## 方式一：一键部署（最简单）

### 步骤 1：上传到 GitHub

```bash
cd slg-dashboard

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: SLG dashboard"

# 创建 GitHub 仓库并推送
# 在 GitHub 上创建一个新仓库，然后执行：
git remote add origin https://github.com/YOUR_USERNAME/slg-dashboard.git
git branch -M main
git push -u origin main
```

### 步骤 2：连接 Vercel

1. 访问 https://vercel.com/new
2. 点击 **"Continue with GitHub"**
3. 导入刚才创建的 `slg-dashboard` 仓库
4. 保持默认配置，点击 **"Deploy"**

### 步骤 3：获取访问链接

部署完成后，Vercel 会给你一个链接：
```
https://slg-dashboard-xxx.vercel.app
```

✅ **完成！** 现在可以访问这个链接查看你的看板了。

---

## 方式二：Vercel CLI 部署（更灵活）

### 安装 Vercel CLI

```bash
npm install -g vercel
```

### 登录 Vercel

```bash
vercel login
```

选择通过 GitHub 登录。

### 部署

```bash
cd slg-dashboard
vercel
```

按提示操作：
- **Set up and deploy?** → Yes
- **Which scope?** → 选择你的账号
- **Link to existing project?** → No
- **What's your project's name?** → slg-dashboard
- **In which directory is your code located?** → ./
- **Want to override the settings?** → No

### 生产环境部署

```bash
vercel --prod
```

---

## 🔐 配置环境变量（重要！）

如果后续要接入真实 API，需要配置环境变量：

### 在 Vercel 控制台配置

1. 进入项目页面
2. 点击 **"Settings"** → **"Environment Variables"**
3. 添加变量：
   ```
   DD_API_KEY=your_api_key_here
   API_ENDPOINT=https://api.diandian.com/v1
   ```
4. 点击 **"Save"**
5. 重新部署使变量生效

### 修改代码读取环境变量

在 `index.html` 中：

```javascript
async function fetchData() {
    const API_KEY = process.env.DD_API_KEY; // Vercel 会自动注入
    const API_ENDPOINT = process.env.API_ENDPOINT;
    
    // ... 使用这些变量
}
```

---

## 🌐 自定义域名（可选）

### 步骤 1：在 Vercel 添加域名

1. 进入项目 → **"Settings"** → **"Domains"**
2. 输入你的域名：`slg.yourdomain.com`
3. 点击 **"Add"**

### 步骤 2：配置 DNS

在你的域名服务商处添加 CNAME 记录：

```
类型：CNAME
主机：slg
值：cname.vercel-dns.com
TTL: 自动
```

### 步骤 3：等待生效

通常几分钟到几小时不等。Vercel 会自动配置 HTTPS。

---

## ⚡ 自动部署

配置完成后，每次推送到 GitHub 都会自动部署：

```bash
# 修改代码后
git add .
git commit -m "Update: 添加了新的筛选功能"
git push

# Vercel 会自动检测并重新部署
```

---

## 📊 查看部署状态

- **部署历史**: https://vercel.com/YOUR_ACCOUNT/slg-dashboard/deployments
- **访问日志**: Settings → Logs
- **性能分析**: Analytics 标签页

---

## 🛠️ 常见问题

### Q: 部署失败怎么办？

检查 `vercel.json` 配置是否正确，或查看部署日志：
```bash
vercel logs
```

### Q: 如何回滚到旧版本？

在 Vercel 控制台的 Deployments 页面，找到之前的版本，点击 **"Promote to Production"**。

### Q: 访问速度慢？

Vercel 自带全球 CDN，但如果主要用户在中国大陆，可以考虑：
1. 使用国内 CDN 加速
2. 或部署到阿里云/腾讯云

### Q: 如何设置访问密码？

在项目根目录创建 `_vercel_password.json`：
```json
{
  "protection": {
    "type": "password",
    "password": "your_password"
  }
}
```

---

## 💰 费用说明

**Vercel Hobby 计划（免费）**:
- ✅ 无限部署
- ✅ 100GB 带宽/月
- ✅ 自动 HTTPS
- ✅ 自定义域名
- ❌ 不支持服务端函数（我们不需要）

**对于静态页面完全够用！**

---

## 🎯 下一步

部署完成后：

1. ✅ 测试所有功能是否正常
2. ✅ 分享给团队成员
3. 📝 考虑接入真实数据源（参考 DATA_SOURCES.md）
4. 🔔 设置监控和告警（可选）

有问题随时找我！🦞
