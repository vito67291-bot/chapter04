import 'package:flutter/material.dart';

class ConstraintsPage extends StatelessWidget {
  const ConstraintsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.2 布局原理与约束（Constraints）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Flutter中的布局是一个从上到下传递约束，从下到上传递尺寸的过程。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Constraints 的四个属性',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('minWidth'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.blue[100],
                          child: const Center(child: Text('最小宽度')),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('maxWidth'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.green[100],
                          child: const Center(child: Text('最大宽度')),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('minHeight'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.yellow[100],
                          child: const Center(child: Text('最小高度')),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('maxHeight'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.red[100],
                          child: const Center(child: Text('最大高度')),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '常见的约束类型：',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          '1. BoxConstraints.tight(Size size) - 严格约束，必须是指定大小\n2. BoxConstraints.expand() - 尽可能大\n3. BoxConstraints.loose(Size size) - 最大不超过指定大小\n4. BoxConstraints.tightFor(width, height) - 指定宽高',
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
