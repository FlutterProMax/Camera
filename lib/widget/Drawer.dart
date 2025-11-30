import 'dart:io';

import 'package:camera/service/ImageService.dart';
import 'package:camera/service/PrefsService.dart';
import 'package:camera/theme/ThemeManager.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DrawerApp extends StatefulWidget {
  const DrawerApp({super.key});

  @override
  State<DrawerApp> createState() => _DrawerAppState();
}

class _DrawerAppState extends State<DrawerApp> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    get();
  }

  String name = '';
  String phone = '';
  String? photo;
  
  Future<void> get() async {
    PrefsService service = PrefsService();
    List<String> data = await service.getData();
    photo = await service.getImage();
    setState(() {});
    
    setState(() {
      name = data[0];
      phone = data[1];
    });
  }


  Future<void> changeImage(bool fromCamera) async {
    final imageService = ImageService();
    final service = PrefsService();
    final file = fromCamera
        ? await imageService.pickFromCamera()
        : await imageService.pickFromGallery();

    if(file != null){
      await service.saveImage(file.path);
      setState(() {
        photo = file.path;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
              accountName: Text(name),
              accountEmail: Text("${name}@gmail.com"),
              currentAccountPicture: GestureDetector(
                onTap: (){
                  showModalBottomSheet(
                    context: context, 
                    builder: (context) => Padding(
                      padding: const EdgeInsets.all(28.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                              onPressed: (){
                                Navigator.pop(context);
                                changeImage(true);
                              },
                              icon: Icon(
                                Icons.camera_alt_outlined,
                                color: Colors.red,
                                size: 40,
                              )
                          ),
                          IconButton(
                              onPressed: (){
                                Navigator.pop(context);
                                changeImage(false);
                              },
                              icon: Icon(
                                Icons.photo,
                                color: Colors.red,
                                size: 40,
                              )
                          ),
                        ],
                      ),
                    )
                  );
                },
                child: CircleAvatar(
                  backgroundImage: photo == null
                   ? AssetImage("assets/profile.jpg")
                    as ImageProvider
                  : FileImage(File(photo!))
                  ,
                ),
              ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notifications"),
          ),
          ListTile(
            leading: Icon(Icons.share),
            title: Text("Share"),
          ),

        ],
      ),
    );
  }
}

