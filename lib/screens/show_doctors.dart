import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ShowDoctors extends StatefulWidget {

  static String id = 'show_doctors';

  const ShowDoctors({Key? key}) : super(key: key);

  @override
  State<ShowDoctors> createState() => _ShowDoctorsState();
}

class _ShowDoctorsState extends State<ShowDoctors> {

  String name = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctors'),

        actions: [
          SizedBox(
            width: 300,
              height: 50,
              child: Card(
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search...',
                  ),
                  onChanged: (value){
                    setState(() {
                      name = value;
                    });
                  },
                ),
              ),
          ),
        ],

      ),
      body: StreamBuilder<QuerySnapshot> (
        stream: FirebaseFirestore.instance.collection('Doctors').snapshots(),
        builder: (context, snapshots) {
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),)
              : ListView.builder(
              itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, index){
                var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;

                if(name.isEmpty) {
                  return ListTile(
                    title: Text(
                      data['Name: '],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      data['Speciality: '],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  );
                }
                if((data['Name: '].toString().toLowerCase().startsWith(name.toLowerCase()))||
                    (data['Speciality: '].toString().toLowerCase().startsWith(name.toLowerCase()))){
                  return ListTile(
                    title: Text(
                      data['Name: '],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      data['Speciality: '],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  );
                }
                return Container();
              }
          );
        },
      ),
    );
  }
}
