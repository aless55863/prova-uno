

import 'package:flutter/material.dart';

import 'package:reserve_bot_web/color_extensions.dart';
import 'package:reserve_bot_web/dimensioni.dart';

class AppTheme {
 
  static const Color colorNeroInteztazione = Color(0xFF202124); 
  static const Color colorNeroCorpo = Color(0xFF3C4043);  
  static const Color colorNeroChiaro = Color(0xFF5F6368);

  static double floatingActionButtonHeight = 0;
  static double widthDispositivoAll = 0; 
  static double heightDispositivoAll = 0;
  static double pulsanteHeightUno = 0;
  static ColorScheme themes = ColorScheme.dark();
  static double grandezzaTesto = 0;
  static double tastieraAltezza = 0;
  static double altezzaAppBar = 0;

  ThemeData theme({
  required BuildContext context,
  required final double widthDispositivo,
  required final double heightDispositivo,
  required bool isDark,
  required double mySafeArea
  }) {
   
   final theme = Theme.of(context).colorScheme;
   
    themes = theme;


 
      widthDispositivoAll = widthDispositivo;
      heightDispositivoAll = heightDispositivo - mySafeArea ;
  //  final aaa = heightDispositivoAll ;

      altezzaAppBar = heightDispositivo * 0.10;
        
      altezzaAppBar =   Dimensioni.testoResponsiveDiagonale(xxs: 35,  xs: 39, s: 45, m: 50, l: 55, xl:75, xxl: 80, xxxl: 85);


       // if (altezzaAppBar > 100.0) altezzaAppBar = 70.0;

 // if (altezzaAppBar < 70.0) altezzaAppBar = 39;  

      

      tastieraAltezza = heightDispositivoAll * 0.25;

       if(heightDispositivo < 700) tastieraAltezza = heightDispositivo * 0.25;
       if(heightDispositivo > 900) tastieraAltezza = heightDispositivo * 0.26;


// 696 X 360  alcatel 
// 751.33  X 360    Alfonsina
// 870 x  432    motorola
// 934.46   x 690 tablet piccolo
// 1208 x 800 tablet grande


  //  double diagonale = sqrt((widthDispositivo * widthDispositivo) + (heightDispositivo * heightDispositivo));
      //diagonale / 52.0;
/*
    double newFontSize = (widthDispositivo / 100) * 4.5;
   
    grandezzaTesto = newFontSize;
    if (newFontSize > 35.0) newFontSize = 35.0;
    if (newFontSize < 17.0) newFontSize = 20.0;
*/
 



//h  672      X 360  alcatel 
//h 788       X 360    Alfonsina
//h 912 x    432    motorola
// 958.50  x 690    tablet piccolo  
//h 1232 x    800 tablet grande


double newFontSize = 24;


 // newFontSize = ((widthDispositivo / 100)).clamp(18.0, 18.0);




//*************************    BUUTTON       ****************************** */

   double buttonHeight = heightDispositivo / 20;

  if (buttonHeight > 60.0) buttonHeight = 60.0;

  if (buttonHeight < 38.0) buttonHeight = 39;  

        pulsanteHeightUno = buttonHeight;
   

//**************************************************************** */

/*
double buttonHeightSmall = heightDispositivo / 20;

if (buttonHeightSmall > 60.0) buttonHeightSmall = 60.0;  
 */
//*************************************************************** */
//******************     button width  *****************************/
      

      //************************************** */
      
        double buttonWidthSmall = widthDispositivo * 0.4;
        double buttonWidthLarge = widthDispositivo * 0.85;


        if (buttonWidthSmall > 250.0) buttonWidthSmall = 250.0;
      
//******************************************************* */
  
       
 //************************************************************** */  





   floatingActionButtonHeight = widthDispositivo / 9;

  if (floatingActionButtonHeight > 60.0) floatingActionButtonHeight = 60.0;
       
//**************************************************************** */

    // Definiamo il colore base del testo: Nero se chiaro, Bianco se scuro
    Color dynamicTextColor =  Colors.blueGrey.shade900;

    // Definiamo le due Palette (Puoi personalizzarle come ti ho spiegato prima)
    ColorScheme colorScheme = isDark
        ?  ColorScheme.dark(
            surface: const Color(0xFF37474F).darken(60),            
            onSurface: Colors.blueGrey.shade100,
          
            surfaceTint: Colors.blueGrey.shade900,
            
     //************************************************************* */     
      

//******************************************************* */

      outline : Colors.transparent,    
//******************************************************** */
       primary: Colors.blueGrey.shade500,
         onPrimary: Colors.white,

      
          tertiary: const Color(0xFF37474F),
          onTertiary: Colors.grey.shade500,
//*********************************************************** */


  //*************************      colori fissi testo */      
        onTertiaryFixed: Colors.teal,
//**************************************************** */
     

//****************************************************** */

            
          
                 
          
          
           

//**********************      calendario personalizzato ******************************** */
   primaryContainer: Colors.grey.shade500,
   onPrimaryContainer: Colors.grey,
   secondaryContainer: const Color(0xFFA8C7FA)
            
          )
        : 
        ColorScheme.light(
            surface: Colors.white,
            onSurface: AppTheme.colorNeroInteztazione,
        
            surfaceTint: Colors.grey.shade200,
//**************************************************************** */            
     //************     alternativa di surface */
   
  //  inverseSurface: ,
  //  onInverseSurface: ,
//******************************************************************** */

      outline : Colors.grey,  
//********************************************************* */
          primary: Colors.blueGrey.shade400,  
          onPrimary: Colors.white,

         tertiary: Colors.grey.shade50,
         onTertiary: Colors.blueGrey.shade200,
//****************************************************** */         

   //*************************      colori fissi testo */      
        onTertiaryFixed: Colors.teal,
//************************************************** */

      onSecondary: colorNeroCorpo,     
           
            
          
 //**********************      calendario personalizzato ******************************** */
  primaryContainer: Colors.blueGrey.shade100.lighten(10),
  onPrimaryContainer: Colors.grey.shade700,        
  secondaryContainer: const Color(0xFFA8C7FA)
          );

//***************************************************************************** */
   
   //***text */
   // senza safeArea
//height  696     width 360  alcatel 
//height 751.33      width 360    Alfonsina
//height 870      width 432    motorola
//height 934.46  width 690 tablet piccolo
//height 1208 x   width 800 tablet grande


      final TextTheme myTextTheme = TextTheme(                                          // (-XXS telefoni minuscoli) (-XS cell mamma e Sony)(-S Alcatel )           (-M Redmi)            (L motorola)         (-XL tablet piccolo)    (-XXL tablet grande)
        bodySmall: TextStyle(fontSize: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.5,  xs: newFontSize * 0.6, s: newFontSize * 0.6, m: newFontSize * 0.6, l: newFontSize * 0.7, xl: newFontSize * 0.8, xxl: newFontSize * 0.9, xxxl: newFontSize * 1), color: dynamicTextColor, fontWeight: FontWeight.normal),
        bodyMedium: TextStyle(fontSize: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.6, xs: newFontSize * 0.7, s: newFontSize * 0.7, m: newFontSize * 0.7, l: newFontSize * 0.8, xl: newFontSize * 0.9, xxl: newFontSize * 1, xxxl: newFontSize * 1.1), color: dynamicTextColor, fontWeight: FontWeight.normal),
        bodyLarge: TextStyle(fontSize: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.7, xs: newFontSize * 0.8, s: newFontSize * 0.8, m: newFontSize * 0.8, l: newFontSize * 0.9, xl: newFontSize * 1, xxl: newFontSize * 1.1, xxxl: newFontSize * 1.2), color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleSmall: TextStyle(fontSize: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.8, xs: newFontSize * 0.9, s: newFontSize * 0.9, m: newFontSize * 0.9, l: newFontSize * 1, xl: newFontSize * 1.1, xxl: newFontSize * 1.2, xxxl: newFontSize * 1.3), color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleMedium: TextStyle(fontSize:Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.9, xs: newFontSize * 1, s: newFontSize * 1, m: newFontSize * 1, l: newFontSize * 1.1, xl: newFontSize * 1.2, xxl: newFontSize * 1.3, xxxl: newFontSize * 1.4), color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleLarge: TextStyle(fontSize: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 1, xs: newFontSize * 1.1, s: newFontSize * 1.1, m: newFontSize * 1.1, l: newFontSize * 1.2, xl: newFontSize * 1.3, xxl: newFontSize * 1.4, xxxl: newFontSize * 1.5), color: dynamicTextColor, fontWeight: FontWeight.normal),
      );


    return ThemeData(

      useMaterial3: true,
    
      // Assegniamo la palette scelta sopra
      colorScheme: colorScheme,

      // Impostiamo lo sfondo dello Scaffold in base alla palette
      scaffoldBackgroundColor: colorScheme.surface,

      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStatePropertyAll(isDark ? Colors.black : Colors.white),
        fillColor: WidgetStatePropertyAll(isDark ? Colors.grey : Colors.grey),
      ),
    
     



       textTheme: myTextTheme,


