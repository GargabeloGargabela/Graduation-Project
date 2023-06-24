import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class NewDrug extends StatefulWidget {

  static String id = 'new_Drug';

  const NewDrug({Key? key, required this.ItemId}) : super(key: key);

  final String ItemId;

  @override
  State<NewDrug> createState() => _NewDrugState();
}

late var controllerDrugName = TextEditingController();
late var controllerDrugSerialNumber = TextEditingController();
late var controllerDrugDose = TextEditingController();
late var controllerDrugImage = TextEditingController();

class _NewDrugState extends State<NewDrug> {

  late String drugName;
  late String drugSerialNumber;
  late String drugImage = ('https://www.google.com/url?sa=i&url=https%3A%2F%2Fthenounproject.com%2Ficon%2Fadd-image-3322766%2F&psig=AOvVaw01Lc3zp6DL7GBuuLeg-4cz&ust=1672233506557000&source=images&cd=vfe&ved=0CBAQjRxqFwoTCKCqprPxmfwCFQAAAAAdAAAAABAE').toString();
  late String drugDose;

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
        title: Text('Add new drug'),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: InputDecorator(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Drugs Info',
            floatingLabelStyle:
            MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
              final Color color = states.contains(MaterialState.error)
                  ? Theme.of(context).colorScheme.error
                  : Colors.brown.shade900;
              return TextStyle(color: color, letterSpacing: 1.3);}),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Container(
                    width: 200,
                    child: Container(
                      width: width * .3 * .3,
                      height: height * .35,
                      child: CircleAvatar(
                        // backgroundImage: AssetImage('images/p1.jpg'),
                        backgroundImage: NetworkImage(drugImage),
                        minRadius: 25,
                        maxRadius: 57,),
                    ),
                  ),
                  SizedBox(height: 10,),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      primary: Colors.cyan[900],
                      onPrimary: Colors.white,
                      onSurface: Colors.blueGrey,
                    ),
                    onPressed: () async {
                      final picker = ImagePicker();
                      final PickedFile? image = await picker.getImage(source: ImageSource.gallery);
                      String name = 'Drug -${DateTime.now()}';
                      Uint8List? bytes = await image?.readAsBytes();
                      Reference ref = FirebaseStorage.instance.ref().child('${name}.png');
                      UploadTask uploadTask = ref.putData(bytes!, SettableMetadata(contentType: 'image/png'));

                      TaskSnapshot taskSnapshot = await uploadTask
                          .whenComplete(() {
                        print('done');
                      })
                          .catchError((error) => print('something went wrong'));
                      String url = await taskSnapshot.ref.getDownloadURL();
                      if(url.isEmpty){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Please upload an image')));
                      }
                      if(url!=null){
                        setState(() {
                          drugImage = url;
                        });
                      }else{
                      }
                    },
                    icon: Icon(Icons.cloud_upload_rounded),
                    label: Text(
                      'Upload Image',
                    ),
                  ),
                ],
              ),
              SizedBox(width: 10,),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 400,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerDrugName,
                      onChanged: (value){
                        drugName = value;
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Name',
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    width: 400,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      onChanged: (value) {
                        drugSerialNumber = value;
                      },
                      controller: controllerDrugSerialNumber,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Serial Number',
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    width: 400,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      onChanged: (value) {
                        drugDose = value;
                      },
                      controller: controllerDrugDose,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Dose',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 24,),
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
                              .doc(widget.ItemId).collection('Drugs').add(
                              {
                                'Drug Name': controllerDrugName.text,
                                'Drug Serial Number': controllerDrugSerialNumber.text,
                                'DrugImage' : drugImage,
                                'Drug Dose' : controllerDrugDose.text,
                              }
                          );
                          /////startEdit/////
                          final elementExist =  await FirebaseFirestore.instance.collection('Drugs')
                              .where('Drug Name', isEqualTo: controllerDrugName.text).get();
                          if(elementExist.docs.isNotEmpty){
                            final docID = elementExist.docs.first.id;
                            print('This drugs exists in $docID');
                            try{
                              await FirebaseFirestore.instance.collection('Drugs').doc(docID).set({
                                'No. of drug users': FieldValue.increment(1)
                              }, SetOptions(merge: true));
                            }catch(e){
                              print(e);
                            }
                            print('the drugs users are incremented');

                          } else {
                            print('this drug is new');
                            await FirebaseFirestore.instance.collection('Drugs').add(
                                {
                                  'Drug Name': controllerDrugName.text,
                                  'Drug Serial Number': controllerDrugSerialNumber.text,
                                  'DrugImage': drugImage,
                                  'No. of drug users': 1
                                }
                            );
                          }
                          /////endEdit/////

                          print('Done');
                          Navigator.pop(context);
                        }catch(e){
                          print(e);
                        }
                      },
                      child: Text(
                        'save the update',
                        style: TextStyle(color: Colors.brown.shade50),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
