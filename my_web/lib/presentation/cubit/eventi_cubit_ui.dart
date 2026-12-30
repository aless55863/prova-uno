import 'dart:async';
import 'dart:convert'; // NUOVO: jsonEncode per confrontare le schede

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reserve_bot_web/domain/repository/sql_metodos_repository.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/infrastructure/implementation/repository_impl/sql_metodos_repository_impl.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/ntfy_server.dart';





const int giorniDopoEvento = 1;

// NUOVO — Un campo della scheda cambiato dal PR, già scritto per il partecipante.
// prima è null per i testi del PR (avviso, informazioni sul privé): si mostra solo il testo nuovo.
typedef Cambiamento = ({String campo, String nome, String? prima, String dopo});

// NUOVO — Un evento del partecipante con la scheda cambiata dal PR.
typedef SchedaCambiata = ({int idEvento, String titolo, List<Cambiamento> cambiamenti});

class EventiCubitUi extends Cubit<EventiState> {
  Repository mioDatabase;

  EventiCubitUi(this.mioDatabase) : super(const EventiState());

  static final EventiCubitUi _instance = EventiCubitUi(RepositoryImpl.instance);
  static EventiCubitUi get instanza => _instance;

  static EventiState initialStateEventi = const EventiState();

  static const _tabella = 'Eventi';

  // ─────────────────────────── Letture ───────────────────────────

  // 1 — Dal bot: l'evento della chat, se inizia oggi o più avanti. Non tocca lo stato.
  Future<List<EventoModel>> queryEventiDaOggiInPoi(EventEntrataDue event) async {
    final idEvento = event.idEvento;
    if (idEvento == null) return [];
    final riga = await mioDatabase.leggiRiga(tableName: _tabella, chiave: idEvento);
    if (riga == null) return [];

    final oggi = DateTime.now();
    final inizioDiOggi = DateTime(oggi.year, oggi.month, oggi.day).millisecondsSinceEpoch;
    if (((riga['dataInizio'] as num?) ?? 0) < inizioDiOggi) return [];
    return [EventoModel.fromMap(riga)];
  }

  // Tutti gli eventi del partecipante: aggiorna la lista a schermo.
  Future<int> queryAllEventi() async {
    final righe = await mioDatabase.leggiTabella(tableName: _tabella);
    final nuovoStato = state.copyWith(listaEventi: righe.map(EventoModel.fromMap).toList());
    initialStateEventi = nuovoStato;
    emit(nuovoStato);
    return nuovoStato.listaEventi.length;
  }

  // Argomento e chiavi del PR salvati con la scheda dell'evento.
  Future<({String myArgomento, String myChiavePubblica, String myChiaveprivata})> prQueryNtfyArgomentoEChiave(
      int idEvento) async {
    final riga = await mioDatabase.leggiRiga(tableName: _tabella, chiave: idEvento);
    return (
      myArgomento: (riga?['argomentoNtfy'] ?? '') as String,
      myChiavePubblica: (riga?['chiavePubblica'] ?? '') as String,
      myChiaveprivata: (riga?['chiavePrivata'] ?? '') as String,
    );
  }

  // ─────────────────────────── Scritture ───────────────────────────

  // Dopo la lettura del QR: salva la scheda dell'evento arrivata dal server.
  // Se l'evento c'è già (nuova lettura dello stesso QR) lo sostituisce.
  Future<void> salvaEventoBroadcast(Map<String, dynamic> eventoData) async {
    final ok = await mioDatabase.scriviTabella(
      tableName: _tabella,
      data: EventoModel.fromMap(eventoData).toMap(),
    );
    if (ok) await queryAllEventi();
  }

  // Il partecipante scrive "z" ed esce dalla chat: si cancella l'evento.
  Future<bool> deleteEventoId({required int idEvento}) async {
    final ok = await mioDatabase.cancellaRiga(tableName: _tabella, chiave: idEvento);
    await queryAllEventi();
    return ok;
  }

