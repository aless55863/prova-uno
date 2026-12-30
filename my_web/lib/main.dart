
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:go_router/go_router.dart';

import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/bloc_observer.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/l10n/formatta_date_cubit_bot.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/router/app_routes.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_localizations/flutter_localizations.dart';




//***************************************************************** */
//********************************************************************* */

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

 usePathUrlStrategy(); // NUOVO: indirizzi senza "#", così /e/<argomento> arriva a GoRouter

  Bloc.observer = MyBlocObserver();

   
     final linguaPaese = await FormattaDateCubitBot.instance.loadLanguageFromStorage();

         

    
 
  runApp(
    MultiBlocProvider(
      providers: [
        //*************************************************  IDIOMA APP ********************************/
 
        BlocProvider.value(value: EventiCubitUi.instanza),
        BlocProvider.value(value: PartecipantiEventiCubitUi.instanza),
        BlocProvider.value(value: MomentaneiCubitSimulazione.instanza),
        BlocProvider.value(value: FormattaDateCubitBot.instance),
      ],
      child: const MainApp(),
    ),
  );

    


    
}
//

//*************************************************************** */

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  late final GoRouter _router = AppRouter().routes();   // creato una volta sola

  @override
  Widget build(BuildContext context) {
  
double widthDispositivo = MediaQuery.sizeOf(context).width;
double heightDispositivo = MediaQuery.sizeOf(context).height;


final mediaQuery = MediaQuery.paddingOf(context);
 final double safeAreaMy = mediaQuery.top + mediaQuery.bottom;



    //******************************* IDIOMA APP  *****************************/
    final currentLocale = context.watch<FormattaDateCubitBot>().state;



    final myLocal = Locale(currentLocale.languageCode);
   

    
        return MaterialApp.router(
    
          debugShowCheckedModeBanner: false,
          themeMode: ThemeMode.light,
        
          theme: AppTheme().theme(
            context: context,
            widthDispositivo: widthDispositivo,
            heightDispositivo: heightDispositivo,
            mySafeArea: safeAreaMy,
            isDark: false, // <--- Qui forziamo i colori chiari
          ),
        
          routerConfig: _router,
          //-- Si es null toma el idioma por default establecido en .arb si es no, toma el idioma de SharedPreference
          locale: myLocal,
          // 1. Añadir el delegado de la clase generada
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          // 2. Definir los idiomas que soporta la app
          supportedLocales: [Locale("es"), Locale("it")],

          builder: (context, child) => MediaQuery.withNoTextScaling(child: child!),
    /*
          builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling, // Blocca l'ingrandimento del testo di sistema
          ),
          child: child!,
        );
      },
      */
        );
     
  }
}

