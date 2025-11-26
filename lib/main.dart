import 'package:flutter/material.dart';
import 'package:kabar/views/spalshview.dart';

void main() {
  runApp(const Kabar());
}
class Kabar extends StatelessWidget {
  const Kabar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,


      home:SplashView(),
    );
  }
}

