import 'package:flutter/material.dart';

class Screenshots extends StatelessWidget {
  const Screenshots({super.key, required this.moviImg});

  //final Movie? movies;
  final String moviImg;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      height: 170,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(16),
        child: Image.network(moviImg, fit: BoxFit.cover),
      ),
    );
  }
}
