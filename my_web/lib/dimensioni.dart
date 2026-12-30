



import 'package:flutter/material.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'dart:math' as math;


  


class Dimensioni {
   // senza safeArea
//height  696     width 360  alcatel 
//height 751.33      width 360    Alfonsina
//height 870      width 432    motorola
//height 934.46  width 690 tablet piccolo
//height 1208 x   width 800 tablet grande




  static double testoResponsiveDiagonale({
    required double xxs, // Dispositivi ultra piccoli o con display denso (< 700)
    required double xs,  // Telefoni piccoli/stretti (Nuovo Alcatel, Sony)
    required double s,   // Telefoni standard vecchi (Alcatel)
    required double m,   // Telefoni standard moderni (Redmi)
    required double l,   // Padelloni moderni (Motorola)
    required double xl,  // Tablet piccoli
    required double xxl, // Tablet grandi
    required double xxxl,// TV o Desktop
  }) {
    // Usiamo il MediaQuery che è la nostra cornice sicura
    final h = AppTheme.heightDispositivoAll;
    final w = AppTheme.widthDispositivoAll;
    double valueReturn = 0;
    // Calcoliamo la diagonale
    final double diagonale = math.sqrt((w * w) + (h * h));

    // Scaglioni aggiornati basati sulla tua lista reale di dispositivi
    if (diagonale < 700){
      valueReturn = xxs;    // (-XXS telefoni minuscoli)  (-XS cell mamma e Sony) (-S Alcatel) (-M Redmi) (L motorola) (-XL tablet piccolo) (-XXL tablet grande)
    }else 
    if (diagonale < 760){
      valueReturn = xs;   // xs mamma Alcatel (~730) e Sony (~746) alcatel mio
    }else   
    if (diagonale < 800){
      valueReturn = s;   
    }else   
    if (diagonale < 900){
          valueReturn = m;   // Prende Redmi (~833)
    }else    
    if (diagonale < 1050){
         valueReturn = l;   // Prende Motorola (~971)
    }else   
    if (diagonale < 1300){
       valueReturn = xl;  // Prende Tablet Piccolo (~1161)
    }else  
    if (diagonale < 1600){
       valueReturn = xxl;  // Prende Tablet Grande (~1448)
    }else if(diagonale >= 1600){
      valueReturn = xxl;  // Prende dispositivi enormi 
    } 
    
    return valueReturn;     
  }


//************************************ */



  // 1. La funzione base (uguale a prima, magari rendila privata con un _ davanti)
  static double responsiveDiagonale({
    required LarghezzaAltezza tipo,
    required double perTutti,
    double? xxs,  double? xs, double? s, 
     double? m,  double? l,  double? xl, 
     double? xxl,  double? xxxl,
  }) {
      final heightCell = AppTheme.heightDispositivoAll;
    final widthcell = AppTheme.widthDispositivoAll;
    
    final double diagonale = math.sqrt((widthcell * widthcell) + (heightCell * heightCell));
    double valueManuale = 0;

    if (diagonale < 700) {
      valueManuale = (xxs != null) ? xxs : perTutti;
    } else if (diagonale < 760) {
      valueManuale = (xs != null) ? xs : perTutti;   // (cell mamma) (alcatel mio) (cell carmine)
    } else if (diagonale < 800) {
      valueManuale = (s != null) ? s : perTutti;
    } else if (diagonale < 900) {
      valueManuale = (m != null) ? m : perTutti;    // cell Alfonsina
    } else if (diagonale < 1050) {
      valueManuale = (l != null) ? l : perTutti;   // cell Alessandro
    } else if (diagonale < 1300) {
      valueManuale = (xl != null) ? xl : perTutti;   // tablet mamma
    } else if (diagonale < 1600) {
      valueManuale = (xxl != null) ? xxl : perTutti;  // tablet grande
    } else {
      valueManuale = (xxxl != null) ? xxxl : perTutti; // tablet enorme
    }

    // Se l'enum è 'larghezza', calcola % sulla larghezza. Altrimenti sull'altezza.
    return tipo == LarghezzaAltezza.larghezza ? (widthcell * valueManuale) : (heightCell * valueManuale);
  
  }




//*************************************************************************************** */

static TextStyle? themeResponsiveDiagonale({
    required BuildContext context,
    required TextStyle perTutti,
     TextStyle? xxs, 
     TextStyle? xs,  
     TextStyle? s,   
     TextStyle? m,   
     TextStyle? l,   
     TextStyle? xl,  
     TextStyle? xxl, 
     TextStyle? xxxl,// TV o Desktop
  }) {
    // Usiamo il MediaQuery che è la nostra cornice sicura
    final h = AppTheme.heightDispositivoAll;
    final w = AppTheme.widthDispositivoAll;
    TextStyle? valueReturn = Theme.of(context).textTheme.bodyLarge;
    
   
    // Calcoliamo la diagonale
    final double diagonale = math.sqrt((w * w) + (h * h));

    // Scaglioni aggiornati basati sulla tua lista reale di dispositivi
    if (diagonale < 700){
      valueReturn = (xxs != null) ? xxs : perTutti;    // (-XXS telefoni minuscoli)  (-XS cell mamma e Sony) (-S Alcatel) (-M Redmi) (L motorola) (-XL tablet piccolo) (-XXL tablet grande)
    }else 
    if (diagonale < 760){
      valueReturn = (xs != null) ? xs : perTutti;   // xs mamma Alcatel (~730) e Sony (~746) alcatel mio
    }else   
    if (diagonale < 800){
      valueReturn = (s != null) ? s : perTutti;   
    }else   
    if (diagonale < 900){
          valueReturn = (m != null) ? m : perTutti;   // Prende Redmi (~833)
    }else    
    if (diagonale < 1050){
         valueReturn = (l != null) ? l : perTutti;   // Prende Motorola (~971)
    }else   
    if (diagonale < 1300){
       valueReturn = (xl != null) ? xl : perTutti;  // Prende Tablet Piccolo (~1161)
    }else  
    if (diagonale < 1600){
       valueReturn = (xxl != null) ? xxl : perTutti;  // Prende Tablet Grande (~1448)
    }else if(diagonale >= 1600){
      valueReturn = (xxxl != null) ? xxxl : perTutti;   // Prende dispositivi enormi 
    } 
    
    return valueReturn;     
  }

//****************************************************************************** */
  

  static double valoreResponsiveFisso({
    required double xs, // Alcatel / Molto piccolo (< 700)
    required double s,  // Normale (700 - 830)
    required double m,  // Medio-Grande (830 - 940)
    required double l,  // Grande (940 - 1050)
    required double xl, // Tablet Maxi (> 1050)
  }) {
   
    // senza safeArea
//height  696     width 360  alcatel 
//height 751.33      width 360    Alfonsina
//height 870      width 432    motorola
//height 934.46  width 690 tablet piccolo
//height 1208 x   width 800 tablet grande

    final height = AppTheme.heightDispositivoAll;
    
    if (height < 700) return xs;
    if (height >= 700 && height <= 830) return  s;
    if (height > 830 && height <= 940) return  m;
    if (height > 940 && height <= 1050) return l;
    return xl; // > 1050
  }


    }







