import 'package:camera/pages/Register.dart';
import 'package:camera/pages/home.dart';
import 'package:camera/theme/ThemeManager.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camera/service/PrefsService.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeManager(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyApp(),
      ),
    )
  );
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    check();
  }

  Future<void> check() async {
    final miya = await SharedPreferences.getInstance();

    final isAuthenticated = await miya.getBool('isRegistered');

    // ro'yhatdan o'tmagan bo'lsa
    if(isAuthenticated == null || isAuthenticated == false){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => Register()
        ),
      );
    }
    // ro'yhatdan o'tgan bo'lsa
    else{
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => Home()
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
