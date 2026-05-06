import 'package:flutter/material.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          children: [
            const Expanded(
              child: Center(
                child: Text("사진 저장하기", style: TextStyle(fontSize: 50.0)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    _takePhoto();
                  },
                  icon: const Icon(Icons.camera_alt_outlined),
                  iconSize: 50.0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void _takePhoto() async {
  final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);

  // 카메라를 호출하고 사진을 찍습니다.
  if (pickedImage == null) {
    return;
  }

  print("저장경로 : ${pickedImage.path}");

  // 사진을 갤러리에 저장합니다.
  final success = await GallerySaver.saveImage(pickedImage.path);
  if (success ?? false) {
    print("사진이 저장되었습니다");
  } else {
    print("사진 저장에 실패했습니다");
  }
}
