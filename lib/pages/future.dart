import 'package:flutter/material.dart';

class FuturePage extends StatelessWidget {
  const FuturePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المستقبل'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_empty, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 20),
            Text('قريباً...', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            const Text('هذه الصفحة قيد التطوير'),
          ],
        ),
      ),
    );
  }
}
