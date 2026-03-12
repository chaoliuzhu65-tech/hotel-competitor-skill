# ✅ 发布前检查清单

## 文件检查
- [ ] README.md 存在
- [ ] clawhub.json 存在且格式正确
- [ ] LICENSE 存在
- [ ] requirements.txt 存在
- [ ] docs/overview.md 存在
- [ ] docs/usage_examples.md 存在

## 功能检查
- [ ] env_check.py 可运行
- [ ] hotel_analysis.py 可运行
- [ ] 兜底版测试通过
- [ ] 报告生成正常

## 配置检查
- [ ] version 是有效 semver (1.0.0)
- [ ] description 字段存在
- [ ] keywords 数组存在
- [ ] categories 数组存在

## 发布步骤
1. 登录 ClawHub: `clawhub login`
2. 验证登录：`clawhub whoami`
3. 发布技能：`clawhub publish .`
4. 验证发布：`clawhub search hotel`

---

**祝发布顺利！**
