



import 'package:intl/intl.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/l10n/testo_bot_internalizzazione.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/bot.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/finzioni_utili.dart';


  
  
 Future<void> eventiSequenzaRegistrazione2(EventEntrataDue event, MomentaneiSimulazioneState recordMomentanei,
                                             List<EventoModel> allEventi )async{
           
                      final result = await FunzioniUtili.testoUtentePoZ(event, recordMomentanei, allEventi);

                  if(int.tryParse(event.testoUtente) != null &&  !result ) {
                
                               FunzioniUtili.errori(event);

          }else if(int.tryParse(event.testoUtente) == null &&  !result) {

               await _aggiungiPartecipante(event, recordMomentanei);

          }
   }


//**************************************************************************************** */



    
        Future<void> _aggiungiPartecipante(EventEntrataDue event, MomentaneiSimulazioneState recordAlfonsina)async{
 
 
final nomePartecipante = event.testoUtente.trim() ;
 


     if(nomePartecipante.length > 3 && nomePartecipante.length < 21){

        

      final controllo = await PartecipantiEventiCubitUi.instanza.queryPartecipantiEvento( 
            recordAlfonsina.idEvento, ConEmit.no);

        String idUnivocoUtente = 'variabile non cambiata' ;

           if(controllo.isEmpty || event.prOPartecipante == PrOpartecipante.pr){
             idUnivocoUtente = FunzioniUtili.generaIdaCaratteri6();
           }else if(controllo.isNotEmpty && event.prOPartecipante == PrOpartecipante.partecipante){
             idUnivocoUtente = controllo.first.idUtente;
           }

     
      


        final nome = nomePartecipante;
        final idUtente = idUnivocoUtente;
        
        final idEvento = recordAlfonsina.idEvento;
        final quantiOspitiMassimi = recordAlfonsina.quantiOspitiMassimi;
         final quantiOspitiPortati = recordAlfonsina.quantiOspitiPortati; 
        
        
         final cellulare = recordAlfonsina.cellulare;    
         final titoloEvento = recordAlfonsina.titoloEvento;
         final dataInizio = recordAlfonsina.dataInizio;
         final dataFine = recordAlfonsina.dataFine;
         final orarioInizio = recordAlfonsina.orarioInizio;
         final orarioFine = recordAlfonsina.orarioFine;
         final luogoEvento = recordAlfonsina.luogoEvento;


         final donneGratis = recordAlfonsina.donneGratis;
         final prezzoBigliettoBase = recordAlfonsina.prezzoBase;
         final prezzoPrive = recordAlfonsina.prezzoPrive;
         final zonaPrive = recordAlfonsina.zonaPrive;
         final informazioniPrive = recordAlfonsina.informazioniPrive;
         
         final quantiTavoliRimasti = recordAlfonsina.quantiTavoli;
         final totaleOspotiPrive = recordAlfonsina.quantiAlPrive;
         final quantiTavoliprenotati = recordAlfonsina.tavoliPrenotati;
         final prezzoTavolo = recordAlfonsina.prezzoTavolo;                              
         final zonaBaseOPrive = recordAlfonsina.baseOprive;
         final quantiOspitiMassimiStandard = recordAlfonsina.quantiOspitiMassimi;
                               
 
    
    final  testoDataInizio = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(dataInizio);
     final testoDataFine = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(dataFine);     
       
   final insertPartecipante =    PartecipantiModelEventiUi(
        nome: nomePartecipante,
        
        idUtente: idUtente, 
        idEvento: idEvento,
        quantiOspitiMassimi: quantiOspitiMassimi,
        cellulare: cellulare,
        titoloEvento: titoloEvento,
        dataInizio: dataInizio,
        dataFine: dataFine,
        orarioInizio: orarioInizio,
        orarioFine: orarioFine,
        luogoEvento: luogoEvento,
        donneGratis: donneGratis,
        prezzoBase: prezzoBigliettoBase,
        prezzoPrive: prezzoPrive,
        zonaPrive: zonaPrive,
        quantiTavoli: quantiTavoliRimasti,
        quantiOspitiPortati: quantiOspitiPortati,
       
        tavoliPrenotati: quantiTavoliprenotati,
        baseOprive: zonaBaseOPrive
        


        );
        
     
     

        //!  da fare  solo per l' app  ->  aggiornare la scheda evento  del pr per modificare i campi numero dei tavoli disponibili e quante persone entreranno dall' Area Vip 

 
         final durataGiorni = FunzioniUtili.oreOgiorniRegistrazioni(
        orarioInizio: orarioInizio, orarioFine: orarioFine, dataInizio: dataInizio, dataFine: dataFine);



      String testo = '';    
      testo += "\u200D\n ✅​  $nome, ${TestoBotInternalizzazione.inseritoNellaLista} «$titoloEvento»,  ${TestoBotInternalizzazione.situatoIn} $luogoEvento.\n${TestoBotInternalizzazione.dataEventoe} $testoDataInizio ${TestoBotInternalizzazione.dalleore} $orarioInizio, ${TestoBotInternalizzazione.terminaInData} $testoDataFine ${TestoBotInternalizzazione.alleOre} $orarioFine.\n$durataGiorni.\n";
      


      String dettagliIngressoEdExtra = '';

      final tavolo =  (quantiTavoliprenotati > 1) ? TestoBotInternalizzazione.tavoli : TestoBotInternalizzazione.tavolo ;
      final persona = (quantiOspitiPortati > 1) ? TestoBotInternalizzazione.personeSolo : TestoBotInternalizzazione.personaSolo ;
     String sceltoPrive = "\n${TestoBotInternalizzazione.haiSceltoPrive} ${event.simboloValuta} ${prezzoPrive.toStringAsFixed(2)}, ${TestoBotInternalizzazione.informazioniSolo} :  ";
      sceltoPrive += (informazioniPrive == '') ? TestoBotInternalizzazione.noDescrizione : "$informazioniPrive .";
     //$informazioniPrive .
     String sceltoStandard = "\n${TestoBotInternalizzazione.haiSceltoStandard} ${event.simboloValuta} ${prezzoBigliettoBase.toStringAsFixed(2)}";
     String tavoliZero = "\n${TestoBotInternalizzazione.nonPrenotatoTavoli}. ";
     String quantiTavoli = "\n${TestoBotInternalizzazione.haiPrenotato} $quantiTavoliprenotati $tavolo, ${TestoBotInternalizzazione.costoPerTavolo} ${event.simboloValuta} $prezzoTavolo  ";
     
    

     if(zonaBaseOPrive == "Area Privé"){
       dettagliIngressoEdExtra += sceltoPrive;
     }else{
      dettagliIngressoEdExtra += sceltoStandard;

       if (donneGratis) {
        dettagliIngressoEdExtra += "\n✨(${TestoBotInternalizzazione.donneGratis})";
      }
    
   
       if(quantiTavoliprenotati > 0){
    dettagliIngressoEdExtra += quantiTavoli;
    }else{
      dettagliIngressoEdExtra += tavoliZero;
    }
       
        if(quantiOspitiPortati > 0){
      dettagliIngressoEdExtra += "\n ${TestoBotInternalizzazione.informatoAccompagnato}  $quantiOspitiPortati $persona \n";
      }else if(quantiOspitiMassimiStandard == 0){
        dettagliIngressoEdExtra += " ${TestoBotInternalizzazione.partecipazioneSingola}";
       }else{
       dettagliIngressoEdExtra += " ${TestoBotInternalizzazione.numeroIllimitatoPersone}";
       }

     }
      


       if (dettagliIngressoEdExtra.isNotEmpty) {
      testo += dettagliIngressoEdExtra;
    }

  
       testo += " ${TestoBotInternalizzazione.potraiDisdire}\n\n ${TestoBotInternalizzazione.mostraCodiceUtente}  ➡️​  $idUtente 👈​ \n\n";
      testo += "${TestoBotInternalizzazione.menuIniziale}${TestoBotInternalizzazione.esciDallaChat}";
   

//************************************************************************************ */

    

       event.send(testo);
       
       await PartecipantiEventiCubitUi.instanza.salvaPrenotazione(insertPartecipante); 


        

     }else{
       String lunghezzaNome = TestoBotInternalizzazione.limiteNomeCaratteri;
      event.send(lunghezzaNome);
   
   
   }

     }





