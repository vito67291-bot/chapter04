import 'package:flutter/material.dart';

class LayoutBuilderPage extends StatelessWidget {
  const LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.8 LayoutBuilder、AfterLayout',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'LayoutBuilder 可以获取父组件的约束信息，用于动态构建组件。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'LayoutBuilder 示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('根据父容器宽度动态显示不同内容'),
                const SizedBox(height: 16),
                Container(
                  color: Colors.grey[200],
                  height: 100,
                  child: LayoutBuilder(
                    builder: (BuildContext context, BoxConstraints constraints) {
                      if (constraints.maxWidth > 400) {
                        return const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Icons.phone, size: 40),
                            Icon(Icons.email, size: 40),
                            Icon(Icons.map, size: 40),
                            Icon(Icons.settings, size: 40),
                          ],
                        );
                      } else {
                        return const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Icons.phone, size: 40),
                            Icon(Icons.email, size: 40),
                          ],
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  color: Colors.blue[100],
                  padding: const EdgeInsets.all(8),
                  child: LayoutBuilder(
                    builder: (BuildContext context, BoxConstraints constraints) {
                      return Text(
                        '当前约束: minW=${constraints.minWidth.floor()}, maxW=${constraints.maxWidth.floor()}, minH=${constraints.minHeight.floor()}, maxH=${constraints.maxHeight.floor()}',
                        style: const TextStyle(fontSize: 12),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '响应式布局示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                if (constraints.maxWidth > 600) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 100,
                          color: Colors.red,
                          child: const Center(child: Text('侧边栏')),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 100,
                          color: Colors.green,
                          child: const Center(child: Text('主内容区')),
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      Container(
                        height: 50,
                        color: Colors.red,
                        child: const Center(child: Text('侧边栏')),
                      ),
                      Container(
                        height: 50,
                        color: Colors.green,
                        child: const Center(child: Text('主内容区')),
                      ),
                    ],
                  );
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: const [
                Text(
                  'AfterLayout',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'AfterLayout 是一个第三方包（after_layout），可以在组件布局完成后执行回调。\n\n使用场景：\n1. 获取组件实际渲染尺寸\n2. 在布局完成后执行动画\n3. 动态调整组件位置',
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