  // ─────────────────────── Scheda cambiata dal PR ───────────────────────

  // NUOVO — Campi della scheda che il partecipante deve conoscere se il PR li cambia,
  // con il nome da mostrare nell'avviso. Il numero WhatsApp del PR resta fuori (truffe).
  static const _campiAvviso = {
    'modificheEvento': 'Avviso del PR',
    'dataInizio': 'Data di inizio',
    'dataFine': 'Data di fine',
    'orarioInizio': 'Orario di inizio',
    'orarioFine': 'Orario di fine',
    'luogoEvento': 'Luogo',
    'quantiOspitiMassimi': 'Ospiti massimi',
    'prezzoBase': "Prezzo d'ingresso",
    'prezzoTavolo': 'Prezzo del tavolo',
    'prezzoPrive': 'Prezzo del privé',
    'informazioniPrive': 'Informazioni sul privé',
    'donneGratis': 'Donne gratis',
  };

  // NUOVO — Partecipante: all'apertura della pagina controlla le schede di tutti i suoi eventi.
  // Restituisce gli eventi che il PR ha cambiato, con i cambiamenti da mostrare nell'avviso.
  Future<List<SchedaCambiata>> controllaSchede() async {
    final righe = await mioDatabase.leggiTabella(tableName: _tabella);
    final eventi = righe.map(EventoModel.fromMap).toList();
    final cambiamenti = await Future.wait(eventi.map(aggiornaSchedaDaServer)); // i GET partono insieme
    await queryAllEventi(); // le schede nuove arrivano a schermo
    return [
      for (var i = 0; i < eventi.length; i++)
        if (cambiamenti[i].isNotEmpty)
          (idEvento: eventi[i].idEvento, titolo: eventi[i].titoloEvento, cambiamenti: cambiamenti[i]),
    ];
  }

  // CAMBIA — Partecipante: GET della scheda di un suo evento. Se il PR l'ha cambiata, la salva
  // e restituisce i cambiamenti da mostrare. Lista vuota se non è cambiato niente di importante,
  // se la scheda non c'è più (evento finito o annullato) o se manca la rete.
  Future<List<Cambiamento>> aggiornaSchedaDaServer(EventoModel evento) async {
    final scheda = await NtfyServer.leggiScheda(evento.argomentoNtfy);
    if (scheda == null || scheda['idUnivoco'] != evento.idEvento) return const [];

    final vecchia = evento.toMap();
    final nuova = EventoModel.fromMap(scheda).toMap();
    if (jsonEncode(vecchia) == jsonEncode(nuova)) return const []; // scheda uguale
    if (!await mioDatabase.scriviTabella(tableName: _tabella, data: nuova)) return const [];

    return [
      for (final MapEntry(key: campo, value: nome) in _campiAvviso.entries)
        if (vecchia[campo] != nuova[campo]) _cambiamento(campo, nome, vecchia[campo], nuova[campo]),
    ];
  }

  // NUOVO — Un cambiamento scritto per il partecipante, per esempio Orario di inizio: 22:30 → 23:00.
  // I testi del PR (avviso, informazioni sul privé) hanno solo la versione nuova.
  static Cambiamento _cambiamento(String campo, String nome, Object? prima, Object? dopo) {
    String leggibile(Object? valore) => switch (campo) {
          'dataInizio' || 'dataFine' => _data(valore as int),
          'donneGratis' => valore == 1 ? 'sì' : 'no',
          'prezzoBase' || 'prezzoTavolo' || 'prezzoPrive' => _prezzo(valore as double),
          _ => '$valore'.isEmpty ? '—' : '$valore',
        };
    final soloNuovo = campo == 'modificheEvento' || campo == 'informazioniPrive';
    return (campo: campo, nome: nome, prima: soloNuovo ? null : leggibile(prima), dopo: leggibile(dopo));
  }

