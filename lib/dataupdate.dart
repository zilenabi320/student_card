import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_third_app/dataread.dart';
import 'package:flutter/material.dart';

class Update extends StatefulWidget {
  final String docId;
  final String rollno;
  final String fname;
  final String name;
  final String section;
  final String session;
  final String classis;
  Update({
    required this.docId,
    required this.rollno,
    required this.fname,
    required this.section,
    required this.name,
    required this.session,
    required this.classis,
  });

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  TextEditingController nameController = TextEditingController();
  TextEditingController fathernameController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController sectionController = TextEditingController();
  TextEditingController rollnoController = TextEditingController();
  TextEditingController sessionController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController.text = widget.name;
    fathernameController.text = widget.fname;
    rollnoController.text = widget.classis;
    classController.text = widget.section;
    sectionController.text = widget.rollno;
    sessionController.text = widget.session;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Update Data",
          // style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.blueGrey.shade100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            // Text(
            //   "Edit Data Here",
            //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            // ),
            SizedBox(height: 10),
            Center(
              child: Container(
                padding: EdgeInsets.all(16),
                width: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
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
                    SizedBox(height: 16),
                    TextField(
                      controller: fathernameController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Enter your Father Name',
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

                    SizedBox(height: 16),
                    TextField(
                      controller: classController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Enter your class',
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
                    SizedBox(height: 16),
                    TextField(
                      controller: sectionController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Enter your Section',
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
                    SizedBox(height: 16),
                    TextField(
                      controller: rollnoController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Enter your Roll no',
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
                    SizedBox(height: 16),
                    TextField(
                      controller: sessionController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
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
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          FirebaseFirestore.instance
                              .collection('Studentdata')
                              .doc(widget.docId)
                              .update({
                                'Name': nameController.text,
                                'FName': fathernameController.text,
                                'Class': classController.text,
                                'Section': sectionController.text,
                                'Rollno': rollnoController.text,
                                'Session': sessionController.text,
                              });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StudentCard(),
                            ),
                          );
                        },
                        child: Text(
                          "Update",
                          style: TextStyle(color: Colors.black, fontSize: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
