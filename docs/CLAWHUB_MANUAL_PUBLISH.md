# 📦 ClawHub 手动发布完整指南

## 🎯 发布方式

由于 ClawHub 登录需要浏览器交互，我们提供**两种手动发布方式**：

---

## 方式 1: 通过 ClawHub 网站发布（推荐）

### 步骤 1: 准备发布包

```bash
# 进入项目目录
cd /workspace/projects/workspace/hotel-competitor-skill

# 创建发布包（排除不必要的文件）
./scripts/create_release_package.sh
```

### 步骤 2: 访问 ClawHub 网站

1. 打开浏览器访问：**https://clawhub.com**
2. 登录你的账号
3. 进入「创作者中心」或「Publish Skill」
4. 上传发布包

### 步骤 3: 填写发布信息

**基本信息**:
```
名称：hotel-competitor-skill
版本：1.0.0
描述：酒店竞争分析 SKILL - 面向 OpenClaw 生态的酒店行业垂直技能
分类：business, analysis, hospitality
标签：hotel, competitor-analysis, openclaw-skill
```

**上传文件**:
- 上传 `release/hotel-competitor-skill-1.0.0.zip`

**填写详情**:
- 复制 README.md 内容到描述框
- 上传截图（可选）

### 步骤 4: 提交审核

点击「提交」或「Publish」，等待审核（通常 1-3 个工作日）

---

## 方式 2: 通过 CLI 发布（需要登录）

### 步骤 1: 登录 ClawHub

```bash
clawhub login
```

系统会自动打开浏览器，完成授权登录。

### 步骤 2: 验证登录

```bash
clawhub whoami
```

应该显示你的用户名。

### 步骤 3: 发布技能

```bash
cd /workspace/projects/workspace/hotel-competitor-skill
clawhub publish .
```

### 步骤 4: 验证发布

```bash
# 搜索技能
clawhub search hotel

# 查看已发布
clawhub list
```

---

## 📦 发布包内容

### 必需文件

```
hotel-competitor-skill/
├── clawhub.json              ✅ 必需 - ClawHub 配置
├── README.md                 ✅ 必需 - 项目说明
├── LICENSE                   ✅ 必需 - 开源许可证
├── requirements.txt          ✅ 必需 - Python 依赖
├── .gitignore               ✅ 推荐 - Git 忽略规则
│
├── docs/                     ✅ 必需 - 文档目录
│   ├── overview.md
│   ├── usage_examples.md
│   └── scenarios.md
│
├── scripts/                  ✅ 必需 - 脚本目录
│   ├── env_check.py
│   ├── hotel_analysis.py
│   ├── deploy.sh
│   └── install.sh
│
└── skills/                   ✅ 必需 - 子技能目录
    ├── amap-poi-search/
    └── amap-lbs-skill/
```

### 可选文件

```
├── docs/
│   ├── video_script.md       ⭕ 视频脚本
│   ├── VIDEO_EDITING.md      ⭕ 剪辑指南
│   └── MANUAL_PUBLISH.md     ⭕ 发布指南
│
├── scripts/
│   ├── init_github.sh        ⭕ GitHub 初始化
│   └── record_video.sh       ⭕ 视频录制
│
├── reports/                  ⭕ 示例报告
└── config/                   ⭕ 配置模板
```

---

## 🔧 创建发布包脚本

运行以下命令自动创建发布包：

```bash
./scripts/create_release_package.sh
```

这会创建 `release/hotel-competitor-skill-1.0.0.zip` 文件。

---

## ✅ 发布前检查清单

### 文件检查

- [ ] clawhub.json 存在且格式正确
- [ ] README.md 包含完整说明
- [ ] LICENSE 文件存在
- [ ] requirements.txt 包含所有依赖
- [ ] 所有脚本可执行（chmod +x）
- [ ] 文档目录完整

### 配置检查

- [ ] clawhub.json 中 version 是有效 semver（如 1.0.0）
- [ ] description 字段存在且<200 字符
- [ ] keywords 数组存在
- [ ] categories 数组存在
- [ ] skills 数组包含子技能路径

### 功能检查

- [ ] env_check.py 可运行
- [ ] hotel_analysis.py 可运行
- [ ] 兜底版测试通过
- [ ] 报告生成正常

### 登录检查

