import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('اپ من')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('دکمه زیر را بزن تا ویجت آپدیت شود'),
              ElevatedButton(
                onPressed: () async {
                  await HomeWidget.saveWidgetData<String>('price', '58,500');
                  await HomeWidget.updateWidget(name: 'CurrencyWidgetProvider');
                },
                child: const Text('آپدیت ویجت ارز'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
