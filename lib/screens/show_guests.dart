import 'package:flutter/material.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:my_web_app/screens/guest_details.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/principal_screen.dart';



late Stream<QuerySnapshot> _streamRecords;

class ShowGuests extends StatefulWidget {

  static String id = 'show_guests_screen';

  const ShowGuests({Key? key}) : super(key: key);

  @override
  State<ShowGuests> createState() => _ShowGuestsState();
}

class _ShowGuestsState extends State<ShowGuests> {

  String name = '';
  // List<Map<String, dynamic>> data = [];
  //
  // List dataList = [];
  //
  // List guestRecords = [];
  // final CollectionReference collectionReference = FirebaseFirestore.instance.collection('Guests');

  // Future getData() async {
  //   try {
  //     //to get data from all documents
  //     await collectionReference.get().then((querySnapshot){
  //       for (var result in querySnapshot.docs) {
  //         guestRecords.add(result.data());
  //       }
  //     });
  //
  //     return guestRecords;
  //   }catch (e) {
  //     debugPrint("Error: $e");
  //     return null;
  //   }
  // }

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   _streamRecords = FirebaseFirestore.instance.collection('Guests').snapshots();
  // }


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
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AddGuest.id);
              },

              child: Text(
                'New guest',
                style: TextStyle(
                  color: Colors.white
                ),
              ),),
        ],
      ),


      body: StreamBuilder<QuerySnapshot> (
        stream: FirebaseFirestore.instance.collection('Guests').snapshots(),
        builder: (context, snapshots) {
          return (snapshots.connectionState == ConnectionState.waiting)
              ? Center(
            child: CircularProgressIndicator(),)
              : ListView.builder(
            itemCount: snapshots.data!.docs.length,
              itemBuilder: (context, index){
              var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;
              String docItem = snapshots.data!.docs[index].id;

              if(name.isEmpty) {
                return ListTile(
                  title: Text(
                    data['Name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    data['Room number'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        GuestDetails(guestDetails: data, docId: docItem,)));
                  },
                );
              }
              if((data['Name'].toString().toLowerCase().startsWith(name.toLowerCase()))||
                  (data['Room number'].toString().toLowerCase().startsWith(name.toLowerCase()))){
                return ListTile(
                  title: Text(
                    data['Name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    data['Room number'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        GuestDetails(guestDetails: data, docId: docItem,)));
                  },
                );
              }
              return Container();
              }
          );
        },
      ),
      // body: FutureBuilder(
      //   future: getData(),
      //   builder: (context, snapshot){
      //     if(snapshot.hasError){
      //       return const Text('Something went wrong',);
      //     }
      //     if(snapshot.connectionState == ConnectionState.done){
      //       dataList = snapshot.data as List;
      //       return buildItems(dataList);
      //     }
      //     return const Center(child: CircularProgressIndicator(),);
      //   },
      //
      // )
    );
  }

  Widget buildItems(dataList) => ListView.separated(
    padding: const EdgeInsets.all(8),
      itemBuilder: (BuildContext context, int index) {
      return ListTile(
        // leading: CircleAvatar(
        //   backgroundImage: NetworkImage(dataList[index]['Image']),
        // ),
        title: Text(
          dataList[index]['Name'],
        ),
        subtitle: Text(
          dataList[index]['Age'],
        ),
        trailing: Text(
          dataList[index]['Room number'],
        ),
      );
      if(dataList[index]['Name'].toString().startsWith(name.toLowerCase())){
        return ListTile(
          // leading: CircleAvatar(
          //   backgroundImage: NetworkImage(dataList[index]['Image']),
          // ),
          title: Text(
            dataList[index]['Name'],
          ),
          subtitle: Text(
            dataList[index]['Age'],
          ),
          trailing: Text(
            dataList[index]['Room number'],
          ),
        );
      }
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
      itemCount: dataList.length,
  );
}