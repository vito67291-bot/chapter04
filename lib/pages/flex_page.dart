import 'package:flutter/material.dart';

class FlexPage extends StatelessWidget {
  const FlexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.4 弹性布局（Flex）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Flex 是 Row 和 Column 的父类，通过 direction 属性控制方向。Expanded 和 Flexible 用于控制子组件的弹性比例。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Flex + Expanded 示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Flex 水平布局，比例 1:2:1'),
                const SizedBox(height: 8),
                Container(
                  height: 60,
                  color: Colors.grey[200],
                  child: Flex(
                    direction: Axis.horizontal,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          color: Colors.red,
                          child: const Center(child: Text('1')),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Container(
                          color: Colors.green,
                          child: const Center(child: Text('2')),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          color: Colors.blue,
                          child: const Center(child: Text('1')),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Flex 垂直布局，比例 1:3'),
                const SizedBox(height: 8),
                Container(
                  height: 120,
                  color: Colors.grey[200],
                  child: Flex(
                    direction: Axis.vertical,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          color: Colors.orange,
                          child: const Center(child: Text('1')),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Container(
                          color: Colors.purple,
                          child: const Center(child: Text('3')),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Flexible vs Expanded',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Flexible（不强制填满）'),
                const SizedBox(height: 8),
                Container(
                  height: 60,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: Container(
                          color: Colors.blue,
                          width: 50,
                          child: const Center(child: Text('Flexible')),
                        ),
                      ),
                      const Text('剩余空间'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Expanded（强制填满）'),
                const SizedBox(height: 8),
                Container(
                  height: 60,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          color: Colors.red,
                          child: const Center(child: Text('Expanded')),
                        ),
                      ),
                      const Text('没有剩余空间'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
