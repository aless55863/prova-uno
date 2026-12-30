
import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reserve_bot_web/domain/repository/sql_metodos_repository.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/infrastructure/implementation/repository_impl/sql_metodos_repository_impl.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/ntfy_server.dart';


// partecipanti_eventi_ui_cubit.dart — progetto WEB.
// SOSTITUISCE solo la classe PartecipantiEventiCubitUi.
// PartecipantiEventiStateUi e PartecipantiModelEventiUi restano come sono.
// Gli import in cima al file restano i tuoi (Repository, RepositoryImpl, EventiCubitUi, NtfyServer, enum...).
//
// Tabella PartecipantiEventi in IndexedDB: chiave idUtente, indice idEvento.

class PartecipantiEventiCubitUi extends Cubit<PartecipantiEventiStateUi> {
  Repository mioDatabase;

  PartecipantiEventiCubitUi(super.initialState, this.mioDatabase);

  static final PartecipantiEventiCubitUi _instance =
      PartecipantiEventiCubitUi(const PartecipantiEventiStateUi(), RepositoryImpl.instance);
  static PartecipantiEventiCubitUi get instanza => _instance;

  static const _tabella = 'PartecipantiEventi';

  // ─────────────────────────── Letture ───────────────────────────

  // 1 — Le prenotazioni di un evento (sul web: solo quelle del partecipante).
  Future<List<PartecipantiModelEventiUi>> queryPartecipantiEvento(String myIdEvento, ConEmit conEmit) async {
    if (conEmit == ConEmit.si) emit(state.copyWith(isLoading: true));
    final righe = await mioDatabase.leggiPerIndice(tableName: _tabella, indice: 'idEvento', valore: myIdEvento);
    final partecipanti = righe.map(PartecipantiModelEventiUi.fromMap).toList();
    if (conEmit == ConEmit.si) {
      emit(state.copyWith(listaRegistrazioniEventi: partecipanti, isLoading: false));
    }
    return partecipanti;
  }

  // 5 — La prenotazione del partecipante per un evento (mappa vuota se non c'è).
  Future<Map<String, dynamic>> queryPartecipanteChat({required String idEvento}) async {
    final righe = await mioDatabase.leggiPerIndice(tableName: _tabella, indice: 'idEvento', valore: idEvento);
    return righe.isEmpty ? {} : righe.first;
  }

  // Tutte le prenotazioni del partecipante: aggiorna la lista a schermo.
  Future<int> queryAllPartecipantiEventi() async {
    emit(state.copyWith(isLoading: true));
    final righe = await mioDatabase.leggiTabella(tableName: _tabella);
    final partecipanti = righe.map(PartecipantiModelEventiUi.fromMap).toList();
    emit(state.copyWith(listaRegistrazioniEventi: partecipanti, isLoading: false));
    return partecipanti.length;
  }

  // ─────────────────────────── Scritture ───────────────────────────

  // 2 — Salva la prenotazione fatta in chat.
  // Stesso idUtente già presente (il partecipante modifica): cambia solo i campi della prenotazione
  // e lascia com'erano argomento, chiavi e codice segreto della cassetta di risposta.
  // Altrimenti: inserisce la riga nuova.
  Future<bool> salvaPrenotazione(PartecipantiModelEventiUi record) async {
    final esiste = await mioDatabase.leggiRiga(tableName: _tabella, chiave: record.idUtente) != null;
    final ok = esiste
        ? await mioDatabase.modificaTabella(
            tableName: _tabella,
            chiave: record.idUtente,
            data: record.toMap()..remove('ntfySegretoPartecipante'),
          )
        : await mioDatabase.scriviTabella(tableName: _tabella, data: record.toMap());
    if (!ok) return false;

    final lista = [...state.listaRegistrazioniEventi]
      ..removeWhere((p) => p.idUtente == record.idUtente)
      ..add(record);
    emit(state.copyWith(
      listaRegistrazioniEventi: lista,
      prenotazioniSalvate: state.prenotazioniSalvate + 1,
    ));
    return true;
  }

