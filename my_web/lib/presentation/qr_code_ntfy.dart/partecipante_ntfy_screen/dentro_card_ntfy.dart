

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/l10n/formatta_date_cubit_bot.dart';
import 'package:reserve_bot_web/presentation/bottom_navigation_bar.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/page_ui_chat_simulata.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/avviso.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/partecipante_scannerizza_qr_code.dart';
import 'dart:js_interop';


@JS('open')
external JSAny? _apriFinestra(String indirizzo, String destinazione);


class DentroCardNtfy extends StatelessWidget {

 static String name = "/dentroCardNtfy";

final EventoModel evento;
final PartecipantiModelEventiUi partecipante;

  const DentroCardNtfy({
   super.key,
   required this.evento,
   required this.partecipante
  });

  @override
  Widget build(BuildContext context) {

    
      final simboloValuta = FormattaDateCubitBot.valuta;
     final theme = Theme.of(context).textTheme;


                               
            final  testoDataInizio = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(evento.dataInizio);
     final testoDataFine = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(evento.dataFine); 
       
      final locale = AppLocalizations.of(context)!;

         final durataGiorni =  _oreOgiorni(
          context: context, lingua: locale, 
        orarioInizio: evento.orarioInizio, orarioFine: evento.orarioFine, dataInizio: evento.dataInizio, dataFine: evento.dataFine);

      

    
      String dettagli = '';
        String dettagli2 = "" ;

      final tavolo =  (partecipante.tavoliPrenotati > 1) ? locale.tavoli : locale.tavoloSolo ;
      final persona = (partecipante.quantiOspitiPortati > 1) ? locale.personeSolo : locale.personaSolo ;
     String sceltoPrive = "${locale.haiSceltoPrive} $simboloValuta${evento.prezzoPrive.toStringAsFixed(2)}, ${locale.informazioniSolo} :  ";
      sceltoPrive += (evento.informazioniPrive == '') ? locale.noDescrizione : "${evento.informazioniPrive} .";
     //$informazioniPrive .
     String sceltoStandard = "${locale.haiSceltoStandard} $simboloValuta${evento.prezzoBase.toStringAsFixed(2)}";
     String tavoliZero = "${locale.nonPrenotatoTavoli}. ";
     String quantiTavoli = "${locale.haiPrenotato} ${partecipante.tavoliPrenotati} $tavolo, ${locale.costoPerTavolo} $simboloValuta${evento.prezzoTavolo}  ";
     
    

     if(partecipante.baseOprive == "Area Privé"){
       dettagli += sceltoPrive;
     }else{
      dettagli += sceltoStandard;

       if (evento.donneGratis) {
        dettagli += "\n✨${locale.donneGratis}\n";
      }
    
    
       if(partecipante.tavoliPrenotati > 0){
    dettagli += quantiTavoli;
    }else{
      dettagli += tavoliZero;
    }
    // }
       

     

        if(partecipante.quantiOspitiPortati > 0){
      dettagli2 += "${locale.informatoAccompagnato}  ${partecipante.quantiOspitiPortati} $persona";
      }else if(evento.quantiOspitiMassimi == 0){
        dettagli2 += " ${locale.partecipazioneSingola}";
       }else{
       dettagli2 += " ${locale.numeroIllimitatoPersone}";
       }

     }
      


      String codiceUtente = "${locale.mostraCodiceUtente}  ➡️​  ${partecipante.idUtente} 👈​";
      
   
     
          String testo1 = "${partecipante.nome}, ${locale.inseritoNellaLista} «${evento.titoloEvento}»"; 
      String testo2 = "${locale.situatoIn} ${evento.luogoEvento}.";
    String testo3 =  "${locale.dataEventoe} $testoDataInizio ${locale.dalleore} ${evento.orarioInizio}";
      String testo4 = "${locale.terminaInData} $testoDataFine ${locale.alleOre} ${evento.orarioFine}.\n$durataGiorni.";
      




    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Row(
          children: [
            Text("codice entrata ", style: theme.bodyMedium!.copyWith(color: Colors.white),),
           Text(" ${partecipante.idUtente}", style: theme.titleMedium!.copyWith(color: Colors.lightGreenAccent, fontWeight: FontWeight.bold),),

          ],
        ),
        leading:  IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: Colors.white,) 
          ,)
      ),
      bottomNavigationBar: BottomNavigationEvento(evento: evento),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
           spacing: 5,
            children: [
          
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: myCardNtfy(
                               context,
                               colore: Colors.teal,
                               Text("Il PR ha ricevuto la tua partecipazione", style: theme.bodyMedium!.copyWith(color: Colors.white)),
                               Icon(Icons.face, color: Colors.white,)
                                 ),
                ),
           
                 myCardNtfy(
                           context,
                           Text(testo1, style: theme.bodyMedium!.copyWith(color: Colors.black)),
                           Icon(Icons.check_box, color: Colors.teal,)
                             ),     
          
          
                myCardNtfy(
          context,
          Text(testo2, style: theme.bodyMedium!.copyWith(color: Colors.black)),
          Icon(Icons.location_on, color: Colors.teal,)
            ),
           
           myCardNtfy(
          context,
          Text(testo3, style: theme.bodyMedium!.copyWith(color: Colors.black)),
          Icon(Icons.calendar_month, color: Colors.teal,)
            ),
          
                myCardNtfy(
          context,
          Text(testo4, style: theme.bodyMedium!.copyWith(color: Colors.black)),
          Icon(Icons.location_disabled_sharp, color: Colors.teal,)
            ),
          
                myCardNtfy(
          context,
          Text(dettagli, style: theme.bodyMedium!.copyWith(color: Colors.black)),
          Icon(Icons.door_back_door, color: Colors.teal,)
            ),
          
          if(dettagli2.isNotEmpty)
                myCardNtfy(
          context,
          Text(dettagli2, style: theme.bodyMedium!.copyWith(color: Colors.black)),
          Icon(Icons.location_city, color: Colors.teal,)
            ),
          
                myCardNtfy(
          context,
          Text(codiceUtente, style: theme.bodyMedium!.copyWith(color: Colors.black, fontWeight: FontWeight.w500)),
          Icon(Icons.back_hand, color: Colors.red,)
            )
            ],
          ),
        ),
      ),
    );
  }
}



 String _oreOgiorni({
    required BuildContext context, required AppLocalizations lingua,
    required String orarioInizio, required String orarioFine,
  required DateTime dataInizio, required DateTime dataFine, 
}){

      
      String giorniOore = lingua.ore;

     final horasInizio =  int.parse(orarioInizio.substring(0, 2));
     final minutosInizio = int.parse(orarioInizio.substring(3, 5));

    final horasfine =  int.parse(orarioFine.substring(0, 2));
     final minutosfine = int.parse(orarioFine.substring(3, 5));

     DateTime dataInizioC = dataInizio.copyWith(hour: horasInizio, minute: minutosInizio);
     DateTime dataFineC = dataFine.copyWith(hour: horasfine, minute: minutosfine);

       int differenza = dataFineC.difference(dataInizioC).inHours;   

        if(differenza >= 24){
          differenza = dataFine.difference(dataInizio).inDays + 1;
          giorniOore = lingua.giorni;
        }

        final durataEvento = "${lingua.durataEvento} $differenza  $giorniOore" ; 

         return durataEvento;

}

