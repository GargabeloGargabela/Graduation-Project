import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_web_app/screens/editGuest/edit_specific_doctor.dart';
import 'package:my_web_app/screens/editGuest/add_new_doctor.dart';

class DoctorsData extends StatefulWidget {

  static String id = 'doctor_data';

  const DoctorsData({Key? key, required this.docId}) : super(key: key);

  final String docId;

  @override
  State<DoctorsData> createState() => _DoctorsDataState();
}

class _DoctorsDataState extends State<DoctorsData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green.shade800,
        title: Text(
          'The Doctors data',
        ),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                    NewDoctor(ItemId: widget.docId)));
              },
              child: Text(
                'Add New Doctor',
                style: TextStyle(
                    color: Colors.white
                ),
              )
          )
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Doctors').snapshots(),
        builder: (context, snapshots) {
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),
          ) : ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, val) {
                var doctorInfo = snapshots.data!.docs[val].data() as Map<String, dynamic>;
                String docItem = snapshots.data!.docs[val].id;
                String itemID = widget.docId;
                return Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 15,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Name:',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              doctorInfo['Name: '],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.brown.shade900,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(width: 10,),
                            Text('Speciality: ',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              doctorInfo['Speciality: '],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.brown.shade900,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Address: ',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              doctorInfo['Address: '],
                              style: TextStyle(
                                color: Colors.brown.shade900,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(width: 15,),
                            Text('Contacts: ',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              doctorInfo['Contacts: '],
                              style: TextStyle(
                                color: Colors.brown.shade900,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(width: 15,),
                          ],
                        )
                      ],
                    ),
                    SizedBox(width: 5,),
                    IconButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                              EditThisDoctor(thisDoctor: doctorInfo, DocItem:docItem, ItemId: itemID)));
                        },
                        icon: Icon(
                            Icons.edit
                        )
                    ),
                    SizedBox(width: 10,),
                    IconButton(
                        onPressed: () async{
                          await FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Doctors')
                              .doc(docItem).delete();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('${doctorInfo['Name: ']} is deleted',
                                  style: TextStyle(
                                    color: Colors.red[100],
                                  ),
                                ),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () async {
                                  try{
                                    await FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Doctors')
                                        .doc(docItem).set(doctorInfo);
                                  } catch (e){
                                    print(e);
                                  }
                                },
                              ),
                            )
                          );
                        },
                        icon: Icon(
                          Icons.delete
                        ))
                  ],
                );
              }
          );
        },
      ),
    );
  }
}