  // 3 — Il partecipante registra la sua cassetta di risposta e invia la prenotazione cifrata al PR.
  // Dopo un invio riuscito rimette ntfyConfermato = 0 (serve quando invia una modifica).
  Future<bool> partecipanteInvia({required int idEvento, bool cancella = false}) async { 
    final pr = await EventiCubitUi.instanza.prQueryNtfyArgomentoEChiave(idEvento);
    final riga = await queryPartecipanteChat(idEvento: idEvento.toString());
    if (riga.isEmpty || pr.myArgomento.isEmpty) return false;
    final idUtente = riga['idUtente'] as String;

    // Cassetta di risposta, chiavi e codice segreto (creati solo la prima volta).
    final partecipante = await generaChiaviArgomentoEsalva(idUtente);
    if (partecipante == null) return false;

    // Il partecipante diventa proprietario della sua cassetta (ripetibile senza problemi).
    final proprietario = await NtfyServer.registraProprietario(
      argomento: partecipante.argomento,
      segreto: partecipante.segreto,
    );
    if (!proprietario) return false;

    final inviatoIl = DateTime.now().millisecondsSinceEpoch;

    // Dati da spedire: SENZA chiave privata e SENZA codice segreto.
    final dati = Map<String, dynamic>.from(riga)
      ..remove('id')
      ..remove('ntfyChiavePrivataPartecipante')
      ..remove('ntfySegretoPartecipante')
      ..['tipo'] = cancella ? 'cancellazione' : 'prenotazione' // CAMBIA
      ..['ntfyArgomentoPartecipante'] = partecipante.argomento
      ..['ntfyChiavePubblicaPartecipante'] = partecipante.pubblica
      ..['ntfyConfermato'] = 0
      ..['ntfyInviatoIl'] = inviatoIl;

    final ok = await NtfyServer.invia(
      argomento: pr.myArgomento,
      chiavePubblica: pr.myChiavePubblica,
      datiPartecipante: dati,
    );



     if (!ok) return false; // CAMBIA

  if (cancella) { // NUOVO
    await mioDatabase.cancellaRiga(tableName: _tabella, chiave: idUtente);
    await queryAllPartecipantiEventi();
    await EventiCubitUi.instanza.deleteEventoId(idEvento: idEvento);
  } else {
    await mioDatabase.modificaTabella(
      tableName: _tabella,
      chiave: idUtente,
      data: {'ntfyInviatoIl': inviatoIl, 'ntfyConfermato': 0},
    );
  }
  return true;
}
  

  // 4 — Argomento, chiavi e codice segreto della cassetta di risposta del partecipante.
  // Se esistono già si riusano (reinvii e modifiche); altrimenti si creano e si salvano.
  // null se la prenotazione non esiste o se il salvataggio fallisce.
  Future<({String argomento, String pubblica, String segreto})?> generaChiaviArgomentoEsalva(String idUtente) async {
    final riga = await mioDatabase.leggiRiga(tableName: _tabella, chiave: idUtente);
    if (riga == null) return null;

    final argomentoEsistente = (riga['ntfyArgomentoPartecipante'] ?? '') as String;
    final segretoEsistente = (riga['ntfySegretoPartecipante'] ?? '') as String;
    if (argomentoEsistente.isNotEmpty && segretoEsistente.isNotEmpty) {
      return (
        argomento: argomentoEsistente,
        pubblica: (riga['ntfyChiavePubblicaPartecipante'] ?? '') as String,
        segreto: segretoEsistente,
      );
    }

    final argomento = NtfyServer.generaArgomento();
    final chiavi = await NtfyServer.generaChiavi();
    final segreto = NtfyServer.generaSegreto();
    final ok = await mioDatabase.modificaTabella(
      tableName: _tabella,
      chiave: idUtente,
      data: {
        'ntfyArgomentoPartecipante': argomento,
        'ntfyChiavePubblicaPartecipante': chiavi.pubblica,
        'ntfyChiavePrivataPartecipante': chiavi.privata,
        'ntfySegretoPartecipante': segreto,
        'ntfyConfermato': 0,
      },
    );
    return ok ? (argomento: argomento, pubblica: chiavi.pubblica, segreto: segreto) : null;
  }

