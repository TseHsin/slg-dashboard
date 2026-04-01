#!/bin/bash

# SLG Dashboard 快速部署脚本
# 使用方法：./deploy.sh

set -e

echo "🦞 SLG 游戏数据看板 - Vercel 部署脚本"
echo "======================================"

# 检查是否安装 Git
if ! command -v git &> /dev/null; then
    echo "❌ 未检测到 Git，请先安装 Git"
    exit 1
fi

# 检查是否安装 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ 未检测到 Node.js，请先安装 Node.js"
    exit 1
fi

# 检查是否安装 Vercel CLI
if ! command -v vercel &> /dev/null; then
    echo "📦 正在安装 Vercel CLI..."
    npm install -g vercel
fi

echo ""
echo "✅ 环境检查通过"
echo ""

# 初始化 Git 仓库（如果还没有）
if [ ! -d ".git" ]; then
    echo "📝 初始化 Git 仓库..."
    git init
    git add .
    git commit -m "Initial commit: SLG dashboard"
fi

# 登录 Vercel
echo ""
echo "🔐 请登录 Vercel..."
vercel login

# 部署到预览环境
echo ""
echo "🚀 开始部署到预览环境..."
DEPLOY_URL=$(vercel --yes)

echo ""
echo "✅ 预览部署完成！"
echo "📍 访问链接：$DEPLOY_URL"

# 询问是否部署到生产环境
echo ""
read -p "是否部署到生产环境？(y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🌟 部署到生产环境..."
    vercel --prod
    echo ""
    echo "✅ 生产环境部署完成！"
fi

echo ""
echo "🎉 部署完成！"
echo ""
echo "📚 下一步:"
echo "   1. 在 Vercel 控制台配置环境变量（如需要接入 API）"
echo "   2. 查看 DEPLOYMENT.md 了解如何配置自定义域名"
echo "   3. 参考 DATA_SOURCES.md 选择并接入数据源"
echo ""
echo "🦞 有问题随时找我！"
