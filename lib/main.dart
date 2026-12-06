import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '友犬伴读',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isParentMode = false;
  int score = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      score = prefs.getInt('score') ?? 0;
    });
  }

  Future<void> addScore() async {
    final prefs = await SharedPreferences.getInstance();
    score += 10;
    await prefs.setInt('score', score);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isParentMode ? '家长管理页' : '友犬伴读 - 孩子端'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                isParentMode = !isParentMode;
              });
            },
            child: Text(isParentMode ? '切到孩子' : '切到家长', style: const TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('当前积分：$score', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 30),
                ElevatedButton(onPressed: addScore, child: const Text('完成学习 +10积分')),
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FloatingActionButton(
              child: const Text('🐶'),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('小狗助手'),
                    content: const Text('陪你预习、上课、复习！'),
                    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('好'))],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
