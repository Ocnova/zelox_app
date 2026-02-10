import 'package:zelox_app/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTrendContainer extends StatelessWidget {
  final String text;
  final Color color;
  final String icon;
  const CustomTrendContainer({
    super.key,
    required this.text,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 169,
      width: 169,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color
      ),
      child: Stack(
        children: [
          Positioned(
            top: 30.91,
            left: 23.7,
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14.43,
                color: AppColors.oq,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          Positioned(
            top: 60.75,
            left: 23.7,
            child: Image.asset(
              "assets/images/zeloxlogo.png",
              height: 72,
              width: 185,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 130,
            left: 97.9,
            child: Image.asset(
              icon,
              height: 27.82,
              width: 42.25,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
