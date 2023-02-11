import 'package:flutter/material.dart';
import 'package:my_web_app/responsive.dart';
import 'package:my_web_app/screens/about_us_screen.dart';
import 'package:my_web_app/screens/contact_us_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/log_in_screen.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';
//import 'package:carousel_pro/carousel_pro.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:my_web_app/components_widgets//main_Button.dart';

// class HomePage extends StatefulWidget {
//
//   static String id = 'home_screen';
//
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.lightBlue[50],
//       body:Stack(
//         children: [
//           Column(
//             children: [
//               Text('hi',
//               style: TextStyle(
//                 color: Colors.
//               ),)
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }




class MyItem {
  String itemName;
  String path;

  MyItem({required this.itemName, required this.path});
}



class HomePage extends StatefulWidget {


  static String id = 'home_screen';

  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int activeIndex = 0;

  //var TextList = ['It is your home', 'we are your children and supporters', 'Never feel alone', 'We all here for you', 'we all love you'];

  List<MyItem> items = [
    MyItem(itemName: 'Helping you to take care of your beloved family', path: 'images/home1.png'),
    MyItem(itemName: 'we are your children and supporters', path: 'images/home2.png'),
    MyItem(itemName: 'Never feel alone', path: 'images/home3.png'),
    // MyItem(itemName: 'We all here for you', path: 'images/HM4.jpg'),
    // MyItem(itemName: 'We all love you', path: 'images/HM5.jpg')

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFd9e5ff),
        actions: [
          TextButton.icon(
            icon: Icon(
              FontAwesomeIcons.phone,
              color: Colors.brown,
              size: 20.0,
            ),
            style: ButtonStyle(
              backgroundColor: MaterialStatePropertyAll<Color>(Color(0xFFd9e5ff)),
            ),
            onPressed: () {
              Navigator.pushNamed(context, ContactUsPage.id);
            },
            label: Text(
              'Contact us',
              style: TextStyle(
                color: Colors.brown,
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              child: Column(
                children: [
                  CarouselSlider.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index, realIndex) {
                        final imgList = items[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(child: buildImage(imgList.path, index)),
                            const SizedBox(
                              height: 15,
                            ),
                            buildText(imgList.itemName, index),
                          ],
                        );
                      },
                      options: CarouselOptions(
                        height: MediaQuery.of(context).size.height -150,
                        viewportFraction: 1,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        enlargeStrategy: CenterPageEnlargeStrategy.height,
                        autoPlayInterval: const Duration(seconds: 7),
                        onPageChanged: (index, reason) {
                          setState(() {
                            activeIndex = index;
                          });
                        },
                      ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.0,),
            MainButton(
                text: 'Get Started',
                colors: [
                  Color(0xFF9FA8DA),
                  Color(0xFF607D8B),
                ],
                isOnlight: false,
                onPressed: () {
                  Navigator.pushNamed(context, SignUpPage.id);
                }),
            SizedBox(height: 10.0,),
            // MainButton(
            //     text: 'Log in',
            //     colors: [
            //       Colors.white,
            //       Color(0xFFE1F5FE),
            //     ],
            //     isOnlight: false,
            //     onPressed: () {
            //       Navigator.pushNamed(context, LogInPage.id);
            //     })
          ],
        ),
      ),
    );
  }

  Widget buildImage(String imgList, int index) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 12),
    color: Colors.transparent,
    child: Align(
      alignment: Alignment.center,
      child: Image.asset(
        imgList,
        fit: BoxFit.cover,
      ),
    ),
  );

  buildIndicator() => AnimatedSmoothIndicator(
    activeIndex: activeIndex,
    count: items.length,
    effect: JumpingDotEffect(
        dotColor: Colors.black,
        dotHeight: 15,
        dotWidth: 15,
        activeDotColor: Color(0xFF00E5FF)),
  );

  buildText(String itemName, int index) => Align(
      alignment: FractionalOffset.bottomCenter,
      child: Text(
        itemName,
        style: const TextStyle(
            fontWeight: FontWeight.w700, fontSize: 23, color: Colors.brown),
      ));
}
