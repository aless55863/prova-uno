





import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';

Future<void> eventiSequenzaOspiti(EventEntrataDue event, MomentaneiSimulazioneState recordMomentanei, List<EventoModel> allEventi )async{
           

            final result = await FunzioniUtili.testoUtentePoZ(event, recordMomentanei, allEventi);
           

            if(int.tryParse(event.testoUtente) == null && !result ) {
                
                               FunzioniUtili.errori(event);

          }else if(int.tryParse(event.testoUtente) != null && !result) {
                final quantiOspitiporta = int.parse(event.testoUtente) ;
               final quantiOspitiMassimo = recordMomentanei.quantiOspitiMassimi;
          
          if(quantiOspitiporta >= 0 && quantiOspitiporta <= quantiOspitiMassimo){
           await _ospiti(quantiOspitiporta, event, recordMomentanei);
          }else{
          
      final erroreOspiti = '${TestoBotInternalizzazione.personeMassimoConsentito} $quantiOspitiMassimo, ${TestoBotInternalizzazione.inseritoIlNumero} $quantiOspitiporta . ${TestoBotInternalizzazione.ritentaADigitare}';
           event.send(erroreOspiti);
   
          }
          }

   }


      Future<void> _ospiti(int quantiOspitiPorta,  EventEntrataDue event, MomentaneiSimulazioneState recordAlfonsina)async{
         
        String  parolaPersona = (quantiOspitiPorta > 1)
          ? TestoBotInternalizzazione.personeSolo : TestoBotInternalizzazione.personaSolo ;
           
          
        String testoEvento = "✅ ${TestoBotInternalizzazione.parteciperaiConAltre} $quantiOspitiPorta $parolaPersona. "; 
         testoEvento += FunzioniUtili.domandeBotEventi(recordAlfonsina, EnumRisposteBotEventi.tuoNome, event);
         

          await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(
             quantiOspitiPortati: quantiOspitiPorta,
             sequenza: 'registrazioniEvento',
             baseOprive: "Area standard"
             );
      
           
          event.send(testoEvento);
      
        }
      