



   
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';

Future<void> eventiSequenzaTres(
    EventEntrataDue event, MomentaneiSimulazioneState recordMomentanei, 
                             List<EventoModel> allEventi )async{
           
              final result = await FunzioniUtili.testoUtentePoZ(event, recordMomentanei, allEventi);
      
  if (int.tryParse(event.testoUtente) == null && !result) {
                  FunzioniUtili.errori(event);

  } else if (int.tryParse(event.testoUtente) != null && !result) {
    final int qualeIngresso = int.parse(event.testoUtente);
       
   // final int tavoliDisponibili = recordAlfonsina.quantiTavoli;

    if (qualeIngresso >= 1  && qualeIngresso <= 2) {
      await _qualeIngresso(qualeIngresso, event, recordMomentanei);
    } else {
      final erroreTavoli =
          '\u200D\n ${TestoBotInternalizzazione.testoQualleIngreso}';
      event.send(erroreTavoli);
    }
  }
}

  Future<void> _qualeIngresso(int scelta, EventEntrataDue event, MomentaneiSimulazioneState recordMomentanei)async{

     String prossimaSequenza = '';
     String testoRisposta = '';
     String testoCheArea = '';
     int totPersonePrive = recordMomentanei.quantiAlPrive;
     String areaBaseOprive = '';

    

    final sceltaPrive = (scelta == 2);

     if(sceltaPrive){

      totPersonePrive = recordMomentanei.quantiAlPrive + 1;
      areaBaseOprive = "Area Privé";
      testoRisposta = "✅ ${TestoBotInternalizzazione.haiSceltoPrive} ${event.simboloValuta} ${recordMomentanei.prezzoPrive}  \n ${TestoBotInternalizzazione.informazioniSolo} :  "; 
      testoRisposta += (recordMomentanei.informazioniPrive == '') ? TestoBotInternalizzazione.noDescrizione : recordMomentanei.informazioniPrive;
      //${recordMomentanei.informazioniPrive}";
     
      testoRisposta += '​\n\n❗${TestoBotInternalizzazione.adessoDigitaNome} ​👈​'
                       '\n\n${TestoBotInternalizzazione.menuIniziale}${TestoBotInternalizzazione.esciDallaChat}';
     prossimaSequenza = 'registrazioniEvento';

     }else{
      areaBaseOprive = "Area standard";
      testoCheArea = "✅ ${TestoBotInternalizzazione.haiSceltoStandard} ${event.simboloValuta} ${recordMomentanei.prezzoBase} \n";
     
       if (recordMomentanei.quantiTavoli > 0 ) {
      prossimaSequenza = 'quantiTavoli';
      testoRisposta = testoCheArea;
     testoRisposta += FunzioniUtili.domandeBotEventi(recordMomentanei, EnumRisposteBotEventi.tavoli, event);
   
    }else if (recordMomentanei.quantiOspitiMassimi > 0 ) {
    prossimaSequenza = 'quantiOspiti';
    testoRisposta = testoCheArea;
    testoRisposta += FunzioniUtili.domandeBotEventi(recordMomentanei, EnumRisposteBotEventi.ospiti, event);
   
  } else {
    prossimaSequenza = 'registrazioniEvento';

    testoRisposta = testoCheArea;
    testoRisposta += FunzioniUtili.domandeBotEventi(recordMomentanei, EnumRisposteBotEventi.tuoNome, event); 
  }
     }
    

   
   
     await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(
             sequenza: prossimaSequenza,
             quantiAlPrive: totPersonePrive,
             domandaPrecedente: testoRisposta,
             baseOprive: areaBaseOprive
    
  );

   event.send(testoRisposta);


 }


