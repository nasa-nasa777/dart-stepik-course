// Компоновка: лейбл слева, кнопка «Git» по центру, кнопка «СмолГУ» справа,
// котик снизу по центру с отступом 42 px; нажатие на котика меняет текст лейбла.
// pubspec.yaml: url_launcher
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MaterialApp(home: LayoutPage()));

class LayoutPage extends StatefulWidget {
  const LayoutPage({super.key});

  @override
  State<LayoutPage> createState() => _LayoutPageState();
}

class _LayoutPageState extends State<LayoutPage> {
  static const initialText = 'Привет!';
  String label = initialText;

  void _open(String url) => launchUrl(Uri.parse(url));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Align(alignment: Alignment.topLeft, child: Text(label)),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () => _open('https://github.com/nasa-nasa777/dart-stepik-course'),
                child: const Text('Git проекта'),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => _open('https://www.smolgu.ru/'),
                child: const Text('СмолГУ'),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 42,
              child: Center(
                child: GestureDetector(
                  onTap: () => setState(
                    () => label = label == initialText ? 'Это котик' : initialText,
                  ),
                  child: Image.network('https://cataas.com/cat', width: 150),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
