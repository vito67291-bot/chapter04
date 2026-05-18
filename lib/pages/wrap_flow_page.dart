import 'package:flutter/material.dart';

class WrapFlowPage extends StatelessWidget {
  const WrapFlowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.5 流式布局（Wrap、Flow）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Wrap 组件在子组件超出边界时自动换行，Flow 是更底层的流式布局组件。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Wrap 示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Wrap 水平布局'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    Chip(label: Text('Flutter')),
                    Chip(label: Text('Dart')),
                    Chip(label: Text('Android')),
                    Chip(label: Text('iOS')),
                    Chip(label: Text('Web')),
                    Chip(label: Text('Windows')),
                    Chip(label: Text('Linux')),
                    Chip(label: Text('macOS')),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Wrap 垂直布局'),
                const SizedBox(height: 8),
                Container(
                  height: 150,
                  child: Wrap(
                    direction: Axis.vertical,
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      Chip(label: Text('Item 1')),
                      Chip(label: Text('Item 2')),
                      Chip(label: Text('Item 3')),
                      Chip(label: Text('Item 4')),
                      Chip(label: Text('Item 5')),
                      Chip(label: Text('Item 6')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Wrap alignment 示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('alignment: WrapAlignment.start'),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.start,
                  spacing: 8,
                  children: const [
                    Chip(label: Text('A')),
                    Chip(label: Text('B')),
                    Chip(label: Text('C')),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('alignment: WrapAlignment.center'),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: const [
                    Chip(label: Text('A')),
                    Chip(label: Text('B')),
                    Chip(label: Text('C')),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('alignment: WrapAlignment.end'),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: const [
                    Chip(label: Text('A')),
                    Chip(label: Text('B')),
                    Chip(label: Text('C')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
