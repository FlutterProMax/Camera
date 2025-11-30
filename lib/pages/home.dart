import 'package:camera/service/PrefsService.dart';
import 'package:camera/theme/dark.dart';
import 'package:camera/theme/light.dart';
import 'package:camera/widget/Drawer.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    get();
  }

  String name = '';
  String phone = '';

  Future<void> get() async {
    PrefsService service = PrefsService();
    List<String> data = await service.getData();

    setState(() {
      name = data[0];
      phone = data[1];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      drawer: DrawerApp(),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0.1,
        shadowColor: Colors.white,
        title: Text("Home",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "Welcome, $name",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      )
    );
  }
}
