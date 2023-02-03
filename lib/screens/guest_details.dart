import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class GuestDetails extends StatelessWidget {

  static String id = 'guests_details';

  const GuestDetails({Key? key, required this.guestDetails, required this.docId}) : super(key: key);

  final Map<String, dynamic> guestDetails;
  final String docId;
  //final Map drugs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${guestDetails['Name']}\'s Information'
        ),
      ),
      body: ListView(
          padding: EdgeInsets.all(16),
        children : [
          Container(
            padding: EdgeInsets.all(10),
          child: InputDecorator(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'guest Info',
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Name: '),
                    SizedBox(width: 5,),
                    Text(
                      guestDetails['Name'],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10,),
                    Text('Gender'),
                    SizedBox(width: 5,),
                    Text(
                        guestDetails['Gender'],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10,),
                    Text('Age: '),
                    SizedBox(width: 5,),
                    Text(
                        guestDetails['Age'],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10,),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Text('Image :'),
                    SizedBox(width: 5,),
                    Container(
                      width: 200,
                        child: Text(
                            guestDetails['Image'],
                          style: TextStyle(
                              color: Colors.black54,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        )
                    ),
                    SizedBox(width: 10,),
                    Text('Room number: '),
                    SizedBox(width: 5,),
                    Text(
                        guestDetails['Room number'],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
          SizedBox(height: 24,),
          Container(
            padding: EdgeInsets.all(10),
            child: InputDecorator(
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Relatives Info'
              ),
              child: StreamBuilder<QuerySnapshot> (
                stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Relatives').snapshots(),
                builder: (context, snapshots) {
                  return (snapshots.connectionState == ConnectionState.waiting)
                      ? Center(
                    child: CircularProgressIndicator(),
                  ) : ListView.builder(
                    shrinkWrap: true,
                    primary: false,
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, val) {
                      var relativeData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                      return Column(
                        children: [
                          SizedBox(height: 15,),
                          Row(
                            children: [
                              Text('Name:'),
                              SizedBox(width: 5,),
                              Text(
                                relativeData['Name: '],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 10,),
                              Text('Relation: '),
                              SizedBox(width: 5,),
                              Text(
                                relativeData['Relation: '],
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
                              Text('Contacts: '),
                              SizedBox(width: 5,),
                              Text(
                                relativeData['Contacts: '],
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 15,),
                            ],
                          )
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 24,),
          Container(
            padding: EdgeInsets.all(10),
            child: InputDecorator(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Drugs Info'
              ),
              child: StreamBuilder<QuerySnapshot> (
                stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Drugs').snapshots(),
                builder: (context, snapshots) {
                  return (snapshots.connectionState == ConnectionState.waiting)
                      ? Center(
                    child: CircularProgressIndicator(),
                  ) : ListView.builder(
                    shrinkWrap: true,
                    primary: false,
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, val) {
                      var drugData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                      return Column(
                        children: [
                          SizedBox(height: 15,),
                          Row(
                            children: [
                              Text('Drug name:'),
                              SizedBox(width: 5,),
                              Text(
                                drugData['Drug Name'],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 10,),
                              Text('Drug dose:'),
                              SizedBox(width: 5,),
                              Text(
                                drugData['Drug Dose'],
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
                              Text('Serial Number:'),
                              SizedBox(width: 5,),
                              Text(
                                drugData['Drug Serial Number'],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 15,),
                              Text('Image'),
                              SizedBox(width: 5,),
                              Container(
                                width: 600,
                                child: Text(
                                  drugData['DrugImage'],
                                  // maxLines: 1,
                                  // overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          )
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 24,),
          Container(
            padding: EdgeInsets.all(10),
            child: InputDecorator(
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Doctor Info'
              ),
              child: StreamBuilder<QuerySnapshot> (
                stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Doctors').snapshots(),
                builder: (context, snapshots) {
                  return (snapshots.connectionState == ConnectionState.waiting)
                      ? Center(
                    child: CircularProgressIndicator(),
                  ) : ListView.builder(
                    shrinkWrap: true,
                    primary: false,
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, val) {
                      var doctorData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                      return Column(
                        children: [
                          SizedBox(height: 15,),
                          Row(
                            children: [
                              Text('Name:'),
                              SizedBox(width: 5,),
                              Text(
                                doctorData['Name: '],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 10,),
                              Text('Speciality: '),
                              SizedBox(width: 5,),
                              Text(
                                doctorData['Speciality: '],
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
                              Text('Address: '),
                              SizedBox(width: 5,),
                              Text(
                                doctorData['Address: '],
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 15,),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Text('Contacts: '),
                              SizedBox(width: 5,),
                              Text(
                                doctorData['Contacts: '],
                                style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 15,),
                            ],
                          )
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
      ]
      ),
    );
  }
}