//Text(testo, style: theme.bodyMedium!.copyWith(color: Colors.black),
//Icon(Icons.check_box, color: Colors.teal,)

Widget myCardNtfy(BuildContext context, Widget testo, Widget icona, {Color? colore = Colors.white}){
   
   final theme = Theme.of(context).textTheme;

   return Card(
    color: colore,
              margin: EdgeInsets.symmetric(
                vertical: 2,
                
                 horizontal: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.07)
                 ),
              elevation: 7,
              shadowColor: Colors.grey.shade200,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.indigo, width: 0.4),
                borderRadius: BorderRadiusGeometry.circular(12)),
              child:   Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Padding(
                     padding: const EdgeInsets.only(right: 10, left: 5, top: 5),
                     child: icona,
                   ),
                   Expanded(child: testo),
                 ],
                             ),
              ),
             );
 }


 class BottomNavigationEvento extends StatelessWidget {

final EventoModel evento;

  const BottomNavigationEvento({super.key, required this.evento});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    //  final allWidth = AppTheme.widthDispositivoAll;
    // final qualeMomento = SocialCubitUi.qualeMomento;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: Dimensioni.responsiveDiagonale(
          tipo: LarghezzaAltezza.altezza,
          perTutti: 0.005,
          xl: 0.008,
          xxl: 0.01,
          xxxl: 0.01,
        ),
      ),
      decoration: BoxDecoration(color: Colors.lightBlue.shade900),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            if(evento.whatsAppPr.isNotEmpty)
            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "WhatsApp PR",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

              onTap: () async {

             final testo = await PartecipantiEventiCubitUi.instanza.testoApriApp(evento.idEvento);
    final numero = evento.whatsAppPr.replaceAll(RegExp(r'[^0-9]'), ''); // solo cifre
    if (testo.isEmpty || numero.isEmpty) return;
    _apriFinestra('https://wa.me/$numero?text=${Uri.encodeComponent(testo)}', '_blank');

              },
            ),

            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "modifica prenot.",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

              onTap: () async {
               context.pushNamed(PartecipanteScannerEvento.name);
               context.pushNamed(ChatPageSimulazione.name, extra: {'idUnivoco': evento.idEvento, 'prOpartecipante': PrOpartecipante.partecipante});
              },
            ),

            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "elimina pren",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

             onTap: () async {
  final elimina = await avvisa(
    context,
    titolo: 'Vuoi eliminare la partecipazione?',
    testo: 'Il PR riceverà la cancellazione e ti toglierà dalla lista di «${evento.titoloEvento}».',
    pulsante: 'Elimina',
    colore: Colors.red.shade700,
  );
  if (!elimina || !context.mounted) return;

  final eliminata = await attendi(
    context,
    PartecipantiEventiCubitUi.instanza.partecipanteInvia(idEvento: evento.idEvento, cancella: true),
  );
  if (!context.mounted) return;

  await avvisa(
    context,
    titolo: eliminata ? 'Partecipazione eliminata' : 'Partecipazione non eliminata',
    testo: eliminata
        ? 'Non sei più nella lista di «${evento.titoloEvento}».'
        : 'Il PR non ha ricevuto la cancellazione. Controlla la connessione e riprova.',
  );
  if (eliminata && context.mounted) context.pop(); // torna alla lista degli eventi
},
            ),
          ],
        ),
      ),
    );
  }
}