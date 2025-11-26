import 'package:flutter/material.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  PageController controller = PageController();
  int currentpageindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.6,
            child: PageView(
              controller: controller,
              onPageChanged: (value) {
                currentpageindex = value;
                setState(() {});
              },
              scrollDirection: Axis.horizontal,
              children: [
                Image.asset('assets/images/1.png', fit: BoxFit.fill),
                Image.asset('assets/images/2.png', fit: BoxFit.fill),

                Image.asset('assets/images/3.png', fit: BoxFit.fill),
              ],
            ),
          ),

          SizedBox(height: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    'Lorem Ipsum is simply dummy',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 12),

                  Text(
                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry',
                    style: TextStyle(
                      fontFamily: 'Poppins',

                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff4E4B66),
                    ),
                  ),
                  Expanded(child: SizedBox()),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Container(
                          height: 14,
                          width: 14,

                          decoration: BoxDecoration(
                            color: currentpageindex == 0
                                ? Color(0xff1b77f2)
                                : Color(0xffa0a3bd),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Container(
                          height: 14,
                          width: 14,

                          decoration: BoxDecoration(
                            color: currentpageindex == 1
                                ? Color(0xff1b77f2)
                                : Color(0xffa0a3bd),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Container(
                          height: 14,
                          width: 14,

                          decoration: BoxDecoration(
                            color: currentpageindex == 2
                                ? Color(0xff1b77f2)
                                : Color(0xffa0a3bd),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      Spacer(),
                      SizedBox(
                        height: 38,       width: 120,
                        child: TextButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(6),
                            ),
                            backgroundColor: Colors.white,
                          ),
                          onPressed: () {
                            controller.previousPage(
                              duration: Duration(milliseconds: 20),
                              curve: Curves.bounceIn,
                            );
                          },
                          child: Text(
                            'Back',
                            style: TextStyle(color: Color(0xffb0b3bb)),
                          ),
                        ),
                      ),

                      SizedBox(
                                           height: 38,       width: 120,

                        child: TextButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(6),
                            ),
                            backgroundColor: Color(0xff1b77f2),
                          ),
                          onPressed: () {
                            controller.nextPage(
                              duration: Duration(milliseconds: 20),
                              curve: Curves.bounceIn,
                            );
                          },
                          child: Text(
                            'next',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
//