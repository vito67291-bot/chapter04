import 'package:flutter/material.dart';

class StackPage extends StatelessWidget {
  const StackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.6 层叠布局（Stack、Positioned）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Stack 用于层叠显示子组件，Positioned 用于精确定位子组件。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Stack 基本示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Stack 层叠效果'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 200,
                  child: Stack(
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        width: 150,
                        height: 150,
                        color: Colors.green,
                      ),
                      Container(
                        width: 100,
                        height: 100,
                        color: Colors.yellow,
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
          'Stack + Positioned 示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Positioned 精确定位'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 200,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 200,
                        color: Colors.grey[200],
                      ),
                      const Positioned(
                        top: 10,
                        left: 10,
                        child: Text('左上角', style: TextStyle(fontSize: 18)),
                      ),
                      const Positioned(
                        top: 10,
                        right: 10,
                        child: Text('右上角', style: TextStyle(fontSize: 18)),
                      ),
                      const Positioned(
                        bottom: 10,
                        left: 10,
                        child: Text('左下角', style: TextStyle(fontSize: 18)),
                      ),
                      const Positioned(
                        bottom: 10,
                        right: 10,
                        child: Text('右下角', style: TextStyle(fontSize: 18)),
                      ),
                      const Positioned(
                        top: 50,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Text(
                            '居中显示',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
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
          'Stack alignment 属性',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('topLeft'),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(width: 80, height: 80, color: Colors.grey[200]),
                          const Icon(Icons.star, color: Colors.yellow),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('center'),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(width: 80, height: 80, color: Colors.grey[200]),
                          const Icon(Icons.star, color: Colors.yellow),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('bottomRight'),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(width: 80, height: 80, color: Colors.grey[200]),
                          const Icon(Icons.star, color: Colors.yellow),
                        ],
                      ),
                    ),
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