  static String _data(int millisecondi) {
    final d = DateTime.fromMillisecondsSinceEpoch(millisecondi);
    String due(int n) => n.toString().padLeft(2, '0');
    return '${due(d.day)}/${due(d.month)}/${d.year}';
  }

  static String _prezzo(double euro) =>
      '${euro == euro.roundToDouble() ? euro.toInt() : euro.toStringAsFixed(2).replaceAll('.', ',')} €';

  // ─────────────────────────── Calcoli ───────────────────────────

  // Stesso calcolo del server: giorno di dataFine + orarioFine; se la data di fine è uguale
  // a quella di inizio e l'orario di fine è prima di quello di inizio (23:00 → 03:30),
  // la fine è il giorno dopo.
  int fineEvento(Map<String, dynamic> riga) {
    DateTime momento(Object? data, Object? orario, int orePred, int minutiPred) {
      final giorno = DateTime.fromMillisecondsSinceEpoch((data as num?)?.toInt() ?? 0);
      final parti = ((orario ?? '') as String).split(':');
      final ore = int.tryParse(parti.isNotEmpty ? parti[0] : '') ?? orePred;
      final minuti = int.tryParse(parti.length > 1 ? parti[1] : '') ?? minutiPred;
      return DateTime(giorno.year, giorno.month, giorno.day, ore, minuti);
    }

    final inizio = momento(riga['dataInizio'], riga['orarioInizio'], 0, 0);
    var fine = momento(riga['dataFine'], riga['orarioFine'], 23, 59);
    if (fine.isBefore(inizio) && riga['dataFine'] == riga['dataInizio']) {
      fine = fine.add(const Duration(days: 1));
    }
    return fine.millisecondsSinceEpoch;
  }
}



class EventiState extends Equatable {
  final List<EventoModel> listaEventi;
  final bool isLoading; 
  final EnumRuoliEventi cheRuolo;

  const EventiState({
    this.listaEventi = const [],
    this.isLoading = false,
    this.cheRuolo = EnumRuoliEventi.nonIdentificato
  });

  EventiState copyWith({
    List<EventoModel>? listaEventi,
    bool? isLoading,
    EnumRuoliEventi? cheRuolo
  }) {
    return EventiState(
      listaEventi: listaEventi ?? this.listaEventi,
      isLoading: isLoading ?? this.isLoading,
      cheRuolo: cheRuolo ?? this.cheRuolo
    );
  }

  @override
  List<Object?> get props => [listaEventi, isLoading, cheRuolo];
}




class EventoModel extends Equatable {

   final DateTime dataInizio;
   final DateTime dataFine;
   final int quanteDate;
   final String orarioInizio;
   final String orarioFine;
   final String luogoEvento;
   final int quantiOspitiMassimi;
   final String titoloEvento;
   final String descrizioneEvento;
   final String modificheEvento;
   final int indice;
   final bool convalidazione;
   final AddoIndice momento;
   final int idEvento;
   final int quantiTavoli;
   final double prezzoTavolo;
   final bool zonaPrive;
   final double prezzoPrive;
   final int quantiAlPrive;
   final String informazioniPrive;
   final double prezzoBase;
   final bool donneGratis;
   final String argomentoNtfy;
   final String chiavePubblica;
   final String chiavePrivata;
   final String whatsAppPr;
   final String codiceSegreto;
   final String cassettaPr;
   final String segretoCassettaPr;

        

   



    const EventoModel({
      required this.dataInizio,
      required this.dataFine,
      this.quanteDate = 0,
      this.orarioInizio = '10:30',
      this.orarioFine = '20:30',
      required this.luogoEvento,
      this.quantiOspitiMassimi = 0,
      required this.titoloEvento,
      this.descrizioneEvento = '',
      this.modificheEvento = '',
      this.indice = 0,
      this.convalidazione = false,
      this.momento = AddoIndice.neutro,
      this.idEvento = -1,
      this.quantiTavoli = 0,
      this.prezzoTavolo = 0,
      this.zonaPrive = false,
      this.prezzoPrive = 0,
      this.quantiAlPrive = 0,
      this.informazioniPrive = '',
      this.prezzoBase = 0,
      this.donneGratis = false,
      this.argomentoNtfy = '',
      this.chiavePubblica = '',
      this.chiavePrivata = '',
      this.whatsAppPr = '',
      this.codiceSegreto = '',
      this.cassettaPr = '',
      this.segretoCassettaPr = ''
     
      
    });





