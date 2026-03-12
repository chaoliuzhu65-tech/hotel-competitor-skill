# 📤 ClawHub 发布指南（简化版）

## 🎯 官方建议

ClawHub 官方建议：
> 请上传包含 SKILL.md 文件和文本文件的文件夹。剩下的交给我们处理。

---

## ✅ 已准备的发布包

**发布包位置**: `skills/hotel-competitor/`

**包含文件**:
```
skills/hotel-competitor/
├── SKILL.md              ✅ 必需 - Skill 说明
├── README.md             ✅ 必需 - 完整文档
├── clawhub.json          ✅ 配置信息
├── LICENSE               ✅ 许可证
├── requirements.txt      ✅ Python 依赖
├── scripts/              ✅ 脚本目录
│   ├── env_check.py
│   ├── hotel_analysis.py
│   ├── deploy.sh
│   └── install.sh
└── docs/                 ✅ 文档目录
    ├── overview.md
    ├── usage_examples.md
    └── scenarios.md
```

---

## 📤 发布步骤

### 方式 1: 通过 ClawHub 网站发布（推荐）

#### 步骤 1: 访问网站

打开浏览器访问：**https://clawhub.com**

#### 步骤 2: 登录账号

使用你的账号登录

#### 步骤 3: 进入发布页面

点击「Publish Skill」或「创建 Skill」

#### 步骤 4: 上传文件夹

**上传整个文件夹**: `skills/hotel-competitor/`

或者上传压缩后的包：
```bash
# 压缩文件夹
cd skills
tar -czf hotel-competitor.tar.gz hotel-competitor/
```

然后上传 `hotel-competitor.tar.gz`

#### 步骤 5: 填写信息

系统会自动读取 SKILL.md 和 clawhub.json 中的信息

**确认信息**:
- 名称：hotel-competitor
- 版本：1.0.0
- 描述：酒店竞争分析 SKILL
- 作者：OpenClaw Hotel Skill Team
- 许可证：MIT

#### 步骤 6: 提交审核

点击「Submit」或「发布」

等待审核（通常 1-3 个工作日）

---

### 方式 2: 通过 CLI 发布

```bash
# 1. 登录
clawhub login

# 2. 进入技能目录
cd /workspace/projects/workspace/hotel-competitor-skill/skills/hotel-competitor

# 3. 发布
clawhub publish .

# 4. 验证
clawhub search hotel
clawhub list
```

---

## 📋 发布前检查

- [ ] SKILL.md 存在且格式正确
- [ ] README.md 包含使用说明
- [ ] LICENSE 文件存在
- [ ] 所有脚本可执行
- [ ] 已登录 ClawHub 账号

---

## ✅ 发布后验证

### 1. 搜索技能

```bash
clawhub search hotel
```

### 2. 查看详情

```bash
clawhub inspect hotel-competitor
```

### 3. 测试安装

```bash
# 在新目录测试
cd /tmp
clawhub install hotel-competitor
```

---

## 🎉 发布完成！

发布成功后，其他用户可以通过以下方式安装：

```bash
# 从 ClawHub 安装
clawhub install hotel-competitor

# 或手动克隆
git clone https://github.com/openclaw/hotel-competitor-skill.git
```

---

## 📞 需要帮助？

- 📖 ClawHub 文档：https://clawhub.com/docs
- 💬 Discord: https://discord.gg/openclaw
- 📧 支持：support@clawhub.com

---

**祝发布顺利！** 🚀
