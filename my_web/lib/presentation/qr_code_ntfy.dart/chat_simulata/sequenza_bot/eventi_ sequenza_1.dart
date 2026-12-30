
import 'package:intl/intl.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';




       Future<void> eventiSequenzaUno(
                   EventEntrataDue event,  MomentaneiSimulazioneState recordAlfonsina,
                    List<EventoModel> allEventi
                   )async{

                     await primaFunzione(
                         event: event, recordMomentanei: recordAlfonsina, allEventi: allEventi);                   
                 
            }

     //******************************************************************************* */

        Future<void> primaFunzione({
   required EventEntrataDue event, required MomentaneiSimulazioneState recordMomentanei, 
   required List<EventoModel> allEventi,
   
    })async{

    //final locale = AppLocalizations.of(context);
    final simboloValuta = event.simboloValuta;
    final quanti = allEventi.length;
    String dataInizio = ''; 
    String dataFine = '';
    String testoUno = '';
    String testoDue = '';
    String testoTre = '';
  
       if(quanti == 0){
         testoUno += TestoBotInternalizzazione.nienteEventi;
          testoUno += "\n\n${TestoBotInternalizzazione.esciDallaChat}";
          await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(sequenza: 'senzaEventi' );
         

       }else if(quanti == 1){

    
      final eventoSelezionato = allEventi.first;  

       dataInizio = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(allEventi.first.dataInizio);
       dataFine = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(allEventi.first.dataFine);

          final durataGiorni = FunzioniUtili.oreOgiorni(allEventi: allEventi, indice: 0);

      
                                                                                                                                                                                                                                                                                       
    testoUno +=    TestoBotInternalizzazione.perEvento ;                                                                                                                                          
    testoUno += "   «${eventoSelezionato.titoloEvento}», ${TestoBotInternalizzazione.situatoIn} ${eventoSelezionato.luogoEvento}, ${TestoBotInternalizzazione.dataEventoe} $dataInizio ${TestoBotInternalizzazione.dalleore} ${eventoSelezionato.orarioInizio}, ${TestoBotInternalizzazione.terminaInData} $dataFine ${TestoBotInternalizzazione.alleOre} ${eventoSelezionato.orarioFine}.\n$durataGiorni" ;

     event.send(testoUno);

    String dettagliIngressoEdExtra = '';

    if (eventoSelezionato.prezzoBase > 0) {
      dettagliIngressoEdExtra += "\n✅  ${TestoBotInternalizzazione.ingressoStandard}: $simboloValuta ${eventoSelezionato.prezzoBase.toStringAsFixed(2)}";
      if (eventoSelezionato.donneGratis) {
        dettagliIngressoEdExtra += " \n✨(${TestoBotInternalizzazione.donneGratis})";
      }
    } 


    if (eventoSelezionato.zonaPrive) {
      dettagliIngressoEdExtra += "\n◉  ${TestoBotInternalizzazione.areaPrive}";
      if (eventoSelezionato.prezzoPrive > 0) {
        dettagliIngressoEdExtra += "  $simboloValuta ${eventoSelezionato.prezzoPrive.toStringAsFixed(2)}";
      }
       if (eventoSelezionato.informazioniPrive.isNotEmpty) {
        dettagliIngressoEdExtra += "\n◉  ${TestoBotInternalizzazione.informazioniSolo} ${TestoBotInternalizzazione.areaPrive}:     ${    eventoSelezionato.informazioniPrive}";
      }else if(eventoSelezionato.informazioniPrive.isEmpty){
  dettagliIngressoEdExtra += "\n◉  ${TestoBotInternalizzazione.informazioniSolo} ${TestoBotInternalizzazione.areaPrive}:     ${    TestoBotInternalizzazione.noDescrizione}";
      }
    }



      

    if (eventoSelezionato.quantiTavoli > 0) {
      dettagliIngressoEdExtra += "\n◉  ${TestoBotInternalizzazione.tavoliDisponibiliSolo}:     ${    eventoSelezionato.quantiTavoli} ${TestoBotInternalizzazione.tavoli}";
      dettagliIngressoEdExtra += "\n◉  ${TestoBotInternalizzazione.prezzoStandard} ${TestoBotInternalizzazione.tavolo} (${TestoBotInternalizzazione.ingressoStandard}):   $simboloValuta ${    eventoSelezionato.prezzoTavolo}";
    }

    if (dettagliIngressoEdExtra.isNotEmpty) {
      testoDue += "\n$dettagliIngressoEdExtra";
       event.send(testoDue);
    }


      // --- LOGICA GERARCHICA (Tavoli > Ospiti > Nome) & UNIFICAZIONE DB ---
    String prossimaSequenza = '';
    String testoDomanda = '';
    final int ospitiMassimi = eventoSelezionato.quantiOspitiMassimi;
    final int ospitiPortati = recordMomentanei.quantiOspitiPortati;

    // PRIORITÀ 1: Tavoli
    
    if(eventoSelezionato.zonaPrive){
        prossimaSequenza = 'PrezzoBaseOprive';
      testoDomanda = "\n\n❓${TestoBotInternalizzazione.qualleIngresoAccedere}  \n 1. 👈 standard (${TestoBotInternalizzazione.costoSolo}:  $simboloValuta ${eventoSelezionato.prezzoBase}) \n 2. 👈  ${TestoBotInternalizzazione.areaPrive} (${TestoBotInternalizzazione.costoSolo}:   $simboloValuta ${eventoSelezionato.prezzoPrive} )";
    
    }else if (eventoSelezionato.quantiTavoli > 0) {
      prossimaSequenza = 'quantiTavoli';
      testoDomanda = "\n\n❓ ${TestoBotInternalizzazione.quantiTavoliPista}  (${TestoBotInternalizzazione.testoDisponibiliSolo}:   ${eventoSelezionato.quantiTavoli})";
        testoDomanda += "\n\n${TestoBotInternalizzazione.digitaNumeroDa} ${eventoSelezionato.quantiTavoli}";
   
   
    }else if(ospitiMassimi > 0){
       prossimaSequenza = 'quantiOspiti';
          testoDomanda = "\n\n${TestoBotInternalizzazione.quantiOspitiEvento} $ospitiMassimi ${TestoBotInternalizzazione.personeSolo}. \n\n ${TestoBotInternalizzazione.digitaNumeroDa} $ospitiMassimi";
  

        }else{
      prossimaSequenza = 'registrazioniEvento';
      final testoNumero = (ospitiMassimi == 0)
          ? "${TestoBotInternalizzazione.partecipazioneSingola}\n${TestoBotInternalizzazione.seItuoiConoscenti}"
          : TestoBotInternalizzazione.numeroIllimitatoPersone;
      testoDomanda = "\n$testoNumero\n\n​❗${TestoBotInternalizzazione.adessoDigitaNome} ​👈​";

          await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(
      baseOprive: "Area standard"
        );
    
    }


    testoTre += testoDomanda;
    testoTre += "\n\n${TestoBotInternalizzazione.esciDallaChat}";

     event.send(testoTre);

  
    await MomentaneiCubitSimulazione.instanza.updateEventiBotProprita(
      
      idEvento: eventoSelezionato.idEvento.toString(),
      
      sequenza: prossimaSequenza,
      quantiOspitiMassimi: ospitiMassimi,
      
      titoloEvento: eventoSelezionato.titoloEvento,
      dataInizio: eventoSelezionato.dataInizio,
      dataFine: eventoSelezionato.dataFine,
      orarioInizio: eventoSelezionato.orarioInizio,
      orarioFine: eventoSelezionato.orarioFine,
      luogoEvento: eventoSelezionato.luogoEvento,
      modificheEvento: eventoSelezionato.modificheEvento,
      descrizione: eventoSelezionato.descrizioneEvento,
     
      zonaPrive: eventoSelezionato.zonaPrive,
      prezzoPrive: eventoSelezionato.prezzoPrive,
      informazioniPrive: eventoSelezionato.informazioniPrive,
      quantiAlPrive: eventoSelezionato.quantiAlPrive,
      prezzoBase: eventoSelezionato.prezzoBase,
      donneGratis: eventoSelezionato.donneGratis,
      domandaPrecedente: testoDomanda,

     quantiTavoli: eventoSelezionato.quantiTavoli,
     quantiOspitiPortati: ospitiPortati,
     prezzoTavolo: eventoSelezionato.prezzoTavolo

    );

  
  }

   // event.send(testoUno);


    
   }




  