  // Il partecipante ha ricevuto la conferma del PR.
  Future<void> segnaConfermato(String idUtente) async {
    await mioDatabase.modificaTabella(tableName: _tabella, chiave: idUtente, data: {'ntfyConfermato': 1});
  }

  // ─────────────────────────── Conferma del PR ───────────────────────────

  // WebSocket sulla cassetta di risposta del partecipante.
  // Accetta solo la conferma del suo ULTIMO invio (inviatoIl), poi la cancella dal server.



/*

  Future<bool> partecipanteAscoltaConferma(String idUtente) async {
    final r = await mioDatabase.leggiRiga(tableName: _tabella, chiave: idUtente);
    if (r == null) return false;
    if (r['ntfyConfermato'] == 1) return true; // già confermato

    final argomento = (r['ntfyArgomentoPartecipante'] ?? '') as String;
    final privata = (r['ntfyChiavePrivataPartecipante'] ?? '') as String;
    final segreto = (r['ntfySegretoPartecipante'] ?? '') as String;
    final inviatoIl = r['ntfyInviatoIl'];
    if (argomento.isEmpty || privata.isEmpty || inviatoIl == null) return false; // invio mai riuscito

    var confermaPr = false;
    await NtfyServer.ascolta(
      argomento: argomento,
      chiavePrivata: privata,
      quandoArriva: (messaggio) async {
        final c = messaggio.dati;
        if (c['tipo'] != 'conferma' || c['idUtente'] != idUtente || c['stato'] != 'confermato') return;

        // Conferma di un invio precedente (prima di una modifica): la cancella e aspetta quella giusta.
        if (c['inviatoIl'] != inviatoIl) {
          await NtfyServer.cancella(argomento: argomento, segreto: segreto, ids: [messaggio.id]);
          return;
        }

        confermaPr = true;
        await segnaConfermato(idUtente);
        await NtfyServer.cancella(argomento: argomento, segreto: segreto, ids: [messaggio.id]);
        NtfyServer.fermaAscolto(argomento); // chiude il WebSocket: ascolta termina
      },
    );
    return confermaPr;
  }
*/


    Future<void> partecipanteAscoltaConferma(
      Map<String, dynamic> riga,
       void Function(bool confermato) esito,
     ) async {
      
      if (riga['ntfyConfermato'] == 1) return esito(true); // già confermato

  final argomento = (riga['ntfyArgomentoPartecipante'] ?? '') as String;
  final privata = (riga['ntfyChiavePrivataPartecipante'] ?? '') as String;
  final segreto = (riga['ntfySegretoPartecipante'] ?? '') as String;
  final inviatoIl = riga['ntfyInviatoIl'];
  if (argomento.isEmpty || privata.isEmpty || inviatoIl == null) return esito(false); // invio mai riuscito

  final idUtente = riga['idUtente'] as String;
  var confermaPr = false;
  await NtfyServer.ascolta(
    argomento: argomento,
    chiavePrivata: privata,
    cassettaLetta: () {
      if (!confermaPr) esito(false); // il PR non ha ancora confermato: si resta in ascolto
    },
    quandoArriva: (messaggio) async {
      final c = messaggio.dati;
      if (c['tipo'] != 'conferma' || c['idUtente'] != idUtente || c['stato'] != 'confermato') return;

      // Conferma di un invio precedente (prima di una modifica): la cancella e aspetta quella giusta.
      if (c['inviatoIl'] != inviatoIl) {
        await NtfyServer.cancella(argomento: argomento, segreto: segreto, ids: [messaggio.id]);
        return;
      }

      confermaPr = true;
      await segnaConfermato(idUtente);
      esito(true); // subito a schermo, senza aspettare la chiusura
      await NtfyServer.cancella(argomento: argomento, segreto: segreto, ids: [messaggio.id]);
      NtfyServer.fermaAscolto(argomento);
    },
  );
  if (!confermaPr) esito(false); // manca la rete
}