/*
   textTheme: TextTheme(
        bodySmall: TextStyle(fontSize: (widthDispositivoAll > 700) ? newFontSize * 0.9 : newFontSize * 0.7, color: dynamicTextColor, fontWeight: FontWeight.normal),
        bodyMedium: TextStyle(fontSize: (widthDispositivoAll > 700) ? newFontSize * 1 : newFontSize * 0.8, color: dynamicTextColor, fontWeight: FontWeight.normal),
        bodyLarge: TextStyle(fontSize: (widthDispositivoAll > 700) ? newFontSize * 1.1 : newFontSize * 0.9, color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleSmall: TextStyle(fontSize: (widthDispositivoAll > 700) ? newFontSize * 1.2 : newFontSize * 1, color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleMedium: TextStyle(fontSize:(widthDispositivoAll > 700) ? newFontSize * 1.3 : newFontSize * 1.1, color: dynamicTextColor, fontWeight: FontWeight.normal),
        titleLarge: TextStyle(fontSize: (widthDispositivoAll > 700) ? newFontSize * 1.5  : newFontSize * 1.3, color: dynamicTextColor, fontWeight: FontWeight.normal),
      ),
*/
  
   //****************************************************** */

    dataTableTheme: DataTableThemeData(headingRowAlignment: MainAxisAlignment.center,),  // centra nel DataTable il testo dentro le colonne di intestazione
  

   iconTheme: IconThemeData(
    size: Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.8,  xs: newFontSize * 0.9, s: newFontSize * 1, m: newFontSize * 1.1, l: newFontSize * 1.2, xl: newFontSize * 1.3, xxl: newFontSize * 1.4, xxxl: newFontSize * 1.5)
   ),



