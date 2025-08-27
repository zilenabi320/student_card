import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_third_app/dataupdate.dart';
import 'package:flutter/material.dart';

class StudentCard extends StatefulWidget {
  const StudentCard({super.key});

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Card'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            StreamBuilder(
              stream:
                  FirebaseFirestore.instance
                      .collection('Studentdata')
                      .snapshots(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.data == null) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.data.docs.length == null) {
                  return Center(child: Text('Data not found'));
                }
                final data = snapshot.data.docs;
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (BuildContext context, int index) {
                    String namedata = data[index]['Name'];
                    String fathernamedata = data[index]['FName'];
                    String classnamedata = data[index]['Class'];
                    String sectiondata = data[index]['Section'];
                    String rollnodata = data[index]['Rollno'];
                    String sessiondata = data[index]['Session'];
                    String deleteid = data[index].id;
                    data[index].id;
                    return Card(
                      child: ListTile(
                        title: Column(
                          children: [
                            Container(
                              height: 310,
                              width: 400,
                              color: Colors.white,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: 80,
                                        width: 80,
                                        child: Image.asset('images/logo1.jpg'),
                                      ),
                                      Container(
                                        height: 60,
                                        width: 320,
                                        color: Colors.blue,
                                        child: Column(
                                          children: [
                                            Text(
                                              'GOVT. COLLEGE OF SCIENCE',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                              ),
                                            ),
                                            Text(
                                              'WAHDAT ROAD, LAHORE',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 200,
                                        width: 250,
                                        color: Colors.white,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Name : $namedata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            Text(
                                              'Father Name : $fathernamedata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            Text(
                                              'Class Name : $classnamedata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            Text(
                                              'Section : $sectiondata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            Text(
                                              'Roll No : $rollnodata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            Text(
                                              'Session : $sessiondata',
                                              style: TextStyle(fontSize: 20),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 130,
                                        width: 130,
                                        color: Colors.amber,
                                        child: Image.network(
                                          data[index]['url'],
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    height: 30,
                                    width: 400,
                                    color: Colors.blue,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Valid upto: April 30,2024',
                                          style: TextStyle(
                                            color: Colors.yellow,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        leading: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => Update(
                                      docId: data[index].id,
                                      rollno: data[index]['Rollno'],
                                      fname: data[index]['FName'],
                                      section: data[index]['Section'],
                                      name: data[index]['Name'],
                                      session: data[index]['Session'],
                                      classis: data[index]['Class'],
                                    ),
                              ),
                            );
                          },
                          icon: Icon(Icons.edit),
                        ),
                        trailing: IconButton(
                          onPressed: () async {
                            await FirebaseFirestore.instance
                                .collection('Studentdata')
                                .doc(deleteid)
                                .delete();
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
