import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:task_one/page/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final m = MediaQuery.of(context);
        return MediaQuery(
          data: m.copyWith(textScaler: const TextScaler.linear(1)),
          child: MaterialApp(
            theme: ThemeData(fontFamily: "OpenSans"),
            debugShowCheckedModeBanner: false,
            home: HomePage(),
          ),
        );
      },
    );
  }
}
