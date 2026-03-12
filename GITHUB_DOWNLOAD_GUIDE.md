# 📥 GitHub 下载 ZIP 完整指南

## 方法 1: 通过浏览器下载（最简单）

### 步骤 1: 打开 GitHub 仓库

在浏览器访问：
```
https://github.com/chaoliuzhu65-tech/hotel-competitor-skill
```

### 步骤 2: 找到绿色 "Code" 按钮

在页面右侧，找到绿色的 **"Code"** 按钮（有个向下箭头▼）

### 步骤 3: 点击 "Download ZIP"

在弹出的菜单中，点击 **"Download ZIP"** 选项

### 步骤 4: 等待下载完成

浏览器会自动下载文件：
```
hotel-competitor-skill-main.zip
```

### 步骤 5: 解压文件

**Windows**:
- 右键点击下载的 ZIP 文件
- 选择 "全部解压缩" 或 "Extract All"
- 选择保存位置（如桌面）

**Mac**:
- 双击 ZIP 文件
- 自动解压到 Downloads 文件夹

**Linux**:
```bash
unzip hotel-competitor-skill-main.zip
```

### 步骤 6: 找到发布包

解压后，进入文件夹：
```
hotel-competitor-skill-main/skills/hotel-competitor/
```

这个文件夹就是要上传到 ClawHub 的！

---

## 方法 2: 通过命令行下载

### Windows (PowerShell)

```powershell
# 下载
Invoke-WebRequest -Uri "https://github.com/chaoliuzhu65-tech/hotel-competitor-skill/archive/refs/heads/main.zip" -OutFile "hotel-competitor-skill.zip"

# 解压
Expand-Archive hotel-competitor-skill.zip -DestinationPath .

# 进入目录
cd hotel-competitor-skill-main/skills/hotel-competitor
```

### Mac/Linux

```bash
# 下载
curl -L -o hotel-competitor-skill.zip https://github.com/chaoliuzhu65-tech/hotel-competitor-skill/archive/refs/heads/main.zip

# 解压
unzip hotel-competitor-skill.zip

# 进入目录
cd hotel-competitor-skill-main/skills/hotel-competitor
```

---

## 📸 截图说明

### 步骤 2 示意图

```
┌─────────────────────────────────────────┐
│  hotel-competitor-skill                 │
├─────────────────────────────────────────┤
│  📁 Files                               │
│  📦 Issues                              │
│  🔀 Pull requests                       │
│                                         │
│                    [ Code ▼ ]  ← 点这里 │
│                                         │
└─────────────────────────────────────────┘
```

### 步骤 3 示意图

```
┌─────────────────────┐
│ ● main              │
│                     │
│ 📋 Copy URL         │
│ 📥 Download ZIP  ← 点这里
│                     │
│ Open with           │
│   Desktop           │
└─────────────────────┘
```

---

## ❓ 常见问题

### Q: 下载很慢？

A: 国内访问 GitHub 可能较慢，可以：
- 使用代理
- 等待下载完成（文件约 50KB，很小）

### Q: 找不到 Code 按钮？

A: 确保你在正确的页面：
`https://github.com/chaoliuzhu65-tech/hotel-competitor-skill`

### Q: 下载后打不开？

A: 
- Windows: 右键 → 属性 → 解除锁定 → 确定 → 解压
- Mac: 双击即可
- Linux: `unzip 文件名.zip`

### Q: 解压后找不到 skills 文件夹？

A: 确保进入的是 `hotel-competitor-skill-main` 文件夹，然后找 `skills/hotel-competitor/`

---

## ✅ 验证文件

解压后，确认包含以下文件：

```
hotel-competitor/
├── SKILL.md          ✅ 必需
├── README.md         ✅ 必需
├── clawhub.json      ✅ 必需
├── LICENSE           ✅ 必需
├── requirements.txt  ✅ 必需
├── PUBLISH.md        ⭕ 可选
├── scripts/          ✅ 必需
└── docs/             ✅ 必需
```

---

## 🎯 下一步

找到 `skills/hotel-competitor/` 文件夹后：

1. 访问 https://clawhub.com
2. 登录账号
3. 点击 "Publish Skill"
4. 上传 `hotel-competitor` 文件夹
5. 提交审核

---

**祝下载顺利！** 🚀
