//import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_web_app/components_widgets/sign_in_with_google.dart';
import 'package:my_web_app/constants/constants.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker_web/image_picker_web.dart';
import 'dart:html';
import 'package:path/path.dart' as Path;
import 'package:mime_type/mime_type.dart';
import 'package:my_web_app/components_widgets/guestImage.dart';


late User loggedInUser;


class AddGuest extends StatefulWidget {

  static String id = 'add_guest';

  const AddGuest({Key? key}) : super(key: key);

  @override
  State<AddGuest> createState() => _AddGuestState();
}
final controllerName = TextEditingController();
final controllerAge = TextEditingController();
final controllerDate = TextEditingController();
final controllerRoomNumber = TextEditingController();
final controllerDrugName = TextEditingController();
final controllerDrugSerialNumber = TextEditingController();
final controllerDrugDose = TextEditingController();
final controllerDrugImage = TextEditingController();
final controllerRelativeName = TextEditingController();
final controllerRelativeRelationship = TextEditingController();
final controllerRelativeContacts = TextEditingController();
final controllerDoctorName = TextEditingController();
final controllerDoctorSpecialist = TextEditingController();
final controllerDoctorAddress = TextEditingController();
final controllerDoctorContacts = TextEditingController();
//final controllerDrugDose = TextEditingController();

class _AddGuestState extends State<AddGuest> {


  late String name;
  late String guestImage;
  late String id;
  late String gender;
  late String age;
  late String roomNumber;

  late String drugName;
  late String drugSerialNumber;
  late String drugImage;
  late String drugDose;

  final _fireStore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  final textFieldControl = TextEditingController();

