import 'package:flutter/material.dart';

class RowColumnPage extends StatelessWidget {
  const RowColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '4.3 线性布局（Row、Column）',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Row 用于水平排列子组件，Column 用于垂直排列子组件。',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Row - 水平布局示例',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('MainAxisAlignment.start'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('MainAxisAlignment.center'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('MainAxisAlignment.end'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                    Icon(Icons.star, color: Colors.yellow),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('MainAxisAlignment.spaceBetween'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.circle, color: Colors.red),
                    Icon(Icons.circle, color: Colors.green),
                    Icon(Icons.circle, color: Colors.blue),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('MainAxisAlignment.spaceEvenly'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Icon(Icons.circle, color: Colors.red),
                    Icon(Icons.circle, color: Colors.green),
                    Icon(Icons.circle, color: Colors.blue),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Column - 垂直布局示例',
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    Text('start'),
                    SizedBox(height: 8),
                    Icon(Icons.square, color: Colors.red),
                    Icon(Icons.square, color: Colors.green),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('center'),
                    SizedBox(height: 8),
                    Icon(Icons.square, color: Colors.red),
                    Icon(Icons.square, color: Colors.green),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text('end'),
                    SizedBox(height: 8),
                    Icon(Icons.square, color: Colors.red),
                    Icon(Icons.square, color: Colors.green),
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
