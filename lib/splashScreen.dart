import 'package:flutter/material.dart';
import 'package:easy_splash_screen/easy_splash_screen.dart';
import 'home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return EasySplashScreen(
      logo: Image.asset('assets/logobook.jpeg'),
      title: Text(
        "Buku Cerita",
        style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(121, 31, 142, 239)),
      ),
      backgroundColor: Color.fromARGB(255, 31, 222, 75),
      showLoader: true,
      loadingText: Text("Loading..."),
      navigator: Home(),
      durationInSeconds: 3,
    );
  }
}
