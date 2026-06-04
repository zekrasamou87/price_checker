import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../data/datasource/static/static.dart';

class AboutUsListAr extends StatelessWidget {
  const AboutUsListAr({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            // color: Colors.red,
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  "assets/images/aboutus_one.png",
                )),
          ),
        ),
        Text(
          textAlign: TextAlign.justify,
          aboutUsAr[0],
          style: const TextStyle(
              // color: Colors.black,
              // fontSize: 18,
              ),
        ),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            // color: Colors.red,
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  "assets/images/aboutus_two.png",
                )),
          ),
        ),
        Text(
          textAlign: TextAlign.justify,
          aboutUsAr[1],
          style: const TextStyle(
              // color: Colors.black,
              // fontSize: 18,
              ),
        ),
      ],
    );
  }
}
