# Flutter 布局类组件演示项目

这是一个基于《Flutter实战》第四章的布局类组件演示项目，展示了 Flutter 中常用的布局组件及其用法。

## 项目结构

```
chapter04/
├── lib/
│   ├── main.dart                    # 主入口，演示窗口布局
│   └── pages/
│       ├── intro_page.dart           # 4.1 布局类组件简介
│       ├── constraints_page.dart     # 4.2 布局原理与约束
│       ├── row_column_page.dart      # 4.3 线性布局（Row、Column）
│       ├── flex_page.dart            # 4.4 弹性布局（Flex）
│       ├── wrap_flow_page.dart       # 4.5 流式布局（Wrap、Flow）
│       ├── stack_page.dart           # 4.6 层叠布局（Stack、Positioned）
│       ├── align_page.dart           # 4.7 对齐与相对定位（Align）
│       └── layout_builder_page.dart  # 4.8 LayoutBuilder、AfterLayout
└── README.md                         # 项目说明文档
```

## 运行项目

```bash
# 进入项目目录
cd chapter04

# 运行项目（Chrome）
flutter run -d chrome

# 运行项目（Windows）
flutter run -d windows
```

## 演示窗口布局

演示窗口采用类似文档网站的结构：

- **顶部导航栏**：显示项目标题
- **左侧导航栏**：使用 `NavigationRail` 组件，包含8个导航项
- **右侧内容区域**：显示当前章节的标题、描述和组件示例

---

## 4.1 布局类组件简介

### 实例程序来源

