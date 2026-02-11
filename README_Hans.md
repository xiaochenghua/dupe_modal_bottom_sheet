# Dupe Modal Bottom Sheet

[![pub package](https://img.shields.io/pub/v/dupe_modal_bottom_sheet.svg)](https://pub.dev/packages/dupe_modal_bottom_sheet)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

一个支持完整 **Hero 动画**的 Flutter 底部弹窗组件，同时保持与 Flutter 标准 `showModalBottomSheet` 100% API 兼容。

[English Documentation](README.md)

## 为什么选择 Dupe Modal Bottom Sheet？

Flutter 内置的 `showModalBottomSheet` 由于使用了 `ModalRoute` 实现，无法正确支持 Hero 动画。本组件通过使用自定义 `PageRoute` 解决了这个问题：

- ✅ **支持 Hero 动画** - 在底部弹窗中实现流畅的共享元素转场
- ✅ **完全 API 兼容** - 可直接替换使用
- ✅ **零破坏性更改** - 所有参数使用方式完全一致
- ✅ **生产就绪** - 100% 测试覆盖率

## 特性

- 🎭 **Hero 动画支持** - 流畅的共享元素转场动画
- 🎨 **完全可定制** - 背景、形状、阴影等均可自定义
- 📱 **Material 3 就绪** - 支持表面色调
- 👆 **交互手势** - 拖拽关闭，可选拖拽手柄
- 📐 **灵活尺寸** - 支持滚动控制或固定高度
- 🛡️ **安全区域感知** - 正确处理屏幕刘海等
- 🔄 **自定义动画** - 支持自定义动画控制器
- ♿ **无障碍支持** - 完整的屏幕阅读器支持
- 📱 **可折叠设备支持** - 感知显示特征

## 安装

在 `pubspec.yaml` 文件中添加依赖：

```yaml
dependencies:
  dupe_modal_bottom_sheet: ^1.0.0
```

然后运行：

```bash
flutter pub get
```

## 快速开始

只需将 `showModalBottomSheet` 替换为 `showDupeModalBottomSheet`：

```dart
import 'package:dupe_modal_bottom_sheet/dupe_modal_bottom_sheet.dart';

// 就是这么简单！所有参数使用方式完全相同
showDupeModalBottomSheet(
  context: context,
  builder: (BuildContext context) {
    return Container(
      height: 200,
      child: Center(
        child: Text('你好，底部弹窗！'),
      ),
    );
  },
);
```

## 使用示例

### 基础底部弹窗

```dart
import 'package:flutter/material.dart';
import 'package:dupe_modal_bottom_sheet/dupe_modal_bottom_sheet.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dupe Modal Bottom Sheet')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDupeModalBottomSheet(
              context: context,
              builder: (context) {
                return Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('底部弹窗内容'),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('关闭'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child: Text('显示底部弹窗'),
        ),
      ),
    );
  }
}
```

### 图片画廊的 Hero 动画

```dart
// 主页面显示缩略图
class GalleryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: images.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            showDupeModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => ImagePreview(
                imageUrl: images[index],
                heroTag: 'image_$index',
              ),
            );
          },
          child: Hero(
            tag: 'image_$index',
            child: Image.network(images[index], fit: BoxFit.cover),
          ),
        );
      },
    );
  }
}

// 底部弹窗显示大图
class ImagePreview extends StatelessWidget {
  final String imageUrl;
  final String heroTag;

  const ImagePreview({required this.imageUrl, required this.heroTag});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      child: Column(
        children: [
          AppBar(
            title: Text('图片预览'),
            leading: IconButton(
              icon: Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: Hero(
              tag: heroTag,
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}
```

### 圆角样式底部弹窗

```dart
showDupeModalBottomSheet(
  context: context,
  backgroundColor: Colors.white,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  clipBehavior: Clip.antiAlias,
  builder: (context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Text('带样式的底部弹窗'),
    );
  },
);
```

### 全屏可滚动弹窗

```dart
showDupeModalBottomSheet(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return ListView.builder(
          controller: scrollController,
          itemCount: 50,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text('列表项 $index'),
            );
          },
        );
      },
    );
  },
);
```

### 自定义动画

```dart
final animationController = AnimationController(
  vsync: this,
  duration: Duration(milliseconds: 500),
);

showDupeModalBottomSheet(
  context: context,
  transitionAnimationController: animationController,
  sheetAnimationStyle: AnimationStyle(
    duration: Duration(milliseconds: 500),
    curve: Curves.easeInOutCubic,
  ),
  builder: (context) => YourContent(),
);
```

## API 参考

### showDupeModalBottomSheet

所有参数与 Flutter 的 `showModalBottomSheet` 完全一致：

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `context` | `BuildContext` | 必需 | 用于显示底部弹窗的构建上下文 |
| `builder` | `WidgetBuilder` | 必需 | 创建弹窗内容的构建函数 |
| `backgroundColor` | `Color?` | null | 弹窗背景色 |
| `elevation` | `double?` | null | 弹窗的 z 轴高度 |
| `shape` | `ShapeBorder?` | null | 弹窗形状（如圆角） |
| `clipBehavior` | `Clip?` | null | 自定义形状的裁剪行为 |
| `constraints` | `BoxConstraints?` | null | 额外的尺寸约束 |
| `barrierColor` | `Color?` | `Colors.black54` | 遮罩层颜色 |
| `surfaceTintColor` | `Color?` | null | Material 3 表面色调 |
| `isScrollControlled` | `bool` | `false` | 是否允许弹窗扩展到全屏高度 |
| `scrollControlDisabledMaxHeightRatio` | `double` | `9.0 / 16.0` | 非滚动控制时的最大高度比例 |
| `useRootNavigator` | `bool` | `false` | 是否使用根导航器 |
| `isDismissible` | `bool` | `true` | 点击遮罩层是否关闭弹窗 |
| `enableDrag` | `bool` | `true` | 是否允许拖拽关闭 |
| `showDragHandle` | `bool?` | null | 是否显示拖拽手柄指示器 |
| `useSafeArea` | `bool` | `false` | 是否使用 SafeArea 包裹 |
| `routeSettings` | `RouteSettings?` | null | 路由设置 |
| `transitionAnimationController` | `AnimationController?` | null | 自定义动画控制器 |
| `anchorPoint` | `Offset?` | null | 弹窗的锚点 |
| `sheetAnimationStyle` | `AnimationStyle?` | null | 自定义动画样式 |
| `barrierLabel` | `String?` | null | 遮罩层的语义标签 |
| `requestFocus` | `bool?` | null | 显示时是否请求焦点 |

## 迁移指南

从 `showModalBottomSheet` 迁移非常简单：

```dart
// 之前
showModalBottomSheet(
  context: context,
  builder: (context) => MySheet(),
  backgroundColor: Colors.white,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
);

// 之后 - 只需更改函数名
showDupeModalBottomSheet(
  context: context,
  builder: (context) => MySheet(),
  backgroundColor: Colors.white,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
);
```

## 示例应用

查看 [example](example/) 目录获取完整演示，包含：

- 📸 带 Hero 动画的图片画廊
- 🔍 支持手势的交互式图片预览
- ⚖️ 与标准 `showModalBottomSheet` 的对比演示

运行示例：

```bash
cd example
flutter run
```

## 工作原理

本组件使用自定义的 `PageRoute` 实现，而不是 `ModalRoute`。这使得 Hero 动画系统能够在构建阶段正确计算控件位置，确保流畅的转场动画。

**关键区别：**
- 底部弹窗在 `buildPage` 阶段对齐（而非 `buildTransitions`）
- 使用 `PageRoute` 以支持 Hero 动画
- 保留所有标准底部弹窗特性

## 系统要求

- Flutter SDK: `>=3.0.0`
- Dart SDK: `>=3.0.0 <4.0.0`

## 贡献

欢迎贡献代码！请随时提交 Pull Request。

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add some amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 开启 Pull Request

## 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 更新日志

查看 [CHANGELOG.md](CHANGELOG.md) 了解详细的更改记录。

## 支持

如果这个组件对你有帮助，请在 [GitHub](https://github.com/yourusername/dupe_modal_bottom_sheet) 上给个 ⭐！

如有问题或功能请求，请使用 [issue tracker](https://github.com/yourusername/dupe_modal_bottom_sheet/issues)。