  // ─────────────────────────── Testo per WhatsApp ───────────────────────────

  // Testo del sollecito al PR, in italiano o spagnolo secondo la lingua del dispositivo.
  Future<String> testoApriApp(int idEvento) async {
    final riga = await queryPartecipanteChat(idEvento: idEvento.toString());
    if (riga.isEmpty) return '';

    final nome = (riga['nome'] ?? '').toString();
    final evento = (riga['titoloEvento'] ?? '').toString();
    final id = (riga['idUtente'] ?? '').toString();
    final codice = (id.length > 6 ? id.substring(0, 6) : id).toUpperCase();
    final italiano = WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'it';

    return italiano
        ? '👋 Ciao! Sono *$nome*.\n'
            'Ti ho appena inviato la mia prenotazione per *$evento* con Reserve bot.\n'
            'Apri l\'app per riceverla e confermarla. 🙏\n\n'
            '*Codice prenotazione:* $codice'
        : '👋 ¡Hola! Soy *$nome*.\n'
            'Acabo de enviarte mi reserva para *$evento* con Reserve bot.\n'
            'Abre la app para recibirla y confirmarla. 🙏\n\n'
            '*Código de reserva:* $codice';
  }

  // ─────────────────────────── Pulizia ───────────────────────────

  // Per le prenotazioni di eventi finiti da più di giorniDopoEvento svuota la chiave privata
  // e il codice segreto del partecipante (sul web non ci sono iscrizioni FCM).
  Future<void> partecipantePuliziaEventiFiniti() async {
    final adesso = DateTime.now().millisecondsSinceEpoch;
    final margine = const Duration(days: giorniDopoEvento).inMilliseconds;

    final prenotazioni = await mioDatabase.leggiTabella(tableName: _tabella);
    for (final p in prenotazioni) {
      if (((p['ntfyChiavePrivataPartecipante'] ?? '') as String).isEmpty) continue;
      final idEvento = int.tryParse('${p['idEvento']}');
      if (idEvento == null) continue;

      final evento = await mioDatabase.leggiRiga(tableName: 'Eventi', chiave: idEvento);
      if (evento == null) continue;
      if (adesso < EventiCubitUi.instanza.fineEvento(evento) + margine) continue; // evento attivo

      await mioDatabase.modificaTabella(
        tableName: _tabella,
        chiave: p['idUtente'] as String,
        data: {'ntfyChiavePrivataPartecipante': '', 'ntfySegretoPartecipante': ''},
      );
    }
  }
}

//************************************************************************** */

class PartecipantiEventiStateUi extends Equatable {
  final List<PartecipantiModelEventiUi> listaRegistrazioniEventi; 
  final bool isLoading;
  final int prenotazioniSalvate; 

  const PartecipantiEventiStateUi({
    this.listaRegistrazioniEventi = const [],
    this.isLoading = false,
    this.prenotazioniSalvate = 0,
  });

  PartecipantiEventiStateUi copyWith({
    List<PartecipantiModelEventiUi>? listaRegistrazioniEventi,
    bool? isLoading,
    int? prenotazioniSalvate,
  }) {
    return PartecipantiEventiStateUi(
      listaRegistrazioniEventi: listaRegistrazioniEventi ?? this.listaRegistrazioniEventi,
      isLoading: isLoading ?? this.isLoading,
      prenotazioniSalvate: prenotazioniSalvate ?? this.prenotazioniSalvate, 
    );
  }

  @override
  List<Object?> get props => [listaRegistrazioniEventi, isLoading, prenotazioniSalvate];
}



//*********************************************************** */



