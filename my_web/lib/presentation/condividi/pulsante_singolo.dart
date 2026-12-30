

import 'package:flutter/material.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';

class SingoloPulsanteMedio extends StatelessWidget {
     
   
     final Function()? onPressed;
     final Color coloreBordo;
     final Color? sfondoPulsante;
     final double spacing;
     final IconData? icona;
     final Color? coloreIcona;
     final Widget testo;
     final double larghezzaPulsante;
     final double altezzaPulsante;
     final double circularLeft;
     final double circularRight;

   const SingoloPulsanteMedio({super.key,
   
    required this.onPressed,
    this.coloreBordo = Colors.transparent,
    this.sfondoPulsante,
    this.spacing = 0,
    this.icona,
    this.coloreIcona,
    required this.testo,
    required this.larghezzaPulsante,
    required this.altezzaPulsante,
    this.circularLeft = 16,
    this.circularRight = 16 

    });
 

   @override
   Widget build(BuildContext context) {
     
    final theme = Theme.of(context).textTheme;

     return Column(
       children: [
         SizedBox(
                          width: larghezzaPulsante,
                          height: altezzaPulsante,
                           
                          child: OutlinedButton( 
                               style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.only(left: 10),
                                shape:  RoundedRectangleBorder(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(circularLeft), 
                right: Radius.circular(circularRight),
              ),
            ),
                              side: BorderSide(color: coloreBordo, width: 1.2),
                              backgroundColor: sfondoPulsante
                              ),
                            onPressed:  onPressed,
                            child: Row(
                              spacing: spacing,
                              children: [
                                if(icona != null)
                                Icon(icona,  color: coloreIcona, size: 
                                 Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.07, xxl: 0.04, xxxl: 0.04)
                                ),
                                Expanded(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: testo
                                    
                                    ),
                                ),
                              ],
                            ),
                                        ),
                        ),
       ],
     );
   }
 }