  EventoModel copyWith({
    DateTime? dataInizio,
    DateTime? dataFine,
    int? quanteDate,
    String? orarioInizio,
    String? orarioFine,
    String? luogoEvento,
    int? quantiOspitiMassimi,
    String? titoloEvento,
    String? descrizioneEvento,
    String? modificheEvento,
    int? indice,
    bool? convalidazione,
    AddoIndice? momento,
    int? idEvento,
    int? quantiTavoli,
    double? prezzoTavolo,
    bool? zonaPrive,
    double? prezzoPrive,
    int? quantiAlPrive,
    String? informazioniPrive,
    double? prezzoBase,
    bool? donneGratis,
    String? argomentoNtfy,
    String? chiavePubblica,
    String? chiavePrivata,
    String? whatsAppPr,
    String? codiceSegreto,
    String? cassettaPr,
    String? segretoCassettaPr
    
    

  }) {
    return EventoModel(
      dataInizio: dataInizio ?? this.dataInizio,
      dataFine: dataFine ?? this.dataFine,
      quanteDate: quanteDate ?? this.quanteDate,
      orarioInizio: orarioInizio ?? this.orarioInizio,
      orarioFine: orarioFine ?? this.orarioFine,
      luogoEvento: luogoEvento ?? this.luogoEvento,
      quantiOspitiMassimi: quantiOspitiMassimi ?? this.quantiOspitiMassimi,
      titoloEvento: titoloEvento ?? this.titoloEvento,
      descrizioneEvento: descrizioneEvento ?? this.descrizioneEvento,
      modificheEvento: modificheEvento ?? this.modificheEvento,
      indice: indice ?? this.indice,
      convalidazione: convalidazione ?? this.convalidazione,
      momento: momento ?? this.momento,
      idEvento: idEvento ?? this.idEvento,
      quantiTavoli: quantiTavoli ?? this.quantiTavoli,
      prezzoTavolo: prezzoTavolo ?? this.prezzoTavolo,
      zonaPrive: zonaPrive ?? this.zonaPrive,
      prezzoPrive: prezzoPrive ?? this.prezzoPrive,
      quantiAlPrive: quantiAlPrive ?? this.quantiAlPrive,
      informazioniPrive: informazioniPrive ?? this.informazioniPrive,
      prezzoBase: prezzoBase ?? this.prezzoBase,
      donneGratis: donneGratis ?? this.donneGratis,
      argomentoNtfy: argomentoNtfy ?? this.argomentoNtfy,
      chiavePubblica: chiavePubblica ?? this.chiavePubblica,
      chiavePrivata: chiavePrivata ?? this.chiavePrivata,
      whatsAppPr: whatsAppPr ?? this.whatsAppPr,
      codiceSegreto:codiceSegreto ?? this.codiceSegreto,
      cassettaPr:cassettaPr ?? this.cassettaPr,
      segretoCassettaPr: segretoCassettaPr ?? this.segretoCassettaPr
      
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'titoloEvento': titoloEvento,
      'descrizioneEvento': descrizioneEvento,
      'modificheEvento' : modificheEvento,
      'dataInizio': dataInizio.millisecondsSinceEpoch,
      'dataFine': dataFine.millisecondsSinceEpoch,
      'orarioInizio': orarioInizio,
      'orarioFine': orarioFine,
      'luogoEvento': luogoEvento,
      'quantiOspitiMassimi': quantiOspitiMassimi,
      'idUnivoco': idEvento,
      'quantiTavoli': quantiTavoli,
      'prezzoTavolo': prezzoTavolo,
      'zonaPrive': (zonaPrive) ? 1 : 0,
      'prezzoPrive': prezzoPrive,
      'quantiAlPrive': quantiAlPrive,
      'informazioniPrive': informazioniPrive,
      'prezzoBase' : prezzoBase,
      'donneGratis' : (donneGratis) ? 1 : 0,
      'argomentoNtfy' : argomentoNtfy,
      'chiavePubblica': chiavePubblica,
      'chiavePrivata': chiavePrivata,
      'whatsAppPr': whatsAppPr,
      'codiceSegreto': codiceSegreto,
      'cassettaPr': cassettaPr,
      'segretoCassettaPr': segretoCassettaPr
      
      

    };
  }




