import 'package:flutter/material.dart';
import 'pages/intro_page.dart';
import 'pages/constraints_page.dart';
import 'pages/row_column_page.dart';
import 'pages/flex_page.dart';
import 'pages/wrap_flow_page.dart';
import 'pages/stack_page.dart';
import 'pages/align_page.dart';
import 'pages/layout_builder_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 实战：第四章 布局类组件',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    IntroPage(),
    ConstraintsPage(),
    RowColumnPage(),
    FlexPage(),
    WrapFlowPage(),
    StackPage(),
    AlignPage(),
    LayoutBuilderPage(),
  ];

  final List<String> _titles = [
    '4.1 布局类组件简介',
    '4.2 布局原理与约束',
    '4.3 线性布局',
    '4.4 弹性布局',
    '4.5 流式布局',
    '4.6 层叠布局',
    '4.7 对齐与定位',
    '4.8 LayoutBuilder',
  ];

  final List<String> _descriptions = [
    '了解布局类组件的基本概念和分类',
    '理解Flutter的布局约束机制',
    'Row和Column的使用方法',
    'Flex、Expanded和Flexible的使用',
    'Wrap和Flow流式布局',
    'Stack和Positioned层叠布局',
    'Align对齐组件',
    'LayoutBuilder和AfterLayout',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 实战：第四章 布局类组件'),
        centerTitle: true,
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.info),
                label: Text('简介'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.border_all),
                label: Text('约束'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.format_align_horizontal),
                label: Text('线性'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.view_column),
                label: Text('弹性'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.grid_on),
                label: Text('流式'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.layers),
                label: Text('层叠'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.align_horizontal_left),
                label: Text('对齐'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.build),
                label: Text('Builder'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.grey[50],
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titles[_selectedIndex],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(_descriptions[_selectedIndex]),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _pages[_selectedIndex],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
