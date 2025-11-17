import 'package:flutter/material.dart';

class SinglePageView extends StatelessWidget {
  const SinglePageView({
    super.key,
    required this.titleImageDirect,
    required this.pDirect,
    required this.titleText,
    required this.subTitleText,
    required this.icon1Direct,
    required this.icon2Direct,
    required this.icon3Direct,
    required this.onPress,
  });
  final String titleImageDirect;
  final String pDirect;
  final String titleText;
  final String subTitleText;
  final String icon1Direct;
  final String icon2Direct;
  final String icon3Direct;
  final VoidCallback onPress;


  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: MediaQuery.sizeOf(context).height,
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        children: [
          SizedBox(
            height: 76,
          ),
          Center(
            child: SizedBox(
              height: 26.83,
              width: 144.68,
              child: Image(
                image: AssetImage(titleImageDirect),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: SizedBox(
              height: 350,
              width: 350,
              child: Image(
                image: AssetImage(pDirect),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Center(
            child: Text(
              titleText,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  letterSpacing: -1,
                  wordSpacing: -1,
                  color: Color.fromRGBO(38, 38, 38, 1)),
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 47, right: 48),
            child: Text(
              subTitleText,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 17,
                letterSpacing: 0,
                color: Color.fromRGBO(166, 166, 166, 1),
              ),
            ),
          ),
          SizedBox(
            height: 24,
          ),
          Center(
            child: SizedBox(
              width: 56,
              height: 16,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: SizedBox(
                      height: 16,
                      width: 16,
                      child: Image(
                        image: AssetImage(icon1Direct),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16,
                    width: 16,
                    child: Image(
                      image: AssetImage(icon2Direct),
                      fit: BoxFit.contain,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: SizedBox(
                      height: 16,
                      width: 16,
                      child: Image(
                        image: AssetImage(icon3Direct),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 64,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 72),
            child: ElevatedButton(
              onPressed: onPress,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromRGBO(135, 184, 181, 1),
                fixedSize: Size(208, 58),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(12),
                  ),
                ),
              ),
              child: Text(
                'Get Started',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w700,
                  fontSize: 21,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
