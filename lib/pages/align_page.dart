import 'package:flutter/material.dart';

class AlignPage extends StatelessWidget {
  const AlignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.7 对齐与相对定位（Align）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Align 组件用于对齐子组件，可以控制子组件在父容器中的位置。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Align 对齐示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('各种对齐方式'),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('topLeft'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.topLeft,
                            child: Icon(Icons.circle, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('topCenter'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.topCenter,
                            child: Icon(Icons.circle, color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('topRight'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.topRight,
                            child: Icon(Icons.circle, color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('centerLeft'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.centerLeft,
                            child: Icon(Icons.circle, color: Colors.orange),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('center'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.circle, color: Colors.purple),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('centerRight'),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Align(
                            alignment: Alignment.centerRight,
                            child: Icon(Icons.circle, color: Colors.pink),
                          ),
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
          'widthFactor 和 heightFactor',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('widthFactor: 2.0, heightFactor: 2.0'),
                const SizedBox(height: 8),
                Container(
                  color: Colors.grey[200],
                  child: const Align(
                    alignment: Alignment.center,
                    widthFactor: 2.0,
                    heightFactor: 2.0,
                    child: Icon(Icons.star, color: Colors.yellow, size: 40),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Align 作为装饰容器'),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.center,
                  child: Icon(Icons.favorite, color: Colors.red, size: 60),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