- [ ] 已注册 ClawHub 账号
- [ ] 可以正常登录
- [ ] 网络连通正常

---

## 📋 clawhub.json 配置说明

### 完整配置示例

```json
{
  "name": "hotel-competitor-skill",
  "version": "1.0.0",
  "description": "酒店竞争分析 SKILL - 三阶能力体系，适配妙搭/ArkClaw",
  "author": "OpenClaw Hotel Skill Team",
  "license": "MIT",
  "homepage": "https://github.com/chaoliuzhu65-tech/hotel-competitor-skill",
  "repository": {
    "type": "git",
    "url": "https://github.com/chaoliuzhu65-tech/hotel-competitor-skill.git"
  },
  "keywords": [
    "hotel",
    "competitor-analysis",
    "openclaw-skill",
    "business-intelligence"
  ],
  "categories": [
    "business",
    "analysis",
    "hospitality"
  ],
  "skills": [
    {
      "name": "amap-poi-search",
      "path": "skills/amap-poi-search",
      "description": "高德地图 POI 搜索技能"
    },
    {
      "name": "amap-lbs-skill",
      "path": "skills/amap-lbs-skill",
      "description": "高德地图 LBS 综合服务技能"
    }
  ],
  "scripts": {
    "install": "./scripts/install.sh",
    "env-check": "python3 scripts/env_check.py",
    "setup": "./scripts/setup_wizard.sh",
    "deploy": "./scripts/deploy.sh",
    "analyze": "python3 scripts/hotel_analysis.py"
  },
  "dependencies": {
    "python": ">=3.8",
    "packages": [
      "requests",
      "pandas",
      "openpyxl",
      "pyyaml"
    ],
    "optional": [
      "scrapling",
      "folium"
    ]
  },
  "capabilities": {
    "basic": {
      "name": "兜底版",
      "description": "零成本，手动数据，基础报告",
      "requirements": [],
      "features": [
        "手动输入竞争对手",
        "Excel 数据导入",
        "基础数据分析",
        "Markdown 报告生成"
      ]
    },
    "standard": {
      "name": "标准版",
      "description": "高德 API，自动搜索，地图可视化",
      "requirements": ["amap_api_key"],
      "features": [
        "自动搜索周边酒店",
        "精准距离计算",
        "基础评分对比",
        "地图可视化链接"
      ]
    },
    "advanced": {
      "name": "进阶版",
      "description": "完整能力，OTA 抓取，网评分析",
      "requirements": ["amap_api_key", "scrapling"],
      "features": [
        "标准版所有功能",
        "OTA 实时价格抓取",
        "网评详细分析",
        "自动监控告警"
      ]
    }
  },
  "documentation": {
    "readme": "README.md",
    "overview": "docs/overview.md",
    "examples": "docs/usage_examples.md",
    "scenarios": "docs/scenarios.md"
  },
  "support": {
    "issues": "https://github.com/openclaw/hotel-competitor-skill/issues",
    "email": "support@hotel-skill.com",
    "community": "https://discord.gg/openclaw"
  }
}
```

---

## 🚀 快速发布命令

### 一键发布（如果已登录）

```bash
cd /workspace/projects/workspace/hotel-competitor-skill
clawhub publish .
```

### 分步发布

```bash
# 1. 登录
clawhub login

# 2. 验证
clawhub whoami

# 3. 发布
clawhub publish .

# 4. 验证发布
clawhub search hotel
clawhub list
```

---

## ❓ 常见问题

### Q: 发布失败，提示 version 格式错误？

A: 确保 clawhub.json 中 version 是语义化版本：
```json
{
  "version": "1.0.0"  // ✅ 正确
}
```

### Q: 发布后搜索不到？

A: 等待索引更新（通常 5-10 分钟）

### Q: 如何查看发布状态？

A: 
```bash
clawhub list
clawhub inspect hotel-competitor-skill
```

### Q: 如何更新已发布的技能？

A:
1. 修改 clawhub.json 中的 version（如 1.0.0 → 1.0.1）
2. 更新 changelog
3. 重新发布：`clawhub publish .`

---

## 📞 获取帮助

- 📖 ClawHub 文档：https://clawhub.com/docs
- 💬 Discord 支持：https://discord.gg/openclaw
- 📧 邮件：support@clawhub.com

---

**祝发布顺利！** 🎉