[Flutter实战·第二版 - 4.1 布局类组件简介](https://book.flutterchina.club/chapter4/layout_intro.html)

### 源码位置

- 主入口：[lib/main.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/main.dart)
- 简介页面：[lib/pages/intro_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/intro_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_1_code.png) | ![运行效果](assets/images/chapter4_1_result.png) |

### 包含示例

1. **SingleChildLayoutWidget** - 单个子组件的布局（Center、Padding、Align、Container）
2. **MultiChildLayoutWidget** - 多个子组件的布局（Row、Column、Flex、Wrap、Stack）
3. **布局原则** - 约束传递、尺寸传递、位置决定

### 核心代码

```dart
// SingleChildLayoutWidget
Center(child: Text('居中'));
Padding(padding: EdgeInsets.all(16), child: Text('带内边距'));
Align(alignment: Alignment.center, child: Text('对齐'));

// MultiChildLayoutWidget
Row(children: [Text('A'), Text('B')]);
Column(children: [Text('A'), Text('B')]);
Flex(direction: Axis.horizontal, children: [...]);
Wrap(children: [...]);
Stack(children: [...]);
```

---

## 4.2 布局原理与约束（Constraints）

### 实例程序来源

[Flutter实战·第二版 - 4.2 布局原理与约束](https://book.flutterchina.club/chapter4/constraints.html)

### 源码位置

- 约束页面：[lib/pages/constraints_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/constraints_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_2_code.png) | ![运行效果](assets/images/chapter4_2_result.png) |

### 包含示例

1. **Constraints 的四个属性** - minWidth、maxWidth、minHeight、maxHeight
2. **常见约束类型** - tight、expand、loose、tightFor
3. **布局流程演示** - 从上到下传递约束，从下到上传递尺寸

### 核心代码

```dart
// BoxConstraints 的创建方式
BoxConstraints.tight(Size(100, 100));
BoxConstraints.expand();
BoxConstraints.loose(Size(200, 200));
BoxConstraints.tightFor(width: 100, height: 50);

// 自定义约束
const BoxConstraints(
  minWidth: 0,
  maxWidth: double.infinity,
  minHeight: 0,
  maxHeight: double.infinity,
);
```

---

## 4.3 线性布局（Row、Column）

### 实例程序来源

[Flutter实战·第二版 - 4.3 线性布局](https://book.flutterchina.club/chapter4/row_and_column.html)

### 源码位置

- 线性布局页面：[lib/pages/row_column_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/row_column_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_3_code.png) | ![运行效果](assets/images/chapter4_3_result.png) |

### 包含示例

1. **Row 水平布局** - MainAxisAlignment（start、center、end、spaceBetween、spaceEvenly）
2. **Column 垂直布局** - MainAxisAlignment 各种对齐方式
3. **CrossAxisAlignment** - 交叉轴对齐

### 核心代码

```dart
// Row - 水平布局
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
  ],
);

// Column - 垂直布局
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('第一行'),
    Text('第二行'),
    Text('第三行'),
  ],
);
```

---

## 4.4 弹性布局（Flex）

### 实例程序来源

[Flutter实战·第二版 - 4.4 弹性布局](https://book.flutterchina.club/chapter4/flex.html)

### 源码位置

- 弹性布局页面：[lib/pages/flex_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/flex_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_4_code.png) | ![运行效果](assets/images/chapter4_4_result.png) |

### 包含示例

1. **Flex 水平布局** - 比例 1:2:1
2. **Flex 垂直布局** - 比例 1:3
3. **Expanded** - 强制填满剩余空间
4. **Flexible** - 不强制填满，可收缩

### 核心代码

```dart
// Flex + Expanded
Flex(
  direction: Axis.horizontal,
  children: [
    Expanded(flex: 1, child: Container(color: Colors.red)),
    Expanded(flex: 2, child: Container(color: Colors.green)),
    Expanded(flex: 1, child: Container(color: Colors.blue)),
  ],
);

// Flexible vs Expanded
Row(
  children: [
    Flexible(
      flex: 1,
      child: Container(width: 50, color: Colors.blue),
    ),
    Expanded(
      flex: 1,
      child: Container(color: Colors.red),
    ),
  ],
);
```

---

## 4.5 流式布局（Wrap、Flow）

### 实例程序来源

[Flutter实战·第二版 - 4.5 流式布局](https://book.flutterchina.club/chapter4/wrap_and_flow.html)

### 源码位置

- 流式布局页面：[lib/pages/wrap_flow_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/wrap_flow_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_5_code.png) | ![运行效果](assets/images/chapter4_5_result.png) |

### 包含示例

1. **Wrap 水平布局** - 自动换行的标签列表
2. **Wrap 垂直布局** - 垂直方向自动换列
3. **spacing 和 runSpacing** - 子组件间距和行间距
4. **WrapAlignment** - 对齐方式

### 核心代码

```dart
// Wrap 水平布局
Wrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    Chip(label: Text('Flutter')),
    Chip(label: Text('Dart')),
    Chip(label: Text('Android')),
    // ...更多标签
  ],
);

// Wrap 垂直布局
Wrap(
  direction: Axis.vertical,
  spacing: 8,
  children: [
    Chip(label: Text('Item 1')),
    Chip(label: Text('Item 2')),
    // ...更多项
  ],
);
```

---

## 4.6 层叠布局（Stack、Positioned）

### 实例程序来源

[Flutter实战·第二版 - 4.6 层叠布局](https://book.flutterchina.club/chapter4/stack.html)

### 源码位置

- 层叠布局页面：[lib/pages/stack_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/stack_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_6_code.png) | ![运行效果1](assets/images/chapter4_6_result1.png) ![运行效果2](assets/images/chapter4_6_result2.png) |

### 包含示例

1. **Stack 基本层叠** - 多层容器叠加
2. **Positioned 精确定位** - top、left、right、bottom
3. **Stack alignment** - 子组件对齐方式
4. **层叠效果** - 图片上叠加文字

### 核心代码

```dart
// Stack 层叠布局
Stack(
  children: [
    Container(width: 200, height: 200, color: Colors.blue),
    Container(width: 150, height: 150, color: Colors.green),
    Container(width: 100, height: 100, color: Colors.yellow),
  ],
);

// Stack + Positioned
Stack(
  children: [
    Container(width: double.infinity, height: 200, color: Colors.grey),
    Positioned(top: 10, left: 10, child: Text('左上角')),
    Positioned(top: 10, right: 10, child: Text('右上角')),
    Positioned(bottom: 10, left: 10, child: Text('左下角')),
    Positioned(bottom: 10, right: 10, child: Text('右下角')),
  ],
);

// Stack alignment
Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 100, height: 100, color: Colors.grey),
    Icon(Icons.star, color: Colors.yellow),
  ],
);
```

---

## 4.7 对齐与相对定位（Align）

### 实例程序来源

[Flutter实战·第二版 - 4.7 对齐与相对定位](https://book.flutterchina.club/chapter4/align.html)

### 源码位置

- 对齐页面：[lib/pages/align_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/align_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_7_code.png) | ![运行效果](assets/images/chapter4_7_result.png) |

### 包含示例

1. **各种对齐方式** - topLeft、topCenter、topRight、centerLeft、center、centerRight、bottomLeft、bottomCenter、bottomRight
2. **widthFactor 和 heightFactor** - 控制 Align 自身大小
3. **Align 作为装饰容器**

### 核心代码

```dart
// Align 对齐
Align(
  alignment: Alignment.topLeft,
  child: Icon(Icons.circle, color: Colors.red),
);

Align(
  alignment: Alignment.center,
  child: Icon(Icons.circle, color: Colors.green),
);

Align(
  alignment: Alignment.bottomRight,
  child: Icon(Icons.circle, color: Colors.blue),
);

// widthFactor 和 heightFactor
Align(
  alignment: Alignment.center,
  widthFactor: 2.0,
  heightFactor: 2.0,
  child: Icon(Icons.star, size: 40),
);
```

---

## 4.8 LayoutBuilder、AfterLayout

### 实例程序来源

[Flutter实战·第二版 - 4.8 LayoutBuilder](https://book.flutterchina.club/chapter4/layout_builder.html)

### 源码位置

- LayoutBuilder 页面：[lib/pages/layout_builder_page.dart](https://github.com/vito67291-bot/chapter04/blob/master/lib/pages/layout_builder_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter4_8_code.png) | ![运行效果](assets/images/chapter4_8_result.png) |

### 包含示例

1. **LayoutBuilder 基本用法** - 获取父容器约束
2. **响应式布局** - 根据宽度动态切换布局
3. **约束信息显示** - 实时显示约束参数

### 核心代码

```dart
// LayoutBuilder
LayoutBuilder(
  builder: (BuildContext context, BoxConstraints constraints) {
    // 根据约束动态构建组件
    if (constraints.maxWidth > 400) {
      return Row(children: [...]);
    } else {
      return Column(children: [...]);
    }
  },
);

// 响应式布局示例
LayoutBuilder(
  builder: (BuildContext context, BoxConstraints constraints) {
    if (constraints.maxWidth > 600) {
      return Row(
        children: [
          Expanded(flex: 1, child: Container(color: Colors.red)),
          Expanded(flex: 3, child: Container(color: Colors.green)),
        ],
      );
    } else {
      return Column(
        children: [
          Container(height: 50, color: Colors.red),
          Container(height: 50, color: Colors.green),
        ],
      );
    }
  },
);
```

---

## 使用的 Flutter 版本

本项目使用 Flutter 3.x 版本开发。

## 参考文档

本项目基于《Flutter实战》第四章内容：[https://book.flutterchina.club/chapter4/](https://book.flutterchina.club/chapter4/)

## 作者

Created for Flutter learning purposes.
