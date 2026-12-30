


import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';

Future<void>  eventiSequenzaTavoli(
    EventEntrataDue event, MomentaneiSimulazioneState recordMomentanei, List<EventoModel> allEventi ) async {


      final result = await FunzioniUtili.testoUtentePoZ(event, recordMomentanei, allEventi);

 if (int.tryParse(event.testoUtente) == null && !result) {
                FunzioniUtili.errori(event);

  } else if (int.tryParse(event.testoUtente) != null && !result) {
    final int quantiTavoliRichiesti = int.parse(event.testoUtente);
    final int tavoliDisponibili = recordMomentanei.quantiTavoli;

    if (quantiTavoliRichiesti >= 0 && quantiTavoliRichiesti <= tavoliDisponibili) {
      await _tavoli(quantiTavoliRichiesti, event, recordMomentanei);
    } else {
      final erroreTavoli =
          '\u200D\n${TestoBotInternalizzazione.tavoliMassimiDisponibili}: $tavoliDisponibili, ${TestoBotInternalizzazione.testoHaiInserito}: $quantiTavoliRichiesti. ${TestoBotInternalizzazione.testoRitentaDigitareSolo}';
      event.send(erroreTavoli);
    }
  }
}

Future<void> _tavoli(
    int tavoliPrenotati, EventEntrataDue event, MomentaneiSimulazioneState recordAlfonsina) async {
  

  final tavoloTesto =  (tavoliPrenotati > 1) ? TestoBotInternalizzazione.tavoli : TestoBotInternalizzazione.tavolo ;

  final int tavoliRimasti = recordAlfonsina.quantiTavoli - tavoliPrenotati;
  String tavoliZero = "✅ ${TestoBotInternalizzazione.abbiamoInserito} ${TestoBotInternalizzazione.nonPrenotatoTavoli}.\n";

  String quantiTavoli = "✅ ${TestoBotInternalizzazione.abbiamoInserito} ${TestoBotInternalizzazione.haiPrenotato} $tavoliPrenotati $tavoloTesto. ${TestoBotInternalizzazione.costoPerTavolo} ${event.simboloValuta} ${recordAlfonsina.prezzoTavolo},\n"; 
  String prossimaSequenza = '';
  String testoRisposta = '';

  if( tavoliPrenotati > 0){
   testoRisposta += quantiTavoli;
  }else{
    testoRisposta += tavoliZero;
  }
  

   if (recordAlfonsina.quantiOspitiMassimi > 0 ) {
    prossimaSequenza = 'quantiOspiti';
    testoRisposta += FunzioniUtili.domandeBotEventi(recordAlfonsina, EnumRisposteBotEventi.ospiti, event);
   
  } else {
      testoRisposta += (recordAlfonsina.quantiOspitiMassimi == 0)
        ? "${TestoBotInternalizzazione.partecipazioneSingola}\n${TestoBotInternalizzazione.seItuoiConoscenti}"
        : TestoBotInternalizzazione.numeroIllimitatoPersone;
    prossimaSequenza = 'registrazioniEvento';
    testoRisposta += FunzioniUtili.domandeBotEventi(recordAlfonsina, EnumRisposteBotEventi.tuoNome, event); 
  }



  await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(
    sequenza: prossimaSequenza,
    tavoliPrenotati: tavoliPrenotati,
    quantiTavoli: tavoliRimasti,
    domandaPrecedente: testoRisposta,
    baseOprive: "Area standard"
  );

  event.send(testoRisposta);
}