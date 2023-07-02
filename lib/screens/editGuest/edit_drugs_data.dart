import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_web_app/screens/editGuest/edit_specific_drug.dart';
import 'package:my_web_app/screens/editGuest/add_new_drug.dart';

class DrugsData extends StatefulWidget {

  static String id = 'drug_data';

  const DrugsData({Key? key, required this.docId}) : super(key: key);

  final String docId;

  @override
  State<DrugsData> createState() => _DrugsDataState();
}

class _DrugsDataState extends State<DrugsData> {
  @override
  Widget build(BuildContext context) {

    double height = MediaQuery
        .of(context)
        .size
        .height;
    double width = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade900,
        title: Text(
          'The Drugs data',
        ),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                    NewDrug(ItemId: widget.docId)));
              },
              child: Text(
                'Add New Drug',
                style: TextStyle(
                    color: Colors.white
                ),
              ))
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Drugs').snapshots(),
        builder: (context, snapshots){
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),
          ) : ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, val) {
                var drugInfo = snapshots.data!.docs[val].data() as Map<String, dynamic>;
                String docItem = snapshots.data!.docs[val].id;
                String itemID = widget.docId;
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: width * .3 ,
                              // height: height * .35,
                              child: Image.network(drugInfo['DrugImage']),
                            ),
                            // Text('Drug name:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                            SizedBox(height: 5,),
                            Text(
                              drugInfo['Drug Name'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 15,),
                            // Text('Image'),
                            // SizedBox(width: 5,),

                          ],
                        ),
                        SizedBox(width: 15,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height:10,),
                            Row(
                              children: [
                                Text('Serial Number:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                SizedBox(width: 5,),
                                Text(
                                  drugInfo['Drug Serial Number'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Text('Drug dose:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                SizedBox(width: 5,),
                                Text(
                                  drugInfo['Drug Dose'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 10,),
                        IconButton(
                            onPressed: (){
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                  EditThisDrug(thisDrug: drugInfo, DocItem:docItem, ItemId: itemID)));
                            },
                            icon: Icon(
                                Icons.edit
                            ),
                        ),
                        SizedBox(width: 10,),
                        IconButton(
                            onPressed: () async{
                              await FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Drugs')
                                  .doc(docItem).delete();

                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${drugInfo['Name: ']} is deleted',
                                      style: TextStyle(
                                        color: Colors.red[100],
                                      ),
                                    ),
                                    action: SnackBarAction(
                                      label: 'Undo',
                                      onPressed: () async{
                                        try{
                                          await FirebaseFirestore.instance.collection('Guests').doc(widget.docId).collection('Drugs')
                                              .doc(docItem).set(drugInfo);
                                        } catch(e){
                                          print(e);
                                        }
                                      },
                                    ),
                                  )
                              );
                            },
                            icon: Icon(
                                Icons.delete
                            )
                        )
                      ],
                    ),
                    SizedBox(height: 15,)
                  ],
                );
                //   Row(
                //   children: [
                //     Container(
                //       width: width * .3 * .3,
                //       height: height * .35,
                //       child: CircleAvatar(
                //         // backgroundImage: AssetImage('images/p1.jpg'),
                //         backgroundImage: NetworkImage(drugInfo['DrugImage']),
                //         minRadius: 25,
                //         maxRadius: 57,),
                //     ),
                //     SizedBox(width: 5,),
                //     Column(
                //       children: [
                //         Row(
                //           children: [
                //             Text('Drug name:'),
                //             SizedBox(width: 5,),
                //             Text(
                //               drugInfo['Drug Name'],
                //               maxLines: 1,
                //               overflow: TextOverflow.ellipsis,
                //               style: TextStyle(
                //                   color: Colors.black54,
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.bold),
                //             ),
                //             SizedBox(width: 10,),
                //             Text('Drug dose:'),
                //             SizedBox(width: 5,),
                //             Text(
                //               drugInfo['Drug Dose'],
                //               maxLines: 1,
                //               overflow: TextOverflow.ellipsis,
                //               style: TextStyle(
                //                   color: Colors.black54,
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.bold),
                //             ),
                //           ],
                //         ),
                //         SizedBox(height: 10,),
                //         Row(
                //           children: [
                //             Text('Serial Number:'),
                //             SizedBox(width: 5,),
                //             Text(
                //               drugInfo['Drug Serial Number'],
                //               maxLines: 1,
                //               overflow: TextOverflow.ellipsis,
                //               style: TextStyle(
                //                   color: Colors.black54,
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.bold),
                //             ),
                //           ],
                //         )
                //       ],
                //     ),
                //     SizedBox(width: 5,),
                //     IconButton(
                //         onPressed: (){
                //           Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                //               EditThisDrug(thisDrug: drugInfo, DocItem:docItem, ItemId: itemID)));
                //         },
                //         icon: Icon(
                //             Icons.edit
                //         ))
                //   ],
                // );
              }
          );
        },
      ),
    );
  }
}