    factory EventoModel.fromMap(Map<String, dynamic> map) {
  return EventoModel(
    titoloEvento: map['titoloEvento'] as String? ?? '',
    descrizioneEvento: map['descrizioneEvento'] as String? ?? '',
    modificheEvento: map['modificheEvento'] as String? ?? '',
    dataInizio: DateTime.fromMillisecondsSinceEpoch(map['dataInizio'] as int? ?? 0),
    dataFine: DateTime.fromMillisecondsSinceEpoch(map['dataFine'] as int? ?? 0),
    orarioInizio: map['orarioInizio'] as String? ?? '10:30',
    orarioFine: map['orarioFine'] as String? ?? '20:30',
    luogoEvento: map['luogoEvento'] as String? ?? '',
    quantiOspitiMassimi: (map['quantiOspitiMassimi'] as num?)?.toInt() ?? 0,
    idEvento: map['idUnivoco'] as int? ?? -1,
    quantiTavoli: (map['quantiTavoli'] as num?)?.toInt() ?? 0,
    prezzoTavolo: (map['prezzoTavolo'] as num?)?.toDouble() ?? 0.0,
    prezzoPrive: (map['prezzoPrive'] as num?)?.toDouble() ?? 0.0,
    zonaPrive: map['zonaPrive'] == 1,
    quantiAlPrive: (map['quantiAlPrive'] as num?)?.toInt() ?? 0,
    informazioniPrive: map['informazioniPrive'] as String? ?? '',
    prezzoBase: (map['prezzoBase'] as num?)?.toDouble() ?? 0.0,
    donneGratis: 
    //map['donneGratis'] == 1,
    switch (map['donneGratis']) {
        1 => true,
        0 => false,
        _ => false, // Caso di default per null o valori inattesi
      },

    argomentoNtfy: map['argomentoNtfy'] as String? ?? '',
    chiavePubblica: map['chiavePubblica'] as String? ?? '',
    chiavePrivata: map['chiavePrivata'] as String? ?? '',
    whatsAppPr: map['whatsAppPr'] as String? ?? '',
    codiceSegreto: map['codiceSegreto'] as String? ?? '',
    cassettaPr: map['cassettaPr'] as String? ?? '',
    segretoCassettaPr: map['segretoCassettaPr'] as String? ?? ''


          

  );
}



  @override
  List<Object?> get props => [
    dataInizio,
    dataFine,
    quanteDate,
    orarioInizio,
    orarioFine,
    luogoEvento,
    quantiOspitiMassimi,
    titoloEvento,
    descrizioneEvento,
    modificheEvento,
    indice,
    convalidazione, 
    momento,
    idEvento,
    quantiTavoli,
    prezzoTavolo,
    zonaPrive,
    quantiAlPrive,
    prezzoPrive,
    informazioniPrive,
    prezzoBase,
    donneGratis,
    argomentoNtfy,
    chiavePubblica,
    chiavePrivata,
    whatsAppPr,
    codiceSegreto,
    cassettaPr,
    segretoCassettaPr
  ];
 } 
