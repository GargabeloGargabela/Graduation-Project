import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

class EditThisDrug extends StatefulWidget {

  static String id = 'edit_this_drug';

  const EditThisDrug({Key? key, required this.thisDrug, required this.DocItem, this.ItemId}) : super(key: key);

  final Map<String, dynamic> thisDrug;
  final String DocItem;
  final String? ItemId;

  @override
  State<EditThisDrug> createState() => _EditThisDrugState();
}

late var controllerDrugName = TextEditingController();
late var controllerDrugSerialNumber = TextEditingController();
late var controllerDrugDose = TextEditingController();
late var controllerDrugImage = TextEditingController();

class _EditThisDrugState extends State<EditThisDrug> {

  late String drugName;
  late String drugSerialNumber;
  late String drugImage;
  late String drugDose;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controllerDrugName = TextEditingController(text: widget.thisDrug['Drug Name']);
    controllerDrugSerialNumber = TextEditingController(text: widget.thisDrug['Drug Serial Number']);
    controllerDrugDose = TextEditingController(text: widget.thisDrug['Drug Dose']);
    controllerDrugImage = TextEditingController(text: widget.thisDrug['DrugImage']);
    drugImage = widget.thisDrug['DrugImage'];
  }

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
            'edit ${widget.thisDrug['Drug Name']}\'s Information'
        ),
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
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Container(
                    width: 200,
                    child: Container(
                      width: width * .3,
                      height: height * .35,
                      child: Image.network(drugImage),
                    ),
                  ),
                  SizedBox(height: 10,),
                  ElevatedButton.icon(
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
                        setState(() {
                          drugImage = widget.thisDrug['DrugImage'];
                        });
                      }
                    },
                    icon: Icon(Icons.cloud_upload_rounded),
                    label: Text(
                      'Upload Image',
                      style: TextStyle(color: Colors.brown.shade50),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      primary: Colors.cyan[900],
                      onPrimary: Colors.white,
                      onSurface: Colors.blueGrey,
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
                      controller: controllerDrugName,
                      onChanged: (value){
                        drugName = value;
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Name',
                      ),
                      style: TextStyle(color: Colors.brown.shade900),
                    ),
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    width: 400,
                    height: 50,
                    child: TextField(
                      onChanged: (value) {
                        drugSerialNumber = value;
                      },
                      controller: controllerDrugSerialNumber,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Serial Number',
                      ),
                      style: TextStyle(color: Colors.brown.shade900),
                    ),
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    width: 400,
                    height: 50,
                    child: TextField(
                      onChanged: (value) {
                        drugDose = value;
                      },
                      controller: controllerDrugDose,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Drug Dose (Write no dose if you update the main drug)',
                      ),
                      style: TextStyle(color: Colors.brown.shade900),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 24,),
              // Expanded(
              //   child: Column(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     crossAxisAlignment: CrossAxisAlignment.end,
              //     children: [
              //       ElevatedButton.icon(
              //         onPressed: () async {
              //           final picker = ImagePicker();
              //           final PickedFile? image = await picker.getImage(source: ImageSource.gallery);
              //           String name = 'Drug -${DateTime.now()}';
              //           Uint8List? bytes = await image?.readAsBytes();
              //           Reference ref = FirebaseStorage.instance.ref().child('${name}.png');
              //           UploadTask uploadTask = ref.putData(bytes!, SettableMetadata(contentType: 'image/png'));
              //
              //           TaskSnapshot taskSnapshot = await uploadTask
              //               .whenComplete(() {
              //             print('done');
              //           })
              //               .catchError((error) => print('something went wrong'));
              //           String url = await taskSnapshot.ref.getDownloadURL();
              //           if(url.isEmpty){
              //             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Please upload an image')));
              //           }
              //           if(url!=null){
              //             setState(() {
              //               drugImage = url;
              //             });
              //           }else{
              //             setState(() {
              //               drugImage = widget.thisDrug['DrugImage'];
              //             });
              //           }
              //         },
              //         icon: Icon(Icons.cloud_upload_rounded),
              //         label: Text(
              //           'Upload Image',
              //           style: TextStyle(color: Colors.brown.shade50),
              //         ),
              //         style: ElevatedButton.styleFrom(
              //           shape: StadiumBorder(),
              //           primary: Colors.cyan[900],
              //           onPrimary: Colors.white,
              //           onSurface: Colors.blueGrey,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        if(widget.ItemId != null){
                          try{
                            await FirebaseFirestore.instance.collection('Guests')
                                .doc(widget.ItemId).collection('Drugs').doc(widget.DocItem).update(
                                {
                                  'Drug Name': controllerDrugName.text,
                                  'Drug Serial Number': controllerDrugSerialNumber.text,
                                  'DrugImage' : drugImage,
                                  'Drug Dose' : controllerDrugDose.text,
                                }
                            );
                            print('Done');
                            Navigator.pop(context);
                          }catch(e){
                            print(e);
                          }
                        } else {
                          try{
                            await FirebaseFirestore.instance.collection('Drugs').doc(widget.DocItem).update({
                              'Drug Name': controllerDrugName.text,
                              'Drug Serial Number': controllerDrugSerialNumber.text,
                              'DrugImage': drugImage
                            });
                            print('Done');
                            Navigator.pop(context);
                          } catch (e) {
                            print(e);
                          }
                        }
                      },
                      child: Text(
                        'save the update',
                        style: TextStyle(color: Colors.brown.shade50),
                      ),
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.cyan[900],
                        onPrimary: Colors.white,
                        onSurface: Colors.blueGrey,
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
