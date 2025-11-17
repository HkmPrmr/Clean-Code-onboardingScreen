import 'package:flutter/material.dart';
import 'package:pageviewoverview/pages/firstpage.dart';
import 'package:pageviewoverview/pages/singlepageview.dart';

class CorePage extends StatelessWidget {
  CorePage({super.key});
  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    
    void onPress() {
      pageController.nextPage(
        duration: Duration(seconds: 2),
        curve: Curves.bounceIn,
      );
      if (pageController.page == 2) {
        // pageController.animateToPage(  //this instraction return to the first page
        //   0,
        //   duration: Duration(seconds: 2),
        //   curve: Curves.bounceIn,
        // );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return FirstPage();
            },
          ),
        );
      }
    }

    return Scaffold(
      body: PageView(
        controller: pageController,
        children: [
          SinglePageView(
            titleImageDirect: 'assets/images/Listenoryx.png',
            pDirect: 'assets/images/Finances.png',
            titleText: 'Sell Houses',
            subTitleText:
                'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
            icon1Direct: 'assets/images/IconsDark.png',
            icon2Direct: 'assets/images/IconsLite.png',
            icon3Direct: 'assets/images/IconsLite.png',
            onPress: onPress,
          ),
          SinglePageView(
            titleImageDirect: 'assets/images/Listenoryx.png',
            pDirect: 'assets/images/Finances (1).png',
            titleText: 'We Warn You',
            subTitleText:
                'We warn you whether to put your money on certain companies or not because we care for you.',
            icon1Direct: 'assets/images/IconsLite.png',
            icon2Direct: 'assets/images/IconsDark.png',
            icon3Direct: 'assets/images/IconsLite.png',
            onPress: onPress,
          ),
          SinglePageView(
            titleImageDirect: 'assets/images/Listenoryx.png',
            pDirect: 'assets/images/Finances (2).png',
            titleText: 'Broker Relationship',
            subTitleText:
                'Our brokers are good, nice and friendly. We bet you, you feel happy after meeting your broker.',
            icon1Direct: 'assets/images/IconsLite.png',
            icon2Direct: 'assets/images/IconsLite.png',
            icon3Direct: 'assets/images/IconsDark.png',
            onPress: onPress,
          ),
        ],
      ),
    );
  }
}
