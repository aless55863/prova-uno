

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reserve_bot_web/enum_tutti.dart';



class MomentaneiCubitSimulazione extends Cubit<MomentaneiSimulazioneState> {
 
  

   MomentaneiCubitSimulazione(super.initialState);

  static final MomentaneiSimulazioneState statoIniziale =
      MomentaneiSimulazioneState(dataFine: DateTime(0), dataInizio: DateTime(0),
  );

     static final MomentaneiCubitSimulazione _instance = MomentaneiCubitSimulazione(statoIniziale);

  static MomentaneiCubitSimulazione get instanza => _instance;

  
//*********************************************************************************** */

  void svuotaCubit(){
        emit(statoIniziale);
      }

//************************************************************************************** */


     Future<MomentaneiSimulazioneState> updateEventiBotProprita({
   
     DateTime? dataInizio,
     DateTime? dataFine,
     String? cellulare,
     String? social,
     String? dataDellaChat,

    String? idEvento,
    String? idUtente,
    String? sequenza,
    String? nome,
    int? quantiOspitiMassimi,
    int? quantiOspitiPortati,
    String? titoloEvento,
    String? orarioInizio,
    String? orarioFine,
    String? luogoEvento,
    String? modificheEvento,
    String? descrizione,
    int? quantiEventi,
    String? domandaPrecedente,
    int? quantiTavoli,
    int? tavoliPrenotati,
    bool? zonaPrive,
    double? prezzoPrive,
    double? prezzoBase,
    bool? donneGratis,
    double? prezzoTavolo,
    int? quantiAlPrive,
    String? informazioniPrive,
    String? baseOprive,
    Esci? esci

  }) async {
    
       MomentaneiSimulazioneState myState = state;

    final nuovoRecord = myState.copyWith(
      idEvento: idEvento,
      idUtente: idUtente,
      sequenza: sequenza,
      nome: nome,
      cellulare: cellulare,
      social: social,
      quantiOspitiMassimi: quantiOspitiMassimi,
      quantiOspitiPortati: quantiOspitiPortati,
      titoloEvento: titoloEvento,
      dataInizio: dataInizio,
      dataFine: dataFine,
      orarioInizio: orarioInizio,
      orarioFine: orarioFine,
      luogoEvento: luogoEvento,
      descrizione: descrizione,
      modificheEvento: modificheEvento,
      dataDellaChat: dataDellaChat,
      quantiEventi: quantiEventi,
      domandaPrecedente: domandaPrecedente,
      quantiTavoli: quantiTavoli,
      tavoliPrenotati: tavoliPrenotati,
      zonaPrive: zonaPrive,
      prezzoPrive: prezzoPrive,
      prezzoBase: prezzoBase,
      donneGratis: donneGratis,
      prezzoTavolo: prezzoTavolo,
      informazioniPrive: informazioniPrive,
      quantiAlPrive: quantiAlPrive,
      baseOprive: baseOprive,
      esci: esci
      
    );

        emit(nuovoRecord);

    return nuovoRecord;
  }




}

class MomentaneiSimulazioneState extends Equatable{

  final String idEvento;
  final String idUtente;
  final String sequenza;
  final String nome;
  final String cellulare;
  
  final int quantiOspitiMassimi;
  final int quantiOspitiPortati;
  final String titoloEvento;
  final String descrizione;
  final DateTime dataInizio;
  final DateTime dataFine;
  final String orarioInizio;
  final String orarioFine;
  final String luogoEvento;
  final String modificheEvento;
  final String dataDellaChat;
  final int quantiEventi;
  final String domandaPrecedente;

  final int quantiAlPrive;
  final String informazioniPrive;
  final double prezzoTavolo;

  final int quantiTavoli;
  final int tavoliPrenotati;
  final bool zonaPrive;
  final double prezzoPrive;
  final double prezzoBase;
  final bool donneGratis;
  final String baseOprive;
  final Esci esci;