class PartecipantiModelEventiUi extends Equatable {

final String idEvento;
final String idUtente;
final String nome;
final String cellulare;
final String social;
final int quantiOspitiMassimi;
final int quantiOspitiPortati;
final String  titoloEvento;
final DateTime dataInizio;
final DateTime dataFine;
final String orarioInizio;
final String orarioFine;
final String luogoEvento;
final String dataDellaChat;
final bool presenteAlEvento;
final int tavoliPrenotati;
final String baseOprive;
final String prNickName;
final String ntfySegretoPartecipante;

final int quantiTavoli;
final bool zonaPrive;
final double prezzoPrive;
final double prezzoBase;
final bool donneGratis;
 
  const PartecipantiModelEventiUi( {
    this.idEvento = '',
    this.idUtente = '',
    this.nome = '', 
    this.cellulare = '', 
    this.social = '', 
    this.quantiOspitiMassimi = -1,
    this.quantiOspitiPortati = -1,
    this.titoloEvento = '', 
    required this.dataInizio , 
    required this.dataFine , 
    this.orarioInizio  = '', 
    this.orarioFine = '', 
    this.luogoEvento = '', 
    this.dataDellaChat = '',
    this.presenteAlEvento = false,
    this.tavoliPrenotati = 0,
    this.baseOprive = '',
    this.prNickName = '',
    this.ntfySegretoPartecipante = '',

    this.quantiTavoli = 0,
    this.zonaPrive = false,
    this.prezzoPrive = 0.0,
    this.prezzoBase = 0.0,
    this.donneGratis = false,


   });


