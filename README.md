# SLG 游戏数据统计看板

## 📋 项目说明

这是一个用于统计和展示市面上 SLG（策略类）游戏数据的可视化看板。

## ✨ 功能特性

- **多维度数据统计**：下载量、营收、用户活跃、评分、排名
- **实时数据刷新**：支持手动刷新数据
- **筛选过滤**：按平台（iOS/Android）、地区、游戏名称筛选
- **图表可视化**：柱状图、雷达图、饼图展示
- **详细数据表格**：完整的游戏数据列表

## 🚀 快速开始

### 方式一：直接打开
```bash
# 在浏览器中直接打开
open index.html
# 或者
start index.html  # Windows
```

### 方式二：本地服务器
```bash
# 使用 Python 启动本地服务器
python3 -m http.server 8000

# 访问 http://localhost:8000
```

### 方式三：使用 Live Server（VS Code）
1. 安装 Live Server 扩展
2. 右键 index.html → "Open with Live Server"

## 🔌 接入真实数据

当前使用的是**模拟数据**。要接入真实数据源，需要修改 `index.html` 中的 `fetchData()` 函数：

### 推荐数据源

1. **Sensor Tower** (付费)
   - API: https://sensortower.com/api
   - 提供下载量、营收估算等

2. **data.ai** (原 App Annie, 付费)
   - API: https://www.data.ai/en/about/data-api/
   - 全面的应用商店数据

3. **七麦数据** (部分免费)
   - API: https://www.qimai.cn/
   - 中国区应用商店数据

4. **点点数据** (部分免费)
   - API: https://diandian.com/
   - 全球应用商店数据

### 修改示例

```javascript
async function fetchData() {
    try {
        // 替换为你的 API 端点
        const response = await fetch('https://your-api.com/slg-games', {
            headers: {
                'Authorization': 'Bearer YOUR_API_KEY'
            }
        });
        allGames = await response.json();
        
        filteredGames = [...allGames];
        updateStats();
        createCharts();
        updateTable();
    } catch (error) {
        console.error('数据加载失败:', error);
    }
}
```

### 数据格式要求

API 应返回如下格式的 JSON 数组：

```json
[
  {
    "name": "游戏名称",
    "publisher": "厂商",
    "platform": "ios|android",
    "region": "cn|us|jp|kr",
    "downloads": 2500000,
    "revenue": 45000000,
    "mau": 8500000,
    "rating": 4.6,
    "reviews": 125000,
    "rank": 1
  }
]
```

## 🛠️ 自定义配置

### 修改主题色
编辑 CSS 中的渐变色：
```css
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
```

### 添加更多图表
在 `charts-grid` div 中添加新的 `chart-card`，并在 JS 中创建对应的 Chart.js 实例。

### 扩展筛选条件
在 `controls` div 中添加新的 `<select>` 或 `<input>`，并更新 `filterData()` 函数。

## 📊 图表库

本项目使用 [Chart.js](https://www.chartjs.org/) 进行数据可视化。

## ⚠️ 注意事项

1. **数据准确性**：第三方数据源的估算值仅供参考
2. **API 限制**：注意各数据源的调用频率限制
3. **跨域问题**：如需直接调用 API，可能需要配置 CORS 或使用代理
4. **数据安全**：不要在客户端代码中硬编码 API Key，建议通过后端中转

## 📝 后续优化建议

- [ ] 添加数据导出功能（Excel/CSV）
- [ ] 增加历史趋势对比
- [ ] 支持自定义时间范围
- [ ] 添加游戏详情页
- [ ] 实现自动定时刷新
- [ ] 接入多个数据源并对比
- [ ] 添加用户登录和数据收藏功能

## 🦞 技术支持

有问题随时找我～
