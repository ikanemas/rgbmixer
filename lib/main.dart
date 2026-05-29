import 'package:flutter/material.dart';

import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Color Mixer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ColorMixerPage(),
    );
  }
}

class ColorMixerPage extends StatefulWidget {
  const ColorMixerPage({super.key});

  @override
  State<ColorMixerPage> createState() => _ColorMixerPageState();
}

class _ColorMixerPageState extends State<ColorMixerPage> {
  int red = 120;
  int green = 160;
  int blue = 220;

  Color get selectedColor => Color.fromARGB(255, red, green, blue);

  void updateRed(double value) {
    setState(() {
      red = value.round();
    });
  }

  void updateGreen(double value) {
    setState(() {
      green = value.round();
    });
  }

  void updateBlue(double value) {
    setState(() {
      blue = value.round();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('RGB Color Mixer'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ColorCircle(color: selectedColor),
                  const SizedBox(height: 32),
                  Text(
                    'RGB($red, $green, $blue)',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 24),
                  ColorValueChanger(
                    label: 'Red',
                    value: red,
                    activeColor: Colors.red,
                    onChanged: updateRed,
                  ),
                  ColorValueChanger(
                    label: 'Green',
                    value: green,
                    activeColor: Colors.green,
                    onChanged: updateGreen,
                  ),
                  ColorValueChanger(
                    label: 'Blue',
                    value: blue,
                    activeColor: Colors.blue,
                    onChanged: updateBlue,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}