  String message = 'no one added';
  String imageMessage = 'Please upload the drug image';
  String initialImage = ('https://www.google.com/url?sa=i&url=https%3A%2F%2Fthenounproject.com%2Ficon%2Fadd-image-3322766%2F&psig=AOvVaw01Lc3zp6DL7GBuuLeg-4cz&ust=1672233506557000&source=images&cd=vfe&ved=0CBAQjRxqFwoTCKCqprPxmfwCFQAAAAAdAAAAABAE').toString();
  String imageUrl = '';
  List drugNameList = [];
  List drugSerialNumberList = [];
  List drugImageList = [];
  List drugDoseList = [];
  List relativeNameList = [];
  List relativeRelationList = [];
  List relativeContacts = [];
  List doctorNameList = [];
  List doctorAddressList = [];
  List doctorSpecialistList = [];
  List doctorContactList = [];
  int _value = 1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //GuestImage(imageLink: initialImage,);
  }

  void getTheUser () async {
    try {
      final user = await _auth.currentUser;
      if (user != null) {
        loggedInUser = user;
      }
    }catch(e){
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            Navigator.pushNamed(context, ShowGuests.id);
          },
          icon: Icon(
            Icons.arrow_back
          ),
        ),
        title: Text('Add new guest'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children:  [
          Container(
            padding: EdgeInsets.all(10),
            child: InputDecorator(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Guest Info',
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controllerName,
                          onChanged: (value) {
                            name = value;
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Enter The Guest Name',
                          ),
                        ),
                      ),
                      // SizedBox(width: 10,),
                      // GuestImage(imageLink: initialImage),
                      SizedBox(width: 10,),
                      TextButton.icon(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                          ),
                          onPressed: () async {
                            final picker = ImagePicker();
                            final PickedFile? image = await picker.getImage(source: ImageSource.gallery);
                            String name = 'Image-${DateTime.now()}';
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
                            //drugImageList.add(url);
                            setState(() {
                              initialImage = url;
                            });
                          },
                          icon: Icon(Icons.upload),
                          label: Text('upload image',
                          style: TextStyle(
                            color: Colors.white,
                          ),)
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      SizedBox(
                        width: 300,
                        child: TextField(
                          controller: controllerAge,
                          //editing controller of this TextField
                          decoration: InputDecoration(
                              icon: Icon(Icons.calendar_today), //icon of text field
                              labelText: "Enter Date" //label text of field
                          ),
                          readOnly: true,
                          //set it true, so that user will not able to edit text
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1920),
                                //DateTime.now() - not to allow to choose before today.
                                lastDate: DateTime(2025));

                            if (pickedDate != null) {
                              print(
                                  pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                              String formattedDate =
                              DateFormat('yyyy-MM-dd').format(pickedDate);
                              print(
                                  formattedDate); //formatted date output using intl package =>  2021-03-16
                              setState(() {
                                controllerAge.text =
                                    formattedDate; //set output date to TextField value.
                              });
                            } else {}
                          },
                        ),
                      ),
                      SizedBox(width: 50,),
                      Row(
                        children: [
                          Text('Gender: ',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 20.0,
                          ),),
                          SizedBox(width: 5.0,),
                          Radio(
                              value: 1,
                              groupValue: _value,
                              onChanged: (value){
                                setState(() {
                                  _value = value!;
                                  gender = 'Male';
                                });
                              },
                          ),
                          SizedBox(width: 10,),
                          Text('Male',
                          style: TextStyle(
                            fontSize: 15.0,
                          ),),
                          SizedBox(width: 15,),
                          Radio(
                            value: 2,
                            groupValue: _value,
                            onChanged: (value){
                              setState(() {
                                _value = value!;
                                gender = 'Female';
                              });
                            },
                          ),
                          SizedBox(width: 10.0,),
                          Text('Female',
                            style: TextStyle(
                              fontSize: 15.0,
                            ),),
                          SizedBox(width: 30,),
                          SizedBox(
                            width: 200,
                            child: TextField(
                              controller: controllerRoomNumber,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Room number ',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(10),
            child: InputDecorator(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Relatives Info',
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
                          controller: controllerRelativeName,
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
                          controller: controllerRelativeRelationship,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'The Relationship ',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 350,
                        height: 50,
                        child: TextField(
                          controller: controllerRelativeContacts,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'The contacts (Separate them by (as 01.. - 01..) ) ',
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      ElevatedButton(
                        onPressed: (){
                          relativeNameList.add(controllerRelativeName.text);
                          relativeRelationList.add(controllerRelativeRelationship.text);
                          relativeContacts.add(controllerRelativeContacts.text);

                          controllerRelativeName.clear();
                          controllerRelativeRelationship.clear();
                          controllerRelativeContacts.clear();
                        },
                        child: Text(
                          'add',
                        ),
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
                labelText: 'Drugs Info',
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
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
                            hintText: 'Drug Dose',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 24,),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            final picker = ImagePicker();
                            final PickedFile? image = await picker.getImage(source: ImageSource.gallery);
                            String name = Uuid().v1();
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
                            drugImageList.add(url);
                            setState(() {
                              imageMessage = '${name}.png is uploaded';
                            });
                          },
                          icon: Icon(Icons.cloud_upload_rounded),
                          label: Text(
                            'Upload Image',
                          ),
                        ),
                        Container(
                          width: 200,
                          height: 100,
                          child: Text(imageMessage),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          onPressed: (){
                            drugNameList.add(controllerDrugName.text);
                            drugSerialNumberList.add(controllerDrugSerialNumber.text);
                            drugDoseList.add(controllerDrugDose.text);

                            controllerDrugName.clear();
                            controllerDrugSerialNumber.clear();
                            controllerDrugDose.clear();
                            print('$drugName is saved');

                            setState(() {
                              imageMessage = 'upload another Image';
                            });
                          },
                          child: Text(
                            'add',
                          ),
                        ),
                      ],
                    ),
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
                labelText: 'Doctors Info'
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 300,
                        height: 50,
                        child: TextField(
                          controller: controllerDoctorName,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Doctor Name ',
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      SizedBox(
                        width: 300,
                        height: 50,
                        child: TextField(
                          controller: controllerDoctorSpecialist,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'The Speciality ',
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      SizedBox(
                        width: 300,
                        height: 50,
                        child: TextField(
                          controller: controllerDoctorAddress,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'The Address ',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 400,
                        height: 50,
                        child: TextField(
                          controller: controllerDoctorContacts,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'The contacts (Separate them by (as add1.. - add1..) ) ',
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      ElevatedButton(
                        onPressed: (){
                          doctorNameList.add(controllerDoctorName.text);
                          doctorSpecialistList.add(controllerDoctorSpecialist.text);
                          doctorAddressList.add(controllerDoctorAddress.text);
                          doctorContactList.add(controllerDoctorContacts.text);

                          controllerDoctorName.clear();
                          controllerDoctorSpecialist.clear();
                          controllerDoctorAddress.clear();
                          controllerDoctorContacts.clear();
                        },
                        child: Text(
                          'add',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () async{
                int drugNumber = drugNameList.length;
                int relativesNumber = relativeNameList.length;
                int doctorsNumber = doctorNameList.length;
                await _fireStore.collection('Guests').add({
                    'Name' :controllerName.text,
                    'Age' : controllerAge.text,
                    'Gender' : gender,
                    'Room number' : controllerRoomNumber.text,
                    'Image' : initialImage,

                    //'Room Number' : roomNumber,
                  },).then((value) async {
                    var id = value.id;
                    print(value.id);
                    for(var no = 0; no < relativesNumber; no ++){
                      await _fireStore.collection('Guests').doc(value.id).collection('Relatives').add(
                        {
                          'Name: ' : relativeNameList[no],
                          'Relation: ' : relativeRelationList[no],
                          'Contacts: ' : relativeContacts[no],
                        }
                      );
                    }
                    for(var no = 0; no < doctorsNumber; no ++){
                      await _fireStore.collection('Guests').doc(value.id).collection('Doctors').add(
                        {
                          'Name: ': doctorNameList[no],
                          'Speciality: ': doctorSpecialistList[no],
                          'Address: ': doctorAddressList[no],
                          'Contacts: ': doctorContactList[no],
                        }
                      );
                      await _fireStore.collection('Doctors').add(
                        {
                          'Name: ': doctorNameList[no],
                          'Speciality: ': doctorSpecialistList[no],
                          'Address: ': doctorAddressList[no],
                          'Contacts: ': doctorContactList[no],
                        }
                      );
                    }
                    for(var no = 0; no < drugNumber; no ++){
                      await _fireStore.collection('Guests').doc(value.id).collection('Drugs').add(
                        {
                          'Drug Name': drugNameList[no],
                          'Drug Serial Number': drugSerialNumberList[no],
                          'DrugImage': drugImageList[no],
                          'Drug Dose': drugDoseList[no],
                        }
                      );
                      
                      await _fireStore.collection('Drugs').add(
                          {
                            'Drug Name': drugNameList[no],
                            'Drug Serial Number': drugSerialNumberList[no],
                            'DrugImage': drugImageList[no],
                          }
                      );
                    }
                  });


                setState(() {
                  message = '$name is saved';
                  drugNameList = [];
                  drugSerialNumberList = [];
                  drugDoseList = [];
                  relativeNameList = [];
                  relativeContacts = [];
                  relativeRelationList = [];
                  doctorContactList = [];
                  doctorAddressList = [];
                  doctorSpecialistList = [];
                  doctorNameList = [];
                });

                controllerName.clear();
                controllerDate.clear();
                controllerAge.clear();
                controllerRoomNumber.clear();
              },
              // final Guest_data = guest(
              //   name: controllerName.text,
              //   age: int.parse(controllerAge.text),
              //   birthday: controllerDate.text,
              // );
              // create_guest(Guest_data);
              //
              // Navigator.pop(context)  ;},
              child: const Text('Create'),
            ),
          ),
          Text(
            message,
          ),
        ],

      ),// body: Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   crossAxisAlignment: CrossAxisAlignment.stretch,
      //   children: [
      //     ListView(
      //       padding: EdgeInsets.all(16),
      //       children: [
      //         Text(
      //           'Name:'
      //         ),
      //         SizedBox(width: 10.0,),
      //         TextField(
      //           decoration: InputDecoration(
      //           border: OutlineInputBorder(),
      //           hintText: 'babaaa'),
      //           controller: textFieldControl,
      //           onChanged: (value) {
      //             name = value;
      //           },
      //           //decoration: kTextDecorationStyle,
      //         ),
      //       ],
      //     ),
      //     SizedBox(height: 20.0,),
      //     ListView(
      //       padding: EdgeInsets.all(16),
      //       children: [
      //         // Text(
      //         //     'Age:'
      //         // ),
      //         SizedBox(width: 10.0,),
      //         TextField(
      //           decoration: InputDecoration(
      //             border: OutlineInputBorder(),
      //             hintText: 'babaaa'
      //           ),
      //           controller: textFieldControl,
      //           onChanged: (value) {
      //             age = value;
      //           },
      //           //decoration: kTextDecorationStyle,
      //         ),
      //       ],
      //     ),
      //     SizedBox(height: 20.0,),
      //     Row(
      //       children: [
      //         Text(
      //             'Gender:'
      //         ),
      //         SizedBox(width: 10.0,),
      //         TextField(
      //           controller: textFieldControl,
      //           onChanged: (value) {
      //             gender = value;
      //           },
      //           //decoration: kTextDecorationStyle,
      //         ),
      //       ],
      //     ),
      //     SizedBox(height: 20.0,),
      //     Row(
      //       children: [
      //         Text(
      //             'Room number:'
      //         ),
      //         SizedBox(width: 10.0,),
      //         TextField(
      //           controller: textFieldControl,
      //           onChanged: (value) {
      //             roomNumber = value;
      //           },
      //           //decoration: kTextDecorationStyle,
      //         ),
      //       ],
      //     ),
      //     TextButton(
      //         onPressed: () {
      //           textFieldControl.clear();
      //           _fireStore.collection('Guests').add ({
      //             'Name' :name,
      //             'Age' : age,
      //             'Gender' : gender,
      //             'Room Number' : roomNumber,
      //           });
      //         },
      //         child: Text(
      //           'Save',
      //           style: kSaveButtonTextStyle,
      //         ),
      //     ),
      //   ],
      // ),
    );
  }
}


// void _openPicker() async {
//   ImagePicker imagePicker = ImagePicker();
//   XFile? file = await imagePicker.pickImage(source: ImageSource.gallery);
//   print('${file?.path}');
//
//   if(file == null) return;
//   //Even before uploading a file we have to create the reference of the file to be uploaded
//   //1- create the reference & 2- upload the file to that reference
//   Reference referenceRoot = FirebaseStorage.instance.ref();
//   Reference referenceDirImages = referenceRoot.child('images');
//
//   //create a reference for the image to be stored
//   Reference referenceImageToBeUploaded = referenceDirImages.child(Uuid().v1());
//
//   try{
//     //Store the file
//     await referenceImageToBeUploaded.putFile(File(file!.path));
//     //sucess: get the download url
//     imageUrl = await referenceImageToBeUploaded.getDownloadURL();
//     print(imageUrl);
//   }catch(e){
//     print(e);
//   }
//
//
//
//   // FilePickerResult? result;
//   // result = await FilePicker.platform.pickFiles(
//   //   type: FileType.custom,
//   //   allowedExtensions: ['jpg', 'png', 'jpeg']
//   // );
//   //
//   // if(result != null) {
//   //   Uint8List? uploadFile = result.files.single.bytes;
//   //
//   //   Reference reference = FirebaseStorage.instance.ref().child(Uuid().v1());
//   //
//   //   final UploadTask uploadTask = reference.putData(uploadFile!);
//   //
//   //   uploadTask.whenComplete(() async {
//   //     String image = await uploadTask.snapshot.ref.getDownloadURL();
//   //     print(image);
//   //     return image;
//   //   });
//   // }
// }

// void uploadImage() {
//   imagePicker() {
//     return ImagePickerWeb.getImageInfo.then((MediaInfo mediaInfo) {
//       uploadFile(mediaInfo, 'images', mediaInfo.fileName);
//     });
//   }
// }

void uploadToStorage(User user){
  final dateTime = DateTime.now();
  final userId = user.uid;
  final path = '$userId/$dateTime';

  Reference reference = FirebaseStorage.instance.ref().child(Uuid().v1());

}


class guest {
  String id;
  final String name;
  final int age ;
  final String birthday;
  guest({
    this.id ='',
    required this.name,
    required this.age,
    required this.birthday,
  });
  Map<String,dynamic> toJson()=>{
    'id':id,
    'name':name,
    'age':age,
    'birthday':birthday,
  };
}
