

  import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_messaggio_simulato.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_%20sequenza_1.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_sequenza_2.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_sequenza_3.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_sequenza_4.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/sequenza_bot/eventi_sequenza_5.dart';

enum NegozioChat{

    discoteca
  }

     

 class EventEntrataDue{


    final void Function(String) onRispostaSimulazione; 
    final int? idEvento; 
    final String testoUtente ;
    final NegozioChat chenegozio;
    final String simboloValuta;
    final PrOpartecipante prOPartecipante;
    final QualeMessaggio qualeMessaggio;


    EventEntrataDue({
      required this.onRispostaSimulazione,
      required this.idEvento,
      required this.testoUtente,
      required this.chenegozio,
      required this.simboloValuta,
      required this.prOPartecipante,
      required this.qualeMessaggio
      
      
      });


 Future <void> send (String messaggio)async{

    
      onRispostaSimulazione(messaggio);    // NUOVO SIMULAZIONE
    
  }
       
 }


class BotSequenza{

    static Future<void> messaggioBot(EventEntrataDue event)async{

  MomentaneiSimulazioneState recordMomentanei = MomentaneiCubitSimulazione.instanza.state;

     List<EventoModel> allEventi = [] ;

      if(event.qualeMessaggio == QualeMessaggio.primo){
       
          allEventi = await EventiCubitUi.instanza.queryEventiDaOggiInPoi(event); 

           MomentaneiCubitSimulazione.instanza.svuotaCubit();
        
               if(allEventi.isNotEmpty){
                     
             recordMomentanei = await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(sequenza: 'eventiUno' );

               }

      }

             switch (recordMomentanei.sequenza) {
         
       case 'eventiUno' : 
         await eventiSequenzaUno(event, recordMomentanei, allEventi);  
       case 'registrazioniEvento' :
         await eventiSequenzaRegistrazione2(event, recordMomentanei, allEventi);

      case 'PrezzoBaseOprive':
         await eventiSequenzaTres(event, recordMomentanei, allEventi);
         
       case 'quantiTavoli' :
          eventiSequenzaTavoli(event, recordMomentanei, allEventi);

       case 'quantiOspiti' :
             eventiSequenzaOspiti(event, recordMomentanei, allEventi); 
   

       default: await FunzioniUtili.problemiNonPrevistiEventi(event);

          }



    }

}