
import 'dart:js_interop';

import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/presentation/condividi/card_cliccabile_o_no.dart';
import 'package:reserve_bot_web/presentation/condividi/padre_show_general_dialog.dart';
import 'package:reserve_bot_web/presentation/condividi/pulsante_singolo.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/dentro_card_ntfy.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/partecipante_scannerizza_qr_code.dart';


  
// window.open del browser: apre WhatsApp (app o web) con il messaggio già scritto.
@JS('open')
external JSAny? _apriFinestra(String indirizzo, String destinazione);

  


class CardEventoNtfy extends StatefulWidget {

  final EventoModel eventModel;


  const CardEventoNtfy({
    super.key,
    required this.eventModel,
    
  });

  @override
  State<CardEventoNtfy> createState() => _CardEventoNtfyState();
}

class _CardEventoNtfyState extends State<CardEventoNtfy> {

    
final ValueNotifier<bool?> _confermaPr = ValueNotifier<bool?>(null);

  
  bool _inAscolto = false;     
  
      
   Future<void> _ascolta() async { 
  if (_inAscolto || _confermaPr.value == true) return;
  _inAscolto = true;

  final cubit = PartecipantiEventiCubitUi.instanza;
  final riga = await cubit.queryPartecipanteChat(idEvento: widget.eventModel.idEvento.toString());
  if (!mounted) return;

  if (chatSimulata.value == widget.eventModel.idEvento && riga['ntfyInviatoIl'] != null) {
    chatSimulata.value = null; // la finestra si mostra una sola volta
    _myshowModalBottomSheet(context, widget.eventModel.idEvento);
  }

  await cubit.partecipanteAscoltaConferma(riga, (confermato) {
    if (mounted) _confermaPr.value = confermato;
  });
  _inAscolto = false;
}


  late final AppLifecycleListener _ritorno; // NUOVO è simile a WidgetsBindingObserver

  @override
  void initState() {
    super.initState();
    _ritorno = AppLifecycleListener(onResume: _ascolta); // con onResume il partecipante prima mette il browser in secondo piano e poi quando torna sulla pagina riparte l' l'ascolta della conferma
  }

  @override
  void dispose() {
     _confermaPr.dispose();
    _ritorno.dispose(); // NUOVO
   super.dispose();
  }





