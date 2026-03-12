# 📤 ClawHub 手动发布指南

由于 ClawHub 登录需要浏览器交互，请按以下步骤手动发布：

---

## 方式 1: 浏览器登录（推荐）

### 步骤 1: 运行登录命令

```bash
cd /workspace/projects/workspace/hotel-competitor-skill
clawhub login
```

### 步骤 2: 浏览器授权

系统会自动打开浏览器，跳转到 ClawHub 登录页面。

使用你的账号登录并授权。

### 步骤 3: 验证登录

```bash
clawhub whoami
```

看到你的用户名表示登录成功。

### 步骤 4: 发布技能

```bash
clawhub publish .
```

或指定路径：

```bash
clawhub publish /workspace/projects/workspace/hotel-competitor-skill
```

### 步骤 5: 验证发布

访问 ClawHub 网站查看你的技能：
https://clawhub.com/skills/hotel-competitor-skill

---

## 方式 2: 使用 Token（备用）

### 步骤 1: 获取 Token

1. 访问 https://clawhub.com
2. 登录后进入设置页面
3. 复制 API Token

### 步骤 2: 设置环境变量

```bash
export CLAWHUB_TOKEN="your_token_here"
```

### 步骤 3: 发布技能

```bash
clawhub publish .
```

---

## 方式 3: 使用 OpenClaw 内置发布（如果支持）

如果你的 OpenClaw 实例支持直接发布：

```bash
# 在 OpenClaw 对话中
openclaw clawhub publish /workspace/projects/workspace/hotel-competitor-skill
```

---

## 发布后验证

### 1. 检查发布状态

```bash
clawhub list
```

应该能看到 `hotel-competitor-skill` 在列表中。

### 2. 搜索技能

```bash
clawhub search hotel competitor
```

### 3. 测试安装

```bash
# 在新目录测试安装
cd /tmp
clawhub install hotel-competitor-skill
```

---

## 常见问题

### Q: 登录超时？

A: 网络问题，尝试：
```bash
export CLAWHUB_SITE="https://clawhub.com"
clawhub login
```

### Q: 发布失败？

A: 检查：
- clawhub.json 格式是否正确
- 所有必需文件是否存在
- 网络连接是否正常

### Q: 技能审核不通过？

A: 常见原因：
- 文档不完整
- 示例不可运行
- 依赖声明缺失

查看审核意见并修正后重新发布。

---

## 发布清单

发布前确认：

- [x] clawhub.json 配置完整
- [x] README.md 包含使用说明
- [x] LICENSE 文件存在
- [x] 所有脚本可执行
- [x] 示例代码可运行
- [x] 文档链接有效
- [x] 依赖声明完整

---

## 更新技能

### 修改版本号

编辑 `clawhub.json`:

```json
{
  "version": "1.0.1"  // 递增版本号
}
```

### 更新 CHANGELOG

编辑 `clawhub.json` 中的 changelog 字段。

### 重新发布

```bash
clawhub publish .
```

---

## 联系支持

如遇到问题：

- 📧 ClawHub 支持：support@clawhub.com
- 💬 Discord: https://discord.gg/openclaw
- 📖 文档：https://clawhub.com/docs

---

**祝发布顺利！** 🎉
