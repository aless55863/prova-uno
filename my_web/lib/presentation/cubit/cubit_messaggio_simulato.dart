import 'dart:async';
import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/l10n/formatta_date_cubit_bot.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';


enum QualeMessaggio{
   primo,
   successivo,
   ultimo
}

class MessaggioSimulato {
  final String testo;
  final bool isUser;
   final PrOpartecipante prOpartecipante;

  MessaggioSimulato({required this.testo, required this.isUser, this.prOpartecipante = PrOpartecipante.nullo});
}

class StateChatSimulazione {
  final List<MessaggioSimulato> messaggi;
  final bool pronto; // true quando lingua e testi del bot sono configurati
   

  StateChatSimulazione({required this.messaggi, this.pronto = false});

  StateChatSimulazione copyWith({List<MessaggioSimulato>? messaggi, bool? pronto, PrOpartecipante? prOpartecipante}) {
    return StateChatSimulazione(
      messaggi: messaggi ?? this.messaggi,
      pronto: pronto ?? this.pronto,
      
    );
  }
}

class CubitSimulazioneChat extends Cubit<StateChatSimulazione> {

  CubitSimulazioneChat({required Locale locale, this.idEventoSingolo, required this.prOpartecipante})
      : _langCode = locale.languageCode,
        _countryCode = locale.countryCode ?? '',
        
        super(StateChatSimulazione(messaggi: []));

  final int? idEventoSingolo; // null = tutti gli eventi

  final String _langCode;
  final String _countryCode;
  final PrOpartecipante prOpartecipante;  

  // Contatto finto: il bot lo tratta come una persona che scrive da WhatsApp.
  // ATTENZIONE: sostituisci 'whatsapp' con il valore ESATTO che il tuo nativo
  // mette in mapReturn per WhatsApp (il bot può ramificare su quel valore).
 
 /*
  static const String _contattoFinto = 
  (prOpartecipante == PrOpartecipante.partecipante) ? 'partecipante' : 'pr';
*/


  String get _contattoFinto => 
      (prOpartecipante == PrOpartecipante.partecipante) ? 'partecipante' : 'pr';

  static const String _social = 'fatto in app';

  late final String _simboloValuta;

  // Coda: i messaggi vengono elaborati uno alla volta, così due invii
  // ravvicinati non leggono/scrivono lo stesso record in parallelo.
  Future<void> _coda = Future.value();

  /// Stessa configurazione che fa backgroundMethodCallHandler prima di chiamare il bot.
  Future<void> inizia() async {
    final fullLocale = _countryCode.isNotEmpty
        ? '${_langCode}_$_countryCode'
        : (_langCode == 'it' ? 'it_IT' : 'es_ES');

    _simboloValuta = NumberFormat.simpleCurrency(locale: fullLocale).currencySymbol;

    await FormattaDateCubitBot.instance.setupIntl(fullLocale);
    TestoBotInternalizzazione.initialize(lookupAppLocalizations(Locale(_langCode)));

    emit(state.copyWith(pronto: true));
      
    // Il "contatto" apre la conversazione come farebbe su WhatsApp
    inviaMessaggioUtente(TestoBotInternalizzazione.ciao, QualeMessaggio.primo);
  }


      void inviaMessaggioUtente(String testo, QualeMessaggio quale) {
    final testPulito = testo.toLowerCase().trim().replaceAll(RegExp(r'\s+'), ' '); //l' espressione regolare elemina (spazi, tabulazioni, a capo) con un singolo spazio normale \s: indica qualsiasi carattere di spaziatura (spazio normale, tab \t, ritorno a capo \n, \r, ecc.)
    
    if (testPulito.isEmpty || !state.pronto) return;

    _aggiungi(MessaggioSimulato(testo: testPulito, isUser: true));

    _coda = _coda.then((_) async {
      try {
        await BotSequenza.messaggioBot(_creaEvento(testPulito, quale));
      } catch (e) {
        _aggiungi(MessaggioSimulato(testo: '⚠️ Errore nella simulazione: $e', isUser: false));
      }
    });
  }

    
  EventEntrataDue _creaEvento(String testo, QualeMessaggio quale) {
    return EventEntrataDue(
      onRispostaSimulazione: _riceviRisposta,
       idEvento: idEventoSingolo, 
       testoUtente: testo, 
       chenegozio: NegozioChat.discoteca,
        simboloValuta: _simboloValuta, 
        prOPartecipante: prOpartecipante,
        qualeMessaggio: quale
        );
    
  
  }



  // Ritardo prima che il messaggio del bot compaia (simula la scrittura)
  static const Duration ritardoRisposta = Duration(milliseconds: 500);

  // Coda separata per le risposte: ognuna aspetta il suo ritardo e l'ordine
  // di arrivo resta quello del bot, anche se più send() partono insieme.
  Future<void> _codaRisposte = Future.value();

  void _riceviRisposta(String messaggio) {
    // Il bot mette \u200D all'inizio dei suoi messaggi (anti-ciclo): lo togliamo
    final testo = messaggio.replaceAll('\u200D', '').trim();
    if (testo.isEmpty) return;

    _codaRisposte = _codaRisposte.then((_) async {
      await Future.delayed(ritardoRisposta);
      _aggiungi(MessaggioSimulato(testo: testo, isUser: false));
    });
  }

  void _aggiungi(MessaggioSimulato m) {
    if (isClosed) return;
    emit(state.copyWith(messaggi: [...state.messaggi, m]));
  }

  /// Chiude la conversazione finta nel database (come quando il cliente esce dalla chat).
  Future<void> terminaSimulazione() async {
    try {
      await _coda;
     
     // await MomentaneiEventi.instanza.esciEventiDallaChat(_creaEvento('', QualeMessaggio.ultimo, ));
    } catch (_) {}
  }

  @override
  Future<void> close() async {
    await terminaSimulazione();
    return super.close();
  }
}
