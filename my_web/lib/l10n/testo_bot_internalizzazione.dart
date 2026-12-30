


import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';

class TestoBotInternalizzazione {


  static late AppLocalizations _loc;

//final currentLocale = Localizations.localeOf(context);
//final currencyFormat = NumberFormat.simpleCurrency(locale: currentLocale.toString());
//final currencySymbol = currencyFormat.currencySymbol;
  
  static void initialize(AppLocalizations translations) {
    _loc = translations;
  }

   static String cheCategoriaFunzione(String cheNegozio){

   String categoria = '';

     if(cheNegozio == 'perUsoPersonale'){

      categoria = _loc.cartaUsoPersonale;

     }else if(cheNegozio == 'perProfessionisti'){
      categoria = _loc.cartaProffessionisti;
     }else  if(cheNegozio == 'perEventiPubblici'){
      categoria = _loc.cartaEventi;
     }else if(cheNegozio == 'perNegozi'){
      categoria = _loc.cartaNegozi;
     }
     
    return categoria; 
  }


static String get ciao => _loc.ciao;

static String get dalle         => _loc.dalle;
static String get alle         => _loc.alle;
static String get problemaNonPrevisto  => _loc.problemaNonPrevisto;
static String get errore         => _loc.errore;
static String get primoMessaggio => _loc.primoMessaggio;
static String get primoMessaggioEventi => _loc.primoMessaggioEventi;
static String get cheCategoria   => _loc.cheCategoria;
static String get primoMenu      => _loc.primoMenu;
static String get primoMenuEvento => _loc.primoMenuEvento;
static String get descrizioneEvento => _loc.descrizioneEvento;
static String get digitaScelta   => _loc.digitaScelta;
static String get dammiNome      => _loc.dammiNome;
static String get menuIniziale   => _loc.menuIniziale;
static String get esciDallaChat  => _loc.esciDallaChat;
static String get esciDallaChatEvento  => _loc.esciDallaChatEvento;
static String get piuDate        => _loc.piuDate;
static String get tornaIndietro  => _loc.tornaIndietro;
static String get nessunaCita    => _loc.nessunaCita;
static String get giaPrenotato        => _loc.giaPrenotato;
static String get digitaNumeroperDate => _loc.digitaNumeroperDate;
static String get saluto        => _loc.saluto;
static String get digitaDa1A    => _loc.digitaDa1A;
static String get senzaLettere  => _loc.senzaLettere;
static String get aNomeDi               => _loc.aNomeDi;
static String get per                   => _loc.per;
static String get alleOre               => _loc.alleOre;
static String get perCancellareCita     => _loc.perCancellareCita;
static String get digita                => _loc.digita;
static String get eStatoCancellatoCita  => _loc.eStatoCancellatoCita;
static String get linea                 => _loc.linea;
static String get citasRimasti          => _loc.citasRimasti;
static String get noCitas               => _loc.noCitas;
static String get nienteEventi => _loc.nienteEventi;

//static String agendamento()=> _loc.agendamento(PropritaMomentanei.specialita, PropritaMomentanei.dataScelta, PropritaMomentanei.orarioScelto, PropritaMomentanei.nomeAppuntamento);
//static String digitiNumeroPerOrari()=> _loc.digitiNumeroPerOrari(PropritaMomentanei.dataScelta);
//static String digitaPerFascieOrarie() => _loc.digitaPerFascieOrarie(PropritaMomentanei.specialita, PropritaMomentanei.dataScelta);
//static String orariTuttiPrenotati() => _loc.orariTuttiPrenotati(PropritaMomentanei.dataScelta);
//static String digitaNomeCita() => _loc.digitaNomeCita(PropritaMomentanei.specialita, PropritaMomentanei.dataScelta, PropritaMomentanei.orarioScelto);



//*************************     eventi    ******************* */
//
static String get durataEvento => _loc.durataEvento;
static String get giorni => _loc.giorni;
static String get perEvento => _loc.perEvento;
static String get sceltoEvento => _loc.sceltoEvento;
static String get situatoIn => _loc.situatoIn;
static String get dataEventoe => _loc.dataEventoe;
static String get dalleore => _loc.dalleore;
static String get terminaInData => _loc.terminaInData;
static String get quantiOspitiEvento => _loc.quantiOspitiEvento;
static String get partecipazioneSingola => _loc.partecipazioneSingola;
static String get seItuoiConoscenti => _loc.seItuoiConoscenti;
static String get numeroIllimitatoPersone => _loc.numeroIllimitatoPersone;
static String get piudiUnEvento => _loc.piudiUnEvento;
static String get eventiConDescrizioni => _loc.eventiConDescrizioni;
static String get evento => _loc.evento;
static String get descrizioneAggiuntiva => _loc.descrizioneAggiuntiva;
static String get noDescrizione => _loc.noDescrizione;
static String get noPartecipazioni => _loc.noPartecipazioni;
static String get noAltrePartecipazioni => _loc.noAltrePartecipazioni;
static String get controllaModificheEvento => _loc.controllaModificheEvento;
static String get noModificheEvento => _loc.noModificheEvento;
static String get modificheSono => _loc.modificheSono;
static String get menuModificheEvento => _loc.menuModificheEvento;
static String get quindi => _loc.quindi;
static String get inseritoNellaLista => _loc.inseritoNellaLista;
static String get potraiDisdire => _loc.potraiDisdire;
static String get eventoGiaPresente => _loc.eventoGiaPresente;
static String get limiteNomeCaratteri => _loc.limiteNomeCaratteri;
static String get personeMassimoConsentito => _loc.personeMassimoConsentito;
static String get inseritoIlNumero => _loc.inseritoIlNumero;
static String get ritentaADigitare => _loc.ritentaADigitare;
static String get parteciperaiConAltre => _loc.parteciperaiConAltre;
static String get personeSolo => _loc.personeSolo;
static String get personaSolo => _loc.personaSolo;
static String get adessoDigitaNome => _loc.adessoDigitaNome;
static String get eventiDisponibili => _loc.eventiDisponibili;
static String get altrePartecipazioni => _loc.altrePartecipazioni;
static String get tuaPartecipazione => _loc.tuaPartecipazione;
static String get tuePartecipazioni => _loc.tuePartecipazioni;
static String get perCancellare => _loc.perCancellare;
static String get scrivereIlNumero => _loc.scrivereIlNumero;
static String get parteciperaiEvento => _loc.parteciperaiEvento;
static String get cancellarePartecipazione => _loc.cancellarePartecipazione;
static String get stataCancellataPartecipazione => _loc.stataCancellataPartecipazione;
static String get partecipazioniAiNostriEventi => _loc.partecipazioniAiNostriEventi;
static String get mostraCodiceUtente => _loc.mostraCodiceUtente;
static String get ore => _loc.ore;
static String get tavolo => _loc.tavoloSolo;
static String get tavoli => _loc.tavoliSolo;
static String get digitaNumeroDa => _loc.digitaNumeroDa;



static String get haiSceltoPrive => _loc.haiSceltoPrive;
static String get informazioniSolo => _loc.informazioniSolo;
static String get haiSceltoStandard => _loc.haiSceltoStandard;
static String get nonPrenotatoTavoli => _loc.nonPrenotatoTavoli;
static String get abbiamoInserito => _loc.abbiamoInserito;
static String get haiPrenotato => _loc.haiPrenotato;
static String get costoPerTavolo => _loc.costoPerTavolo;
static String get donneGratis => _loc.donneGratis;
static String get informatoAccompagnato => _loc.informatoAccompagnato;
static String get ingressoStandard=> _loc.ingressoStandard;
static String get areaPrive=> _loc.areaPrive;

static String get tavoliDisponibiliSolo => _loc.tavoliDisponibili;
static String get qualleIngresoAccedere => _loc.qualleIngresoAccedere;
static String get costoSolo=> _loc.costoSolo;
static String get quantiTavoliPista=> _loc.quantiTavoliPista;
static String get testoDisponibiliSolo => _loc.testoDisponibiliSolo;

static String get testoQualleIngreso=> _loc.testoQualleIngreso;
static String get tavoliMassimiDisponibili => _loc.tavoliMassimiDisponibili;
static String get testoHaiInserito=> _loc.testoHaiInserito;
static String get testoRitentaDigitareSolo => _loc.testoRitentaDigitareSolo;

static String get prezzoStandard=> _loc.prezzoStandard;



}


