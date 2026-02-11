# 版本管理指南

本项目使用自动化脚本统一管理版本号。

## 🚀 快速使用

### 1. 预览版本更新

```bash
dart tool/version_manager.dart 1.0.0 --dry-run
```

### 2. 更新版本号

```bash
dart tool/version_manager.dart 1.0.0
```

### 3. 完整发布流程

```bash
# Step 1: 预览版本更新（可选）
dart tool/version_manager.dart 1.0.0 --dry-run

# Step 2: 更新版本号
dart tool/version_manager.dart 1.0.0

# Step 3: 手动编辑 CHANGELOG.md 填充更新内容

# Step 4: 运行测试
flutter test

# Step 5: 代码分析
flutter analyze

# Step 6: 提交更改
git add .
git commit -m "chore: bump version to 1.0.0"

# Step 7: 创建标签
git tag v1.0.0

# Step 8: 推送到远程
git push && git push --tags

# Step 9: 预览发布（可选）
flutter pub publish --dry-run

# Step 10: 发布到 pub.dev
flutter pub publish
```

## 📋 自动更新的文件

版本管理脚本会自动更新以下文件：

1. **pubspec.yaml** - 包的主版本号
2. **CHANGELOG.md** - 添加新版本条目
3. **README.md** - 安装示例中的版本号
4. **README_Hans.md** - 中文文档中的版本号

## 📐 语义化版本规范

遵循 [Semantic Versioning 2.0.0](https://semver.org/)：

- **MAJO前检查清单

在发布新版本前，请确保：

- [ ] 运行所有测试: `flutter test --coverage`
- [ ] 检查代码质量: `flutter analyze`
- [ ] 更新 CHANGELOG.md 的具体内容（脚本会创建框架）
- [ ] 检查 README.md 文档是否需要更新
- [ ] 验证 example 应用是否正常工作
- [ ] 确保 pubspec.yaml 中的依赖版本正确
- [ ] 检查 LICENSE 文件
- [ ] 预览发布: `flutter pub publish --dry-run`

## 💡 提示

- 脚本会自动创建 CHANGELOG.md 的版本框架，但具体内容需要手动填写
- 使用 `--dry-run` 参数可以预览所有更改而不实际修改文件
- 版本号必须遵循语义化版本规范（如 1.2.3）
- 发布前建议先运行 `flutter pub publish --dry-run` 检查包的质量
- [ ] 确保 pubspec.yaml 中的依赖版本正确
- [ ] 检查 LICENSE 文件
- [ ] 验证 pub.dev 评分（dry-run publish）

## 🛠️ 手动管理（不推荐）

如果需要手动管理版本号，需要更新以下位置：

1. `pubspec.yaml` 第 3 行
2. `CHANGELOG.md` 添加新版本节
3. `README.md` 中的所有版本引用
4. `README_Hans.md` 中的所有版本引用

## 📚 相关资源

- [Pub.dev Publishing Guide](https://dart.dev/tools/pub/publishing)
- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [Flutter Package Development](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
