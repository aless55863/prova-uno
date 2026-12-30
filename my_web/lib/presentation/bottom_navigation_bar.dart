

import 'package:flutter/material.dart';

class CustomNavButton extends StatelessWidget {
  final Widget iconWidget; // <--- Ora accetta qualsiasi Widget (Icon, Row, ecc.)
  final Widget testo;
  
  final Color indicatorColor;
  final double ombraLarghezza;
  final double ombraAltezza;
  final VoidCallback onTap;

  const CustomNavButton({
    super.key,
    required this.iconWidget,
    required this.testo,
    
    required this.indicatorColor,
    this.ombraLarghezza = 20,
    this.ombraAltezza = 6,
    required this.onTap,
  });

  @override
Widget build(BuildContext context) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: indicatorColor,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              splashColor: Colors.white,
              highlightColor: Colors.white.withValues(alpha: 0.2),
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: ombraLarghezza, vertical: ombraAltezza),
                child: iconWidget,
              ),
            ),
          ),
          const SizedBox(height: 4),
          
            testo,
            
          
        ],
      ),
    ),
  );
}


}