import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_web_app/screens/editGuest/edit_specific_relative.dart';
import 'package:my_web_app/screens/editGuest/add_new_relative.dart';

class RelativeEdit extends StatefulWidget {

  static String id = 'edit_relative_Info';



  const RelativeEdit({Key? key, required this.docID}) : super(key: key);

  //final Map<String, dynamic> relativeData;
  final String docID;

  @override
  State<RelativeEdit> createState() => _RelativeEditState();
}


class _RelativeEditState extends State<RelativeEdit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade900,
        title: Text(
          'The relative Info',
        ),
        actions: [TextButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                  NewRelative(itemId: widget.docID)));
            },
            child: Text('Add new relative',
              style: TextStyle(
                  color: Colors.white
              ),))],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('Guests').doc(widget.docID).collection('Relatives').snapshots(),
        builder: (context, snapshots){
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),
          ) : ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, val) {
                var relativeInfo = snapshots.data!.docs[val].data() as Map<String, dynamic>;
                String docItem = snapshots.data!.docs[val].id;
                String itemID = widget.docID;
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
                              relativeInfo['Name: '],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.brown.shade900,
                                  fontSize: 16,
                                  ),
                            ),
                            SizedBox(width: 10,),
                            Text('Relation: ',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              relativeInfo['Relation: '],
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
                            Text('Contacts: ',style: TextStyle(color: Colors.cyan.shade900,fontWeight: FontWeight.bold),),
                            SizedBox(width: 5,),
                            Text(
                              relativeInfo['Contacts: '],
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
                              EditThisRelative(theirRelative: relativeInfo, DocItem:docItem, ItemId: itemID)));
                        },
                        icon: Icon(
                            Icons.edit
                        )
                    ),
                    SizedBox(width: 10,),
                    IconButton(
                        onPressed: () async{
                          await FirebaseFirestore.instance.collection('Guests').doc(widget.docID).collection('Relatives')
                              .doc(docItem).delete();
                        },
                        icon: Icon(
                            Icons.delete
                        )
                    )
                  ],
                );
              }
          );
        },
      ),
    );
  }
}

