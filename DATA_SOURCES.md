# 📊 SLG 数据源推荐报告

根据调研，以下是适合接入的 SLG 游戏数据源，按推荐程度排序：

---

## 🥇 推荐方案：点点数据 + 七麦数据组合

### 1️⃣ 点点数据（优先推荐）

**官网**: https://diandian.com/

**价格**:
- **免费版**: 基础榜单查询（适合测试）
- **VIP**: ¥6,800/年
- **企业版**: ¥29,800/年（推荐，含 API）

**优势**:
- ✅ **性价比高** - 比 Sensor Tower 便宜 70%+
- ✅ **数据全面** - 覆盖全球 170+ 国家，包含 SLG 品类细分
- ✅ **API 完善** - 提供下载量、收入预估、排名等核心指标
- ✅ **中文支持** - 国内团队，客服响应快
- ✅ **SLG 专长** - 对策略类游戏数据覆盖较好

**API 示例**:
```javascript
// 获取游戏列表
GET https://api.diandian.com/v1/games?category=strategy&region=global

// 获取单款游戏数据
GET https://api.diandian.com/v1/games/{game_id}/metrics?metrics=downloads,revenue,mau
```

**适用场景**: 中小团队、个人开发者、需要性价比高的数据源

---

### 2️⃣ 七麦数据

**官网**: https://www.qimai.cn/

**价格**:
- **VIP**: ¥4,680/年
- **SVIP**: ¥15,600/年
- **企业版**: ¥34,320/年

**优势**:
- ✅ **中国区数据最强** - 国内 9 大安卓市场 + App Store
- ✅ **价格便宜** - 入门门槛低
- ✅ **实时榜单** - 小时级更新
- ✅ **ASO 工具** - 附带关键词优化功能

**劣势**:
- ❌ 海外数据覆盖不如点点数据
- ❌ API 调用限制较多

**适用场景**: 主要关注中国市场、预算有限

---

## 🏢 企业级方案（预算充足可选）

### 3️⃣ Sensor Tower

**官网**: https://sensortower.com/

**价格**: 
- **企业定制** - 约 $50,000-$100,000/年（¥36 万 -72 万）

**优势**:
- ✅ **行业标杆** - 数据最准确、最权威
- ✅ **全球覆盖** - 所有主要市场
- ✅ **历史数据** - 可追溯多年数据
- ✅ **API 强大** - 支持高频调用、自定义指标

**劣势**:
- ❌ **价格昂贵** - 适合大公司
- ❌ **销售周期长** - 需要商务洽谈

**适用场景**: 大型游戏公司、投资机构、数据驱动型团队

---

### 4️⃣ data.ai（原 App Annie）

**官网**: https://www.data.ai/

**价格**: 
- **企业定制** - 约 $40,000-$80,000/年

**优势**:
- ✅ **老牌厂商** - 行业经验丰富
- ✅ **数据全面** - 收购 Sensor Tower 后更强
- ✅ **分析工具** - 内置强大的分析功能

**劣势**:
- ❌ 价格高
- ❌ 被 ST 收购后产品线整合中

---

## 💡 免费/低成本替代方案

### 5️⃣ 手动采集 + 公开数据

**数据源**:
- **Sensor Tower 博客** - 每月发布免费报告（https://sensortower-china.com/blog）
- **data.ai 博客** - 行业趋势报告
- **GameLook** - 行业资讯和数据报道
- **各公司财报** - 上市公司披露的真实数据

**优点**: 完全免费
**缺点**: 数据不实时、不系统、需要人工整理

**适用场景**: 初期验证、预算为零、只需宏观数据

---

### 6️⃣ 爬虫方案（技术向）

**目标网站**:
- 应用商店榜单（App Store、Google Play）
- 游戏论坛和社区
- 社交媒体提及量

**技术栈**:
- Python + Scrapy / Playwright
- 反爬处理（代理 IP、验证码识别）
- 数据存储（MySQL / MongoDB）

**法律风险**: ⚠️ 注意遵守 robots.txt 和使用条款

---

## 🎯 我的建议

根据你的需求（个人使用/小团队），推荐以下方案：

### 方案 A：高性价比（推荐）
**点点数据 VIP + 手动补充**
- 成本：¥6,800/年
- 满足 80% 需求
- 剩余 20% 用免费报告补充

### 方案 B：零成本启动
**完全免费方案**
- 成本：¥0
- 使用公开报告 + 手动记录
- 适合验证需求后再付费

### 方案 C：一步到位
**点点数据企业版**
- 成本：¥29,800/年
- 完整 API 访问
- 适合认真做这个项目

---

## 🔌 API 集成示例

选定数据源后，修改 `index.html` 中的 `fetchData()` 函数：

```javascript
async function fetchData() {
    const API_KEY = 'YOUR_API_KEY'; // 从环境变量读取
    
    try {
        // 以点点数据为例
        const response = await fetch('https://api.diandian.com/v1/games/strategy', {
            headers: {
                'Authorization': `Bearer ${API_KEY}`,
                'Content-Type': 'application/json'
            }
        });
        
        const data = await response.json();
        
        // 转换为前端格式
        allGames = data.games.map(game => ({
            name: game.name,
            publisher: game.developer,
            platform: game.platform, // ios/android
            region: game.region,     // cn/us/jp/kr
            downloads: parseInt(game.monthlyDownloads),
            revenue: parseFloat(game.monthlyRevenue),
            mau: parseInt(game.mau),
            rating: parseFloat(game.rating),
            reviews: parseInt(game.reviewCount),
            rank: parseInt(game.rank)
        }));
        
        filteredGames = [...allGames];
        updateStats();
        createCharts();
        updateTable();
        
    } catch (error) {
        console.error('数据加载失败:', error);
        alert('数据加载失败，请检查 API 配置');
    }
}
```

---

## 📞 联系方式

需要帮忙对接具体 API 或谈价格时，可以联系：

- **点点数据商务**: sales@diandian.com
- **七麦数据商务**: business@qimai.cn
- **Sensor Tower 销售**: 官网填写表单

---

## ⚠️ 注意事项

1. **数据准确性**: 所有第三方数据都是估算值，仅供参考
2. **API 限流**: 注意调用频率限制，避免被封禁
3. **数据安全**: API Key 不要暴露在客户端代码中
4. **合规使用**: 遵守数据源的使用条款，不要转售数据

---

选好后告诉我，我帮你完成 API 集成和部署！🦞
