import 'package:flutter/material.dart';

void main() => runApp(const CleanerApp());

class CleanerApp extends StatelessWidget {
 const CleanerApp({super.key});

 @override
 Widget build(BuildContext context) {
 return MaterialApp(
 title: '清理大师',
 theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), useMaterial3: true),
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
 double _junkSize = 0.0;
 double _memoryUsed = 0.0;
 bool _scanning = false;
 bool _cleaning = false;

 Future<void> _scanJunk() async {
 setState(() { _scanning = true; _junkSize = 0; });
 await Future.delayed(const Duration(seconds: 2));
 if (mounted) setState(() { _scanning = false; _junkSize = 1256.8; });
 }

 Future<void> _cleanJunk() async {
 setState(() { _cleaning = true; });
 await Future.delayed(const Duration(seconds: 2));
 if (mounted) setState(() { _cleaning = false; _junkSize = 0; });
 }

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('清理大师'), centerTitle: true, elevation: 0),
 body: Padding(
 padding: const EdgeInsets.all(20),
 child: Column(
 children: [
 // 垃圾清理卡片
 Card(
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
 child: Padding(
 padding: const EdgeInsets.all(24),
 child: Column(
 children: [
 Row(mainAxisAlignment: MainAxisAlignment.center, children: [
 Icon(Icons.delete_sweep, size: 32, color: Theme.of(context).colorScheme.primary),
 const SizedBox(width: 10),
 Text('垃圾清理', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
 ]),
 const SizedBox(height: 16),
 Text('${_junkSize.toStringAsFixed(1)} MB', style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
 const SizedBox(height: 20),
 SizedBox(width: double.infinity, height: 48,
 child: FilledButton.icon(
 onPressed: _scanning || _cleaning ? null : (_junkSize > 0 ? _cleanJunk : _scanJunk),
 icon: Icon(_cleaning ? Icons.cleaning_services : _junkSize > 0 ? Icons.delete_outline : Icons.search),
 label: Text(_cleaning ? '清理中...' : _junkSize > 0 ? '立即清理' : '扫描垃圾'),
 style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), textStyle: const TextStyle(fontSize: 16)),
 ),
 ),
 ],
 ),
 ),
 ),
 const SizedBox(height: 16),
 // 内存清理卡片
 Card(
 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
 child: Padding(
 padding: const EdgeInsets.all(24),
 child: Column(
 children: [
 Row(mainAxisAlignment: MainAxisAlignment.center, children: [
 Icon(Icons.memory, size: 32, color: Colors.orange),
 const SizedBox(width: 10),
 Text('内存加速', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
 ]),
 const SizedBox(height: 16),
 LinearProgressIndicator(value: _memoryUsed / 100, minHeight: 12, borderRadius: BorderRadius.circular(6), backgroundColor: Colors.grey[200]),
 const SizedBox(height: 8),
 Text('已使用 ${_memoryUsed.toStringAsFixed(0)}%', style: Theme.of(context).textTheme.bodyLarge),
 const SizedBox(height: 20),
 SizedBox(width: double.infinity, height: 48,
 child: OutlinedButton.icon(
 onPressed: () { setState(() { _memoryUsed = 25 + (_memoryUsed * 0.7); }); },
 icon: const Icon(Icons.speed),
 label: const Text('一键加速', style: TextStyle(fontSize: 16)),
 style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
 ),
 ),
 ],
 ),
 ),
 ),
 ],
 ),
 ),
 bottomNavigationBar: BottomNavigationBar(items: const [BottomNavigationBarItem(icon: Icons.home, label: '首页'), BottomNavigationBarItem(icon: Icons.settings, label: '设置')], currentIndex: 0, onTap: (_) {}),
 );
 }
}
