import 'dart:io';

//import 'package:firebase/Enter.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'login.dart';
import 'main.dart';
class Add extends StatefulWidget {
  const Add({super.key});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  bool isSwitched =true;
  File? _image;

  Future<void> _pickImage() async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }

  Future<void> _pickImagecam() async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }
  @override
  Widget build(BuildContext context) {

    var themePro = Provider.of<ThemePr>(context);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("welcome",style: TextStyle(fontSize: 60,color: Colors.purple),)),
      ),
      body: Center(
        child: ClipRRect(borderRadius: BorderRadius.circular(400),
            child: _image == null
                ? const Text('No image selected.')
                : Image.file(_image!,fit: BoxFit.fill,height: 200,width: 200,)
        ),
      ),
      floatingActionButton: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () => _pickImage(),
              heroTag: 'galleryBtn',
              child: const Icon(Icons.photo_library),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () => _pickImagecam(),
              heroTag: 'cameraBtn',
              child: const Icon(Icons.camera_alt),
            ),

            Center(
              child: ListTile(
                  trailing: Switch(
                      value: themePro.darkmode,
                      onChanged: (value)
                      {

                        themePro.update(dark: value);

                      }
                  )
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Asd()));
              }, child: Text("logout",style: TextStyle(fontSize: 20,),)),
            )

          ],
        ),
      ),

    );
  }
}


// class ThemeNotifier extends ValueNotifier<ThemeMode> {
//   ThemeNotifier() : super(ThemeMode.light);
//
//   void toggleTheme(bool isDarkMode) {
//     value = isDarkMode ? ThemeMode.dark : ThemeMode.light;
//   }
// }