//h  672      X 360  alcatel 
//h 788       X 360    Alfonsina
//h 912 x    432    motorola
// h 717.72   X  457.15     tablet mamma piccolo
//h 1232 x    800 tablet grande


    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize:  WidgetStatePropertyAll(
         Dimensioni.testoResponsiveDiagonale(xxs: newFontSize * 0.8,  xs: newFontSize * 0.9, s: newFontSize * 1, m: newFontSize * 1.1, l: newFontSize * 1.2, xl: newFontSize * 1.3, xxl: newFontSize * 1.4, xxxl: newFontSize * 1.5)
    
   ))),
   
     elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(Size(buttonWidthSmall, buttonHeight)),
          maximumSize: WidgetStateProperty.all(Size(buttonWidthSmall, buttonHeight)),
          padding: WidgetStateProperty.all(EdgeInsets.zero),
          textStyle: WidgetStateProperty.all(TextStyle(fontSize: newFontSize, overflow: TextOverflow.ellipsis)),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(19))),
          elevation: WidgetStatePropertyAll(5),
          shadowColor: WidgetStatePropertyAll(Colors.grey.shade300) 
         
        ),
      ),


     filledButtonTheme: FilledButtonThemeData(
      style:  ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blueGrey.shade300),
                minimumSize: WidgetStateProperty.all(Size(buttonWidthLarge, buttonHeight )),
                maximumSize: WidgetStateProperty.all(Size(buttonWidthLarge, buttonHeight )),
                textStyle: WidgetStateProperty.all(TextStyle(fontSize: newFontSize, overflow:  TextOverflow.ellipsis)),
                shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                elevation: WidgetStatePropertyAll(3),
                shadowColor: WidgetStatePropertyAll(Colors.grey.shade50), 
                padding: WidgetStateProperty.all(EdgeInsets.zero
                  
                  /*
                  PadAdattabile.insets(
            top: true, bottom: true, left: false, right: false,
            mulTop: 0.38, mulBottom: 0.38,
          ),
          */
          ),
              ),
     ),

/*
     textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(textStyle:WidgetStateProperty.all(TextStyle( overflow:  TextOverflow.ellipsis)),
        elevation: WidgetStatePropertyAll(5),
        shadowColor: WidgetStatePropertyAll(Colors.grey.shade300)
      )
      
      ),

      */



       datePickerTheme: DatePickerThemeData(
          //ssotto, testo in alto a sinistra SELEZIONA INTERVALLO").
          rangePickerHeaderHelpStyle: myTextTheme.bodyLarge!.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
         //sotto,  Lo stile della data selezionata
          rangePickerHeaderHeadlineStyle: myTextTheme.titleMedium!.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
          
          // La dimensione e lo stile dei numeri dei giorni della griglia. nel calendario
          dayStyle: myTextTheme.bodyLarge!.copyWith(color: Colors.red, fontWeight: FontWeight.w400),
          
          headerBackgroundColor: Colors.lightBlue.shade900, // Sfondo testata
  headerForegroundColor: Colors.white,              // FORZA il bianco su X, SALVA e Testi in alto
  backgroundColor: Colors.white,                   // Sfondo della finestra del calendario

  // Colore della fascia di selezione tra data inizio e fine
  rangeSelectionBackgroundColor: Colors.lightBlue.shade100,
          
          //sotto La dimensione e lo stile delle abbreviazioni dei giorni della settimana. (L, M, M, G...)
          weekdayStyle: myTextTheme.titleMedium!.copyWith(color: Colors.teal, fontWeight: FontWeight.bold),
          
          // Stile del testo dei pulsanti (Cancella, Salva, ecc.)
          confirmButtonStyle: TextButton.styleFrom(
            textStyle: myTextTheme.bodyMedium!.copyWith(color: Colors.red, fontWeight: FontWeight.bold),
      
          ),
          cancelButtonStyle: TextButton.styleFrom(
            textStyle: myTextTheme.titleLarge!.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
          
          ),
          
       ),



       chipTheme: ChipThemeData(
        labelStyle: TextStyle(
            color: dynamicTextColor, 
            overflow: TextOverflow.ellipsis
        ),
      ),
    

    );
  }
}