    const MomentaneiSimulazioneState({
    this.sequenza = '',
    this.idEvento = '',

    this.idUtente = '',
    this.nome = '',
    this.cellulare = '',
    this.quantiOspitiMassimi = -1,
    this.quantiOspitiPortati = 0,
    this.titoloEvento = '',
    this.descrizione = '',
    required this.dataInizio,
    required this.dataFine,
    this.orarioInizio = '',
    this.orarioFine = '',
    this.luogoEvento = '',
    this.modificheEvento = '',
    this.dataDellaChat = '',
    this.quantiEventi = -1,
    this.domandaPrecedente = '',
    this.quantiTavoli = 0,
    this.tavoliPrenotati = 0,
    this.zonaPrive = false,
    this.prezzoPrive = 0.0,
    this.prezzoBase = 0.0,
    this.donneGratis = false,
    this.prezzoTavolo = 0,
    this.quantiAlPrive = 0,
    this.informazioniPrive = '',
    this.baseOprive = '',
    this.esci = Esci.no
  });


  
  MomentaneiSimulazioneState copyWith({
    String? idEvento,
    String? idUtente,
    String? sequenza,
    String? nome,
    String? cellulare,
    String? social,
    int? quantiOspitiMassimi,
    int? quantiOspitiPortati,
    String? titoloEvento,
    String? descrizione,
    DateTime? dataInizio,
    DateTime? dataFine,
    String? orarioInizio,
    String? orarioFine,
    String? luogoEvento,
    String? modificheEvento,
    String? dataDellaChat,
    int? quantiEventi,
    String? domandaPrecedente,
    int? quantiTavoli,
    int? tavoliPrenotati,
    bool? zonaPrive,
    double? prezzoPrive,
    double? prezzoBase,
    bool? donneGratis,
    double? prezzoTavolo,
    int? quantiAlPrive,
    String? informazioniPrive,
    String? baseOprive,
    Esci? esci
  }) {
    return MomentaneiSimulazioneState(
      idEvento: idEvento ?? this.idEvento,
      idUtente: idUtente ?? this.idUtente,
      sequenza: sequenza ?? this.sequenza,
      nome: nome ?? this.nome,
      cellulare: cellulare ?? this.cellulare,
      quantiOspitiMassimi: quantiOspitiMassimi ?? this.quantiOspitiMassimi,
      quantiOspitiPortati: quantiOspitiPortati ?? this.quantiOspitiPortati,
      titoloEvento: titoloEvento ?? this.titoloEvento,
      descrizione: descrizione ?? this.descrizione,
      dataInizio: dataInizio ?? this.dataInizio,
      dataFine: dataFine ?? this.dataFine,
      orarioInizio: orarioInizio ?? this.orarioInizio,
      orarioFine: orarioFine ?? this.orarioFine,
      luogoEvento: luogoEvento ?? this.luogoEvento,
      modificheEvento: modificheEvento ?? this.modificheEvento,
      dataDellaChat: dataDellaChat ?? this.dataDellaChat,
      quantiEventi: quantiEventi ?? this.quantiEventi,
      domandaPrecedente: domandaPrecedente ?? this.domandaPrecedente,
      quantiTavoli: quantiTavoli ?? this.quantiTavoli,
      tavoliPrenotati: tavoliPrenotati ?? this.tavoliPrenotati,
      zonaPrive: zonaPrive ?? this.zonaPrive,
      prezzoPrive: prezzoPrive ?? this.prezzoPrive,
      prezzoBase: prezzoBase ?? this.prezzoBase,
      donneGratis: donneGratis ?? this.donneGratis,
      quantiAlPrive: quantiAlPrive ?? this.quantiAlPrive,
      informazioniPrive: informazioniPrive ?? this.informazioniPrive,
      prezzoTavolo: prezzoTavolo ?? this.prezzoTavolo,
      baseOprive: baseOprive ?? this.baseOprive,
      esci: esci ?? this.esci
    );
  }




  @override
  List<Object?> get props => [
        idEvento,
        idUtente,
        sequenza,
        nome,
        cellulare,
        quantiOspitiMassimi,
        quantiOspitiPortati,
        titoloEvento,
        descrizione,
        dataInizio,
        dataFine,
        orarioInizio,
        orarioFine,
        luogoEvento,
        modificheEvento,
        dataDellaChat,
        quantiEventi,
        domandaPrecedente,
        quantiTavoli,
        tavoliPrenotati,
        zonaPrive,
        prezzoPrive,
        prezzoBase,
        donneGratis,
        quantiAlPrive,
        informazioniPrive,
        prezzoTavolo,
        baseOprive,
        esci

      ];

  
  
  
  
  
  
  






}