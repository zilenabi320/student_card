import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_third_app/dataread.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'dart:io';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  //android
  File? photo;

  //Web
  Uint8List? image;

  // Store image Url

  String imageUrl = '';

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    // For Web
    if (kIsWeb) {
      image = await pickedFile!.readAsBytes();
    }
    setState(() {});
    // for android
    if (pickedFile != null) {
      photo = File(pickedFile.path);
    }
  }

  Future<void> uploadImage() async {
    try {
      if (image == null) {
        throw Exception("No Image Selected");
      }

      // Convert Uint8List to a file-like structure for upload.
      final url = Uri.parse("https://api.cloudinary.com/v1_1/dnqppbys8/upload");

      // Create the request.
      final request = http.MultipartRequest('POST', url);

      // Add fields for Cloudinary.upload
      request.fields['upload_preset'] = 'upload-image';

      // Add the image as a file.
      request.files.add(
        http.MultipartFile.fromBytes('file', image!, filename: 'image.png'),
      );

      // Send the request.
      final response = await request.send();

      if (response.statusCode == 200) {
        final responseString = await response.stream.bytesToString();
        final jsonMap = json.decode(responseString);

        setState(() {
          imageUrl = jsonMap['secure_url'];
        });

        await FirebaseFirestore.instance.collection('Studentdata').doc().set({
          'Name': nameController.text,
          'FName': fathernameController.text,
          'Class': classController.text,
          'Section': sectionController.text,
          'Rollno': rollnoController.text,
          'Session': sessionController.text,
          'url': imageUrl,
        });

        print(
          "Signature uploaded url saved to firestore successfully: $imageUrl",
        );
      } else {
        print("Failed to upload signature: ${response.statusCode}");
      }
    } catch (e) {
      print("Error uploading signature: $e");
    }
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController fathernameController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController sectionController = TextEditingController();
  TextEditingController rollnoController = TextEditingController();
  TextEditingController sessionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Enter Student Details',
          style: TextStyle(color: Colors.amber, fontSize: 30),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: Center(
        child: Container(
          // color: Colors.blueGrey,
          width: 440,
          child: Column(
            children: [
              SizedBox(height: 10),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Name',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: fathernameController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Father name',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: classController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Class',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: sectionController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Class Section',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: rollnoController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Rollno',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: sessionController,
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  hintText: 'Enter your Session',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.black),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 50,
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    pickImage();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  child: Text(
                    'Add Your Image',
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 100,
                width: 100,
                color: Colors.grey,
                child:
                    image != null
                        ? Image.memory(image!)
                        : photo != null
                        ? Image.file(photo!)
                        : Center(child: Text('No Image here')),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 50,
                width: 200,
                child: ElevatedButton(
                  onPressed: () {
                    uploadImage();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StudentCard()),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.lime),
                  child: Text(
                    'Submit',
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
