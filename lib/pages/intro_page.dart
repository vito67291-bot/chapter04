import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          '4.1 布局类组件简介',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        Text(
          '布局类组件负责在屏幕上排列和组织子组件。Flutter中的布局组件主要分为两类：',
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 16),
        Text(
          '1. SingleChildLayoutWidget - 单个子组件的布局',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          '   - Center: 将子组件居中显示\n   - Padding: 给子组件添加内边距\n   - Align: 对齐子组件\n   - Container: 组合装饰、变换和布局',
          style: TextStyle(fontSize: 14),
        ),
        SizedBox(height: 16),
        Text(
          '2. MultiChildLayoutWidget - 多个子组件的布局',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          '   - Row: 水平线性布局\n   - Column: 垂直线性布局\n   - Flex: 弹性布局\n   - Wrap: 流式布局\n   - Stack: 层叠布局',
          style: TextStyle(fontSize: 14),
        ),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  '布局原则',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  '1. 每个组件都有自己的布局约束\n2. 父组件向下传递约束给子组件\n3. 子组件向上传递尺寸给父组件\n4. 父组件决定子组件的位置',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