  PartecipantiModelEventiUi copyWith({
    String? idEvento,
    String? idUtente,
    String? nome,
    String? cellulare,
    String? social,
    int? quantiOspitiMassimi,
    int? quantiOspitiPortati,
    String? titoloEvento,
    DateTime? dataInizio,
    DateTime? dataFine,
    String? orarioInizio,
    String? orarioFine,
    String? luogoEvento,
    String? dataDellaChat,
    bool? presenteAlEvento,
    int? tavoliPrenotati,
    String? baseOprive,
    String? prNickName,
    String? ntfySegretoPartecipante,

    int? quantiTavoli,
    bool? zonaPrive,
    double? prezzoPrive,
    double? prezzoBase,
    bool? donneGratis,

  }) {
    return PartecipantiModelEventiUi(
     idEvento: idEvento ?? this.idEvento,
     idUtente: idUtente ?? this.idUtente,
     nome: nome ?? this.nome,
     cellulare: cellulare ?? this.cellulare,
     social: social ?? this.social,
     quantiOspitiMassimi: quantiOspitiMassimi ?? this.quantiOspitiMassimi,
     quantiOspitiPortati: quantiOspitiPortati ?? this.quantiOspitiPortati,
     titoloEvento: titoloEvento ?? this.titoloEvento,
     dataInizio: dataInizio ?? this.dataInizio,
     dataFine: dataFine ?? this.dataFine,
     orarioInizio: orarioInizio ?? this.orarioInizio,
     orarioFine: orarioFine ?? this.orarioFine,
     luogoEvento: luogoEvento ?? this.luogoEvento,
     dataDellaChat: dataDellaChat ?? this.dataDellaChat,
     presenteAlEvento: presenteAlEvento ?? this.presenteAlEvento,
     tavoliPrenotati: tavoliPrenotati ?? this.tavoliPrenotati,
     baseOprive: baseOprive ?? this.baseOprive,
     prNickName: prNickName ?? this.prNickName,
     ntfySegretoPartecipante: ntfySegretoPartecipante ?? this.ntfySegretoPartecipante,
     quantiTavoli: quantiTavoli ?? this.quantiTavoli,
     zonaPrive: zonaPrive ?? this.zonaPrive,
     prezzoPrive: prezzoPrive ?? this.prezzoPrive,
     prezzoBase: prezzoBase ?? this.prezzoBase,
     donneGratis: donneGratis ?? this.donneGratis,
    );




    
  }


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idEvento': idEvento,
      'idUtente': idUtente,
      'nome': nome,
      'cellulare': cellulare,
      'social': social,
      'quantiOspitiMassimi': quantiOspitiMassimi,
      'quantiOspitiPortati': quantiOspitiPortati,
      'titoloEvento': titoloEvento,
      'dataInizio': dataInizio.millisecondsSinceEpoch,
      'dataFine': dataFine.millisecondsSinceEpoch,
      'orarioInizio': orarioInizio,
      'orarioFine': orarioFine,
      'luogoEvento': luogoEvento,
      'dataDellaChat': dataDellaChat,
      'presenteAlEvento': presenteAlEvento ? 1 : 0,
      'tavoliPrenotati': tavoliPrenotati,
      'baseOprive': baseOprive,
      'prNickName': prNickName,
      'ntfySegretoPartecipante': ntfySegretoPartecipante,
      'quantiTavoli': quantiTavoli,
      'zonaPrive': zonaPrive ? 1 : 0,
      'prezzoPrive': prezzoPrive,
      'prezzoBase': prezzoBase,
      'donneGratis': donneGratis ? 1 : 0,
    };
  }

  factory PartecipantiModelEventiUi.fromMap(Map<String, dynamic> map) {
    return PartecipantiModelEventiUi(
   idEvento: map['idEvento'] as String? ?? '',
   idUtente: map['idUtente'] as String? ?? '',
   nome: map['nome'] as String? ?? '',
   cellulare: map['cellulare'] as String? ?? '',
   social: map['social'] as String? ?? '',
   quantiOspitiMassimi: map['quantiOspitiMassimi'] as int? ?? -1,
   quantiOspitiPortati: map['quantiOspitiPortati'] as int? ?? -1,
   titoloEvento: map['titoloEvento'] as String? ?? '',
   dataInizio: DateTime.fromMillisecondsSinceEpoch(map['dataInizio'] as int? ?? 0),
   dataFine: DateTime.fromMillisecondsSinceEpoch(map['dataFine'] as int? ?? 0),
   orarioInizio:  map['orarioInizio'] as String? ?? '',
   orarioFine: map['orarioFine'] as String? ?? '',
   luogoEvento: map['luogoEvento'] as String? ?? '',
   dataDellaChat:  map['dataDellaChat'] as String? ?? '',
   presenteAlEvento:
   // map['presenteAlEvento'] == 1,
   switch (map['presenteAlEvento']) {
        1 => true,
        0 => false,
        _ => false, // Caso di default per null o valori inattesi
      },
    tavoliPrenotati: map['tavoliPrenotati'] as int? ?? 0,
    quantiTavoli: map['quantiTavoli'] as int? ?? 0,
      
       zonaPrive: switch (map['zonaPrive']) {
        1 => true,
        0 => false,
        _ => false, // Caso di default per null o valori inattesi
      },
      prezzoPrive: (map['prezzoPrive'] as num? ?? 0.0).toDouble(),
      prezzoBase: (map['prezzoBase'] as num? ?? 0.0).toDouble(),
      donneGratis: switch (map['donneGratis']) {
        1 => true,
        0 => false,
        _ => false, // Caso di default per null o valori inattesi
      },
   baseOprive:  map['baseOprive'] as String? ?? '',
   prNickName:  map['prNickName'] as String? ?? '',
   ntfySegretoPartecipante: map['ntfySegretoPartecipante'] as String? ?? '',
   
    );
  }
  
  @override
  List<Object?> get props => [
       idEvento,
       idUtente,
       nome,
       cellulare,
       social,
       quantiOspitiMassimi,
       quantiOspitiPortati,
       titoloEvento,
       dataInizio,
       dataFine,
       orarioInizio,
       orarioFine,
       luogoEvento,
       dataDellaChat,
       presenteAlEvento,
       tavoliPrenotati,
       baseOprive,
       ntfySegretoPartecipante,
       quantiTavoli,
       zonaPrive,
       prezzoPrive,
       prezzoBase,
       donneGratis,
       
  ];


}