  @override
  Widget build(BuildContext context) {

     WidgetsBinding.instance.addPostFrameCallback((_) async{

         _ascolta();
                  
        });
     
     final titoloEvento = widget.eventModel.titoloEvento;
   
     final theme = Theme.of(context).textTheme;
     
     final colorTestoData = Colors.indigo.shade500;




       ShapeBorder? shape = RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(Radius.circular(20)),
                        side: BorderSide(color: Colors.blueGrey.shade300, width: 0.6));
//--- fuori carta
    return Padding(padding: EdgeInsetsGeometry.only(
        top: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.01),
        
        right: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti:  0.03,
         xl: 0.06, xxl: 0.07, xxxl: 0.06),
        left: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti:  0.03,
         xl: 0.06, xxl: 0.07, xxxl: 0.06),       
        
        ),
    
  
      child: Card(
             elevation: 8.0,
             shadowColor: Colors.grey.shade300,
             color: Colors.white,
             shape: shape,
             child: ListTile(
                contentPadding: EdgeInsets.only(
               top: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.01,
                   xxs: 0.016, xs: 0.016, s: 0.016, xl: 0.02, xxl: 0.02, xxxl: 0.02),
               bottom:  Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.01,
                xxs: 0.005,  xs: 0.005, s: 0.02, xl: 0.02, xxl: 0.02, xxxl: 0.02),
             
               right: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.04,
                xl: 0.03, xxl: 0.03, xxxl: 0.03),
               left: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.04,
                 xl: 0.03, xxl: 0.03, xxxl: 0.03)
               ),
             
               title: Row(                                         
                 children: [                     
                   Icon(Icons.arrow_forward_ios,  color: Colors.lightBlue.shade900, size: 20,),
                   SizedBox(width: 
                   Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.01,
                    xxl: 0.03, xxxl: 0.03
                   )
                   ),
                   Expanded(
                     child: Text(titoloEvento, overflow: TextOverflow.ellipsis, maxLines: 1,
                      style: Dimensioni.themeResponsiveDiagonale(context: context, perTutti: theme.bodyLarge!,
                        xxl: theme.titleSmall, xxxl: theme.titleSmall
                      )!.copyWith(color: colorTestoData, fontWeight: FontWeight.w500)
                     
                      
                      ),
                   ),
                     
           
               
               
               
                 ],
               ),
               subtitle: Padding(
                 padding: EdgeInsetsGeometry.only(
                   top: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02, 
                       xxl: 0.022, xxxl: 0.022),                  
                 ),
                 //PadAdattabile.insets(right: true, mulRight: 1, top: true, mulTop: 0.5,),
           child: ValueListenableBuilder<bool?>( // CAMBIA: bool?
               valueListenable: _confermaPr,
                  builder: (context, value, child) {

    if (value == null) return const Center(child: CircularProgressIndicator()); 

    return _DisegnoCardEventoNtfy(
      eventModel: widget.eventModel,
       prHaConfermato: value);
  },
),
               ),
      
      
              
                   
      
           )
            
             ),
    );
  }
}
   

    Future<void>  _myshowModalBottomSheet(BuildContext context, int idEvento)async{
        final theme = Theme.of(context).textTheme;

        await PadreShowGeneralDialog(
            //  tornaIndietro: false,
              offset: Offset(0, 1),            
              titolo: Text("E' stata inviata la tua richiesta", style: theme.bodyLarge!.copyWith(color: Colors.black, fontWeight: FontWeight.w700),),
              corpo: CardCliccabile(
                titolo: Text("Tutti I tuoi dati sono criptografati", style: theme.bodyLarge!.copyWith(color: Colors.blue.shade700, fontWeight: FontWeight.w500),),
                descrizione: Text("In questo momento il PR non ha l' app Reserve bot aperta, gli abbiamo inviato una notifica per esortarlo ad aprire l' app per ricevere la tua richiesta. Ti invitiamo a controllare più tardi, potrai tu stesso inviargli un messaggio WhatsApp per sollecitarlo ad aprire l' app.  ",
                style: theme.bodyMedium!.copyWith(color: Colors.black),
                ) ,
                conIcona: false,
                colore: Colors.blue,
                  ),
              sfondo: Colors.white,
              interazioneBuilder: (dialogContext, onConferma) => SizedBox.shrink()
              
              /*
              SingoloPulsanteMedio(
                onPressed: (){}, 
                testo: Text("Ok") , 
                larghezzaPulsante: AppTheme.widthDispositivoAll * 0.60,
                altezzaPulsante: AppTheme.heightDispositivoAll * 0.05
                )
                */
            ).showGeneralDialogScegliTipoCondivisione(context: context);
      }


   class _DisegnoCardEventoNtfy extends StatelessWidget {

   final EventoModel eventModel;
   
   final bool? prHaConfermato;

     const _DisegnoCardEventoNtfy({
      required this.eventModel,
  
      this.prHaConfermato = false
       });
   
     @override
     Widget build(BuildContext context) {
      
        final theme = Theme.of(context).textTheme;

        final dataInizioEvento =  DateFormat('EEEE d MMMM', Intl.defaultLocale).format(eventModel.dataInizio);

       return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Transform.translate(
                                    offset: const Offset(0, -3.0), // -3.0 la spinge SU, dentro la scatola dell'icona
                                   child: Row(
                                    crossAxisAlignment:  CrossAxisAlignment.start,
                                     children: [
                                       
                                       Icon(Icons.calendar_month, color: Colors.black87,
                                                   size: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.055,
                                                   xl: 0.042, xxl: 0.042, xxxl: 0.042
                                                   ),
                                       ),
                                       const SizedBox(width: 16),
                                       
                                       Expanded(
                                         child: Text(
                        textHeightBehavior:  TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                        dataInizioEvento, style: theme.bodySmall!.copyWith(color: Colors.black87, 
                          height: 1.1, // <--- AZZERA IL PADDING NASCOSTO DEL FONT
                         leadingDistribution: TextLeadingDistribution.even, // Distribuisce l'aria rimasta in modo simmetrico  
                        ),
                                         ),
                                       ),
                                   
                                     
                                       Text(
                                                               textHeightBehavior: const TextHeightBehavior(
                                                                 applyHeightToFirstAscent: false,
                                                                 applyHeightToLastDescent: false,
                                                               ),
                                                               eventModel.orarioInizio,  style: theme.bodySmall!.copyWith(color: Colors.black87, 
                                                                 height: 1.1, // <--- AZZERA IL PADDING NASCOSTO DEL FONT
                                                                leadingDistribution: TextLeadingDistribution.even, // Distribuisce l'aria rimasta in modo simmetrico  
                                                               ),
                                                               ),
                                       
                                     ],
                                   ),
                                 ),

           
                       
                         if(prHaConfermato != false)
                      if(prHaConfermato!)
                         Padding(
                           padding:  EdgeInsets.symmetric(
                            vertical: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.002),
                            ),
                           child: Center(child: 
                             Column(
                              spacing: 5,
                               children: [
                                   Row(
                                spacing: 5,
                                children: [
                                  Icon(Icons.priority_high, color: Colors.teal,),
                                  Text( "La tua richiesta è confermata", style: theme.bodyMedium!.copyWith(color: Colors.teal, fontWeight: FontWeight.bold),),
                                ],
                              ),
                                 SingoloPulsanteMedio(
                                  onPressed: ()async{
                                     final lista = await PartecipantiEventiCubitUi.instanza.queryPartecipantiEvento(eventModel.idEvento.toString(), ConEmit.si);
                                         
                                            final partecipante = lista.last;
                                 
                                            
                                       context.pushNamed(DentroCardNtfy.name, extra: {
                                         "evento": eventModel, "partecipante" : partecipante
                                       });     
                                  }, 
                                 // icona: Icons.check,
                                 // coloreIcona: Colors.white,
                                  testo: Text("dettagli", style: theme.bodyLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.w600),), 
                                  sfondoPulsante: Colors.lightBlue.shade800,
                                  larghezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.50),
                                   altezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.05)),
                               ],
                             )
                           ),
                         ),
                      if(prHaConfermato == false)
                    Center(
                        child: Column(
                          spacing: 5,
                          children: [
                            Row(
                                spacing: 5,
                                children: [
                                  Icon(Icons.priority_high, color: Colors.red,),
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        maxLines: 1,
                                        "La tua richiesta é in attesa di conferma", style: theme.bodyMedium!.copyWith(color: Colors.black),),
                                    ),
                                  ),
                                ],
                              ),
                         
                            if(eventModel.whatsAppPr.isNotEmpty)
                             SingoloPulsanteMedio(
  onPressed: () async {
    final testo = await PartecipantiEventiCubitUi.instanza.testoApriApp(eventModel.idEvento);
    final numero = eventModel.whatsAppPr.replaceAll(RegExp(r'[^0-9]'), ''); // solo cifre
    if (testo.isEmpty || numero.isEmpty) return;
    _apriFinestra('https://wa.me/$numero?text=${Uri.encodeComponent(testo)}', '_blank');
  },

  testo: Text("WhatsApp PR", style: theme.bodyMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.w500)),
  sfondoPulsante: Colors.teal,
  larghezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.50),
  altezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.05),
),


                          ],
                        )),
                     ],
                   );
     }
   }


   //************************************************************** */

   
   Future<void> dopoIlNomePartecipante(BuildContext context, EventoModel evento, PartecipantiModelEventiUi partecipante)async{

   


      final simboloValuta = "da fare";
     final theme = Theme.of(context).textTheme;


                               
            final  testoDataInizio = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(partecipante.dataInizio);
     final testoDataFine = DateFormat('EEEE d MMMM', Intl.defaultLocale).format(partecipante.dataFine); 
       
      final locale = AppLocalizations.of(context)!;

         final durataGiorni =  oreOgiorni(
          context: context, lingua: locale, 
        orarioInizio: partecipante.orarioInizio, orarioFine: partecipante.orarioFine, dataInizio: partecipante.dataInizio, dataFine: partecipante.dataFine);

      

      String testo = '';    
      testo += "\u200D\n ✅​  ${partecipante.nome}, ${locale.inseritoNellaLista} «${partecipante.titoloEvento}», /n ${locale.situatoIn} ${partecipante.luogoEvento}.\n${locale.dataEventoe} $testoDataInizio ${locale.dalleore} ${partecipante.orarioInizio},/n ${locale.terminaInData} $testoDataFine ${locale.alleOre} ${partecipante.orarioFine}.\n$durataGiorni.\n\n";
      


      String dettagliIngressoEdExtra = '';

      final tavolo =  (partecipante.tavoliPrenotati > 1) ? locale.tavoli : locale.tavoloSolo ;
      final persona = (partecipante.quantiOspitiPortati > 1) ? locale.personeSolo : locale.personaSolo ;
     String sceltoPrive = "\n${locale.haiSceltoPrive} $simboloValuta ${evento.prezzoPrive.toStringAsFixed(2)}, ${locale.informazioniSolo} :  ";
      sceltoPrive += (evento.informazioniPrive == '') ? locale.noDescrizione : "${evento.informazioniPrive} .";
     //$informazioniPrive .
     String sceltoStandard = "\n${locale.haiSceltoStandard} $simboloValuta ${evento.prezzoBase.toStringAsFixed(2)}";
     String tavoliZero = "\n${locale.nonPrenotatoTavoli}. ";
     String quantiTavoli = "\n${locale.haiPrenotato} ${partecipante.tavoliPrenotati} $tavolo, ${locale.costoPerTavolo} $simboloValuta ${evento.prezzoTavolo}  ";
     
    

     if(partecipante.baseOprive == "Area Privé"){
       dettagliIngressoEdExtra += sceltoPrive;
     }else{
      dettagliIngressoEdExtra += sceltoStandard;

       if (evento.donneGratis) {
        dettagliIngressoEdExtra += "\n✨(${locale.donneGratis})";
      }
    
      //  if(quantiTavoliRimasti > 0){
       if(partecipante.tavoliPrenotati > 0){
    dettagliIngressoEdExtra += quantiTavoli;
    }else{
      dettagliIngressoEdExtra += tavoliZero;
    }
    // }
       
        if(partecipante.quantiOspitiPortati > 0){
      dettagliIngressoEdExtra += "\n ${locale.informatoAccompagnato}  ${partecipante.quantiOspitiPortati} $persona \n";
      }else if(evento.quantiOspitiMassimi == 0){
        dettagliIngressoEdExtra += " ${locale.partecipazioneSingola}";
       }else{
       dettagliIngressoEdExtra += " ${locale.numeroIllimitatoPersone}";
       }

     }
      


       if (dettagliIngressoEdExtra.isNotEmpty) {
       testo += "______________________________________\n\n"; 
      testo += dettagliIngressoEdExtra;
    }

  
       testo += " ${locale.potraiDisdire}\n\n ${locale.mostraCodiceUtente}  ➡️​  ${partecipante.idUtente} 👈​ \n\n";
      
   
     


        final cosa =  await PadreShowGeneralDialog(
            //  tornaIndietro: false,
              offset: Offset(0, 1),            
              titolo: Text("", style: theme.bodyLarge!.copyWith(color: Colors.black, fontWeight: FontWeight.w700),),
              corpo: Text(
                textAlign: TextAlign.left,

                testo, style: theme.bodyMedium!.copyWith(color: Colors.black, fontWeight: FontWeight.w400), ),
              sfondo: Colors.white,
              interazioneBuilder: (dialogContext, onConferma) => DuePulsanti(onConferma: onConferma,)
            ).showGeneralDialogScegliTipoCondivisione(context: context);

    }


   class DuePulsanti extends StatelessWidget {
    final Function(String value) onConferma;

     const DuePulsanti({super.key, required this.onConferma});
   
     @override
     Widget build(BuildContext context) {
       return Column(
        spacing: 10,
         children: [
          
           SingoloPulsanteMedio(
            onPressed: (){
               onConferma("non serve");
           },
            testo: Text(""), larghezzaPulsante: AppTheme.widthDispositivoAll * 0.70,
            altezzaPulsante: AppTheme.heightDispositivoAll * 0.08),
         
                SingoloPulsanteMedio(
            onPressed: (){
               onConferma("non serve");
           },
            testo: Text(""), larghezzaPulsante: AppTheme.widthDispositivoAll * 0.70,
            altezzaPulsante: AppTheme.heightDispositivoAll * 0.08)
         ],

       );
     }
   }


   String oreOgiorni({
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


