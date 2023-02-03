import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/screens/drug_details.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/principal_screen.dart';
class DrugsSheet extends StatefulWidget {

  static String id = 'drugs_screen';

  DrugsSheet({Key? key}) : super(key: key){
    _stream = _reference.snapshots();
  }

  CollectionReference _reference = FirebaseFirestore.instance.collection('Drugs');

  late Stream<QuerySnapshot> _stream;

  @override
  State<DrugsSheet> createState() => _DrugsSheetState();
}

class _DrugsSheetState extends State<DrugsSheet> {

  String name = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, PrincipalPage.id);
          },
          icon: Icon(
            FontAwesomeIcons.home,
          ),
        ),
        title: Card(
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
      body: StreamBuilder<QuerySnapshot> (
        stream: FirebaseFirestore.instance.collection('Drugs').snapshots(),
        builder: (context, snapshots) {
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),)
              : ListView.builder(
              itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, index){
                var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;

                if(name.isEmpty){
                  return ListTile(
                    title: Text(
                      data['Drug Name'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      data['Drug Serial Number'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                          DrugsDetails(drugsDetails: data)));
                    },
                  );
                }
                if(data['Drug Name'].toString().toLowerCase().startsWith(name.toLowerCase())){
                  return ListTile(
                    title: Text(
                      data['Drug Name'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      data['Drug Serial Number'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                          DrugsDetails(drugsDetails: data)));
                    },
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
