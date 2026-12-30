


import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_%20sequenza_1.dart';

class FunzioniUtili {



   static String oreOgiorni({required List<EventoModel> allEventi, required int indice}){

      String giorniOore = TestoBotInternalizzazione.ore;

     final horasInizio =  int.parse(allEventi[indice].orarioInizio.substring(0, 2));
     final minutosInizio = int.parse(allEventi[indice].orarioInizio.substring(3, 5));

    final horasfine =  int.parse(allEventi[indice].orarioFine.substring(0, 2));
     final minutosfine = int.parse(allEventi[indice].orarioFine.substring(3, 5));

     DateTime dataInizioC = allEventi[indice].dataInizio.copyWith(hour: horasInizio, minute: minutosInizio);
     DateTime dataFineC = allEventi[indice].dataFine.copyWith(hour: horasfine, minute: minutosfine);

       int differenza = dataFineC.difference(dataInizioC).inHours;   

        if(differenza >= 24){
          differenza = allEventi[indice].dataFine.difference(allEventi[indice].dataInizio).inDays + 1;
          giorniOore = TestoBotInternalizzazione.giorni;
        }

        final durataEvento = "${TestoBotInternalizzazione.durataEvento} $differenza  $giorniOore" ; 

         return durataEvento;

}


//****************************************************** */

   static  Future<void> problemiNonPrevistiEventi(EventEntrataDue event) async {

    String saluto = TestoBotInternalizzazione.problemaNonPrevisto;
    event.send('\u200D\n$saluto');


         MomentaneiCubitSimulazione.instanza.svuotaCubit();
        await  MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(esci: Esci.si);
  }

//***************************************************************************** */

       static Future<bool> testoUtentePoZ( EventEntrataDue event,  MomentaneiSimulazioneState recordMomentanei,
                                            List<EventoModel> allEventi)async{

                    bool poZ = false;   

                   if((event.testoUtente == 'p' && recordMomentanei.sequenza != 'eventiUno')){
                        poZ = true;

                        MomentaneiCubitSimulazione.instanza.svuotaCubit();
                     final record =  await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(sequenza: 'eventiUno');
                         allEventi = await EventiCubitUi.instanza.queryEventiDaOggiInPoi(event); 
                        await primaFunzione(event: event, recordMomentanei: record, allEventi: allEventi);

                   }else if(event.testoUtente == 'z'){
                         poZ = true;
                         MomentaneiCubitSimulazione.instanza.svuotaCubit();
                         MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(esci: Esci.si);

                }

                
     
       return poZ;

     }


//*************************************************** */

    static  Future<void> errori(EventEntrataDue event)async{
     
      final errore = TestoBotInternalizzazione.errore;
           event.send(errore);
       
   }

//************************************************************************ */

 static String oreOgiorniRegistrazioni({required String orarioInizio, required String orarioFine,
  required DateTime dataInizio, required DateTime dataFine
}){

      String giorniOore = TestoBotInternalizzazione.ore;

     final horasInizio =  int.parse(orarioInizio.substring(0, 2));
     final minutosInizio = int.parse(orarioInizio.substring(3, 5));

    final horasfine =  int.parse(orarioFine.substring(0, 2));
     final minutosfine = int.parse(orarioFine.substring(3, 5));

     DateTime dataInizioC = dataInizio.copyWith(hour: horasInizio, minute: minutosInizio);
     DateTime dataFineC = dataFine.copyWith(hour: horasfine, minute: minutosfine);

       int differenza = dataFineC.difference(dataInizioC).inHours;   

        if(differenza >= 24){
          differenza = dataFine.difference(dataInizio).inDays + 1;
          giorniOore = TestoBotInternalizzazione.giorni;
        }

        final durataEvento = "${TestoBotInternalizzazione.durataEvento} $differenza  $giorniOore" ; 

         return durataEvento;

}

//************************************************************************************* */

        static  String generaIdaCaratteri6() {
  // 1. Definiamo un punto di partenza recente (1 Gennaio 2026)
  final dataInizio = DateTime(2026, 1, 1).millisecondsSinceEpoch;
  
  // 2. Sottraiamo la data di inizio a quella attuale (otteniamo un numero molto più piccolo)
  final millisecondiRidotti = DateTime.now().millisecondsSinceEpoch - dataInizio;
  
  // 3. Convertiamo in Base 36 per accorciarlo drasticamente
  String idBase36 = millisecondiRidotti.toRadixString(36);
  
  // 4. Se per caso è più corto di 6 caratteri, lo riempiamo con caratteri casuali
  // Se invece è di 6 o più, prendiamo solo i primi 6 caratteri.
  if (idBase36.length > 6) {
    return idBase36.substring(0, 6);
  } else {
    return idBase36.padRight(6, 'x'); // Riempie a destra con 'x' se mancano caratteri
  }
}

//*************************************************************** */

   static String domandeBotEventi(MomentaneiSimulazioneState recordMomentanei, EnumRisposteBotEventi quale,  EventEntrataDue event ){

       String risposta = "";
     
       if(quale == EnumRisposteBotEventi.tavoli){
         risposta = 
    "\n❓ ${TestoBotInternalizzazione.quantiTavoliPista} \n${TestoBotInternalizzazione.costoPerTavolo} ${event.simboloValuta} ${recordMomentanei.prezzoTavolo},"
    "\n${TestoBotInternalizzazione.testoDisponibiliSolo}  ${recordMomentanei.quantiTavoli} ${TestoBotInternalizzazione.tavoli}. \n❗${TestoBotInternalizzazione.digitaNumeroDa} ${recordMomentanei.quantiTavoli}"
    "\n\n${TestoBotInternalizzazione.menuIniziale}${TestoBotInternalizzazione.esciDallaChat}";

       }
    
      if(quale == EnumRisposteBotEventi.ospiti){
          risposta = '❓ ${TestoBotInternalizzazione.quantiOspitiEvento} ${recordMomentanei.quantiOspitiMassimi} '
        '${TestoBotInternalizzazione.personeSolo} \n❗${TestoBotInternalizzazione.digitaNumeroDa}  ${recordMomentanei.quantiOspitiMassimi}'
        '\n\n${TestoBotInternalizzazione.menuIniziale}${TestoBotInternalizzazione.esciDallaChat}'; 
      }

     
      if(quale == EnumRisposteBotEventi.tuoNome){

    risposta += '​\n\n❗${TestoBotInternalizzazione.adessoDigitaNome} ​👈​'
        '\n\n${TestoBotInternalizzazione.menuIniziale}${TestoBotInternalizzazione.esciDallaChat}';
      }

      
     return risposta;
   
   }



}