import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'dart:ui'; // Per PlatformDispatcher
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class FormattaDateCubitBot extends Cubit<Locale> {
  //  questa classe va a formattare le date in base alla lingua del dispositivo
  

  static const List<String> _supportedLanguageCodes = ['es', 'it'];
  static const Locale _defaultLocale = Locale('es');

  static String linguaEpaese = '';
  static  String valuta = '';
 
  FormattaDateCubitBot._internal() : super(_defaultLocale);

  
  static final FormattaDateCubitBot _instance = FormattaDateCubitBot._internal();
  static FormattaDateCubitBot get instance => _instance;


  Future<String> loadLanguageFromStorage() async {

    String linguaPaese = '';
   

    String lingua = _defaultLocale.languageCode;

    try {
     String fullLocale = '';
      lingua = _getDeviceLocale().languageCode;
     final paese  = _getDeviceLocale().countryCode;

      fullLocale =  (paese != null)
    

        ?   '${lingua}_$paese'
        : (lingua == 'it' ? 'it_IT' : 'es_ES');

        linguaPaese = fullLocale;
      await setupIntl(fullLocale);
       final simboloValuta = NumberFormat.simpleCurrency(locale: linguaPaese).currencySymbol;
     
      linguaEpaese = fullLocale;
      valuta = simboloValuta;

      emit(Locale(lingua,  paese ));

    } catch (e) {
      debugPrint("LocaleCubit Error: Failed to load language: $e");
    }

    return linguaPaese;
  }




  Locale _getDeviceLocale() {
    final Locale deviceLocale = PlatformDispatcher.instance.locale; 
    if (_supportedLanguageCodes.contains(deviceLocale.languageCode)) {
      return deviceLocale;
    }
    return _defaultLocale;
  }

  Future<void> setupIntl(String fullLocale) async {
  // Inizializza la formattazione date per il paese specifico (es. es_MX, es_AR, it_IT)
  await initializeDateFormatting(fullLocale, null);
  
  // Imposta il locale predefinito globale per tutte le formattazioni Intl
  Intl.defaultLocale = fullLocale;
  
  
  }
}