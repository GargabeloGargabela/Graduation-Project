import 'package:flutter/material.dart';
import 'package:my_web_app/components_widgets/main_Button.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';
import 'package:my_web_app/screens/home_screen.dart';
import 'package:my_web_app/screens/contact_us_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:auto_size_text/auto_size_text.dart';
// import 'package:my_web_app/screens/about_description.dart';
class AboutUsPage extends StatefulWidget {

  static String id = 'about_us_screen';

  const AboutUsPage({Key? key}) : super(key: key);

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leadingWidth: 100,
          leading: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Text(
                  'CURA',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              )),
          /*Builder(
          builder: (BuildContext context) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  // width: 40,
                  // height: 40,
                  child: Image.asset('images/logo.png'),
                ),
                Text('CURA'),
              ],
            );
          },
        ),*/
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // SizedBox(
              //   width: 100,
              // ),
              TextButton(
                /*style: TextButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                primary: Colors.black87,
                minimumSize: Size(88, 36),
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              ),*/
                onPressed: () {
                  Navigator.pushNamed(context, HomePage.id);
                },
                child: Text(
                  'Home',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 16,
                    // decoration: TextDecoration.underline,
                    // decorationThickness: 20.0,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'About us',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, ContactUsPage.id);
                },
                child: Text(
                  'Contact Us',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(
                width: 10.0,
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, SignUpPage.id);
                    },
                    child: Text(
                      'SignUP',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 16,
                      ),
                    )),
                Container(width: .05*width,),
              ],
            )
          ],
        ),
        body:CustomPaint(
          painter: BluePainter(),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Container(
                  width: .6 * (width),
                  height: .8 * height,
                  child: Image.asset('images/Dementia-pana.png'),
                ),
                Container(
                  width: .3*(width),
                  height: .8*height,
                  child: Column(
                    children: [
                      SizedBox(height: 100,),
                      Text('About Us',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,color: Colors.grey[600]),),
                      const Divider(
                        height: 40,
                        thickness: 5,
                        indent: 10,
                        endIndent: 0,
                        color: Colors.green,
                      ),
                      Text('Description',style: TextStyle(fontWeight: FontWeight.normal,fontStyle: FontStyle.italic,fontSize: 20,color: Colors.grey[600])),

                    ],
                  ),
                ),
                SizedBox(
                  width: width*.1,
                ),

              ],
            ),
          ),
        )
        /*body: Container(
          width: width,
          height: height,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: 50,),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text('ABOUT US',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50,color: Colors.blueGrey),),
                    ),
                    const Divider(
                      height: 40,
                      thickness: 5,
                      indent: 10,
                      endIndent: 0,
                      color: Colors.green,
                    ),
                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.only(left:15.0),
                      child: AutoSizeText(
                        'we aim to provide the best follow-up for the nursing home guest. Assisting the workers in the nursing home to help the inmate from the personal aspect and the basic methods of living, as well as from the health aspect, by continuously monitoring his vital signs, medications, and his sick history, and communicating with his doctors and relatives to maintain and advance his health condition.',
                        maxLines:10,
                        style: TextStyle(fontSize: 19,color:Colors.blueGrey.shade700),),
                    ),
                    // SizedBox(height:.2*width,),
                    // MainButton(text: 'learn more', colors: [Colors.deepOrange.shade300,Colors.red.shade400], isOnlight: false, onPressed: (){}),
                  ],
                ),
              ),
              Container(child: Image.asset('images/about.png'),width: .62*width,height: height,),
            ],),
        )*/
    );
  }
}


class BluePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size){
    final height = size.height;
    final width = size. width;
    Paint paint = Paint();

    Path mainBackground = Path();
    mainBackground.addRect(Rect.fromLTRB(0, 0, width, height));
    paint.color = Colors.white;
    canvas.drawPath(mainBackground, paint);

    Path ovalPath = Path();
    //start point from 20% height to the left
    ovalPath.moveTo(0, height*.2);
    //paint a curve from current position to middle of the screen
    ovalPath.quadraticBezierTo(width*.05, height*.25, width*.1, height*.6);
    //paint a curve from current position to bottom left of screen at width*.1
    ovalPath.quadraticBezierTo(width*.12, height*.7, width*.05, height);
    //draw remaining line to bottom left side
    ovalPath.lineTo(0, height);
    //close line to reset it back
    ovalPath.close();
    paint.color = Colors.green.shade100;
    canvas.drawPath(ovalPath, paint);

    //start point from 20% width to the left
    ovalPath.moveTo(width*.93, 0);
    //paint a curve from current position to middle of the screen
    ovalPath.quadraticBezierTo(width*.95, height*.1, width, height*.1);
    //draw remaining line to bottom left side
    ovalPath.lineTo(width, 0);
    //close line to reset it back
    ovalPath.close();
    paint.color = Colors.green.shade100;
    canvas.drawPath(ovalPath, paint);

    ovalPath.moveTo(width*.83, height);
    //paint a curve from current position to middle of the screen
    ovalPath.quadraticBezierTo(width*.85, height*.8, width, height*.8);
    //draw remaining line to bottom left side
    ovalPath.lineTo(width, height);
    //close line to reset it back
    ovalPath.close();
    paint.color = Colors.green.shade100;
    canvas.drawPath(ovalPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate){
    return oldDelegate != this;
  }
}