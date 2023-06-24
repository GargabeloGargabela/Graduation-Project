import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';

class NewDoctor extends StatefulWidget {

  static String id = 'new_doctor';

  const NewDoctor({Key? key, required this.ItemId}) : super(key: key);

  final String ItemId;

  @override
  State<NewDoctor> createState() => _NewDoctorState();
}

final controllerDoctorName = TextEditingController();
final controllerDoctorSpecialist = TextEditingController();
final controllerDoctorAddress = TextEditingController();
final controllerDoctorContacts = TextEditingController();

class _NewDoctorState extends State<NewDoctor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade900,
        title: Text('add new doctor'),
      ),
      body: InputDecorator(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Doctors Info',
          floatingLabelStyle:
          MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
            final Color color = states.contains(MaterialState.error)
                ? Theme.of(context).colorScheme.error
                : Colors.brown.shade900;
            return TextStyle(color: color, letterSpacing: 1.3);}),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 350,
                  height: 50,
                  child: TextField(
                    style: TextStyle(color: Colors.brown.shade900),
                    controller: controllerDoctorName,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Name ',
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                SizedBox(
                  width: 350,
                  height: 50,
                  child: TextField(
                    style: TextStyle(color: Colors.brown.shade900),
                    controller: controllerDoctorSpecialist,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Speciality',
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 10,),
                SizedBox(
                  width: 350,
                  height: 50,
                  child: TextField(
                    style: TextStyle(color: Colors.brown.shade900),
                    controller: controllerDoctorAddress,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Address ',
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                SizedBox(
                  width: 350,
                  height: 50,
                  child: TextField(
                    style: TextStyle(color: Colors.brown.shade900),
                    controller: controllerDoctorContacts,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'The contacts (Separate them by (as 01.. - 01..) ) ',
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: StadiumBorder(),
                          primary: Colors.cyan[900],
                          onPrimary: Colors.white,
                          onSurface: Colors.blueGrey,
                        ),
                        onPressed: () async {
                          try{
                            await FirebaseFirestore.instance.collection('Guests')
                                .doc(widget.ItemId).collection('Doctors').add(
                                {
                                  'Name: ': controllerDoctorName.text,
                                  'Speciality: ': controllerDoctorSpecialist.text,
                                  'Address: ': controllerDoctorAddress.text,
                                  'Contacts: ': controllerDoctorContacts.text,
                                }
                            );

                            final doctorExist =  await FirebaseFirestore.instance.collection('Doctors')
                                .where('Name: ', isEqualTo: controllerDoctorName.text).get();
                            if(doctorExist.docs.isNotEmpty){
                              final docID = doctorExist.docs.first.id;
                              print('This doctor exists in $docID');
                              try{
                                await FirebaseFirestore.instance.collection('Doctors').doc(docID).set({
                                  'No. of doctor users': FieldValue.increment(1)
                                }, SetOptions(merge: true));
                              }catch(e){
                                print(e);
                              }
                              print('the doctor\'d users are incremented');

                            } else {
                              print('this doctor is new');
                              await FirebaseFirestore.instance.collection('Doctors').add(
                                  {
                                    'Name: ': controllerDoctorName.text,
                                    'Speciality: ': controllerDoctorSpecialist.text,
                                    'Address: ': controllerDoctorAddress.text,
                                    'Contacts: ': controllerDoctorContacts.text,
                                    'No. of drug users': 1
                                  }
                              );
                            }
                          }catch(e){
                            print(e);
                          }
                        },
                        child: Text(
                          'save the update',
                          style: TextStyle(color: Colors.brown.shade50),
                        ),
                    )
                  ],
                )
            )
          ],
        ),
      ),
    );
  }
}
