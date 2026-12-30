import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/vibrazioni_pulsanti.dart';


class TuttiShowDialog {
  final void Function()?cancellaTutto; //--> esta funcion sera utilizada para que en el momento que se sale de la screen, se realice alguna opcion antes de salir
  final List<String>? elementiDaInserire;
  
  final EnumAlertShow myEnum;
  final void Function()? primoBottom;
  final void Function()? secondoBottom;
  final String? titolo;
  final String textButtonOne;
  final String textButtonTwo;
  final bool onevisibileButton;
  final bool twoVisibileButton;
  final bool tornaIndietro;
  
  TuttiShowDialog(
      {
      this.tornaIndietro = false,  
      this.titolo,  
      this.cancellaTutto,
      this.elementiDaInserire,
    
      required this.myEnum,
      this.primoBottom,
      this.secondoBottom,
    required this.textButtonOne,
    required this.textButtonTwo,
    required this.onevisibileButton,
    required this.twoVisibileButton,
    
      });

  Future<void> customShowDialog(BuildContext context) {

    TextAlign? textAlign = TextAlign.left;
    String dateString = '';
   // String orari = '';

   String elemento1 = '';
   String elemento2 = '';
   String elemento3 = '';
  
  if (elementiDaInserire != null && elementiDaInserire!.length <= 3){
    for(int a=0; a<elementiDaInserire!.length; a++){
        if(a==0){elemento1 = elementiDaInserire![a];}
       else if(a==1){elemento2 = elementiDaInserire![a];}
       else if(a==2){elemento3 = elementiDaInserire![a];}
     }
  }  


  if (elementiDaInserire != null) {
    if(elementiDaInserire!.length > 6){
     for(int a=0; a<=5; a++){
      dateString += '${elementiDaInserire![a]}.  ';
     }
     dateString += '..... ecc';
    }else{
      for (var element in elementiDaInserire!) {
      dateString += '$element, ';
    }
    }

    
    
}
     final theme = Theme.of(context).textTheme;
  
     final themeBodyLarge = theme.bodyLarge!.copyWith(color: Colors.blueGrey.shade900, fontWeight: FontWeight.normal);
    final themeBodymedium = theme.bodyMedium!.copyWith(color: Colors.blueGrey.shade900, fontWeight: FontWeight.normal);


    return showDialog(
      barrierDismissible: false,
        context: context,
        builder: (context) {
          return PopScope(
              canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if(didPop)return;
        
        },
            child: AlertDialog(
              insetPadding: EdgeInsets.symmetric(horizontal: Dimensioni.testoResponsiveDiagonale(xxs: 5, xs: 5, s: 5, m: 10, l: 20, xl: 30, xxl: 50, xxxl: 80)),
              contentPadding: EdgeInsets.zero,
              iconPadding: EdgeInsets.only(left: 15),
              titlePadding: EdgeInsets.only( top : Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.025)),
              title: Padding(
    // Aggiungi solo il margine esterno desiderato attorno all'intero blocco del titolo
    padding: const EdgeInsets.only(top: 12.0, left: 16.0, right: 16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Allinea sia l'icona che il testo a sinistra
      mainAxisSize: MainAxisSize.min, // Evita che la Column occupi tutto lo spazio in altezza
    spacing: 0,
      children: [
        if (tornaIndietro) 
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(), // Rimuove il vincolo di dimensione minima (48x48) dell'IconButton
           // tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Comprime ulteriormente l'area dell'IconButton
            onPressed: () async => context.pop(),
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
         
        
        Center(
          child: Text(
            titolo ?? AppLocalizations.of(context)!.testoAvviso,
            style: (titolo != null
                    ? Theme.of(context).textTheme.titleSmall
                    : Theme.of(context).textTheme.titleMedium)!
                .copyWith(
                  color: Colors.indigo.shade300, 
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ],
    ),
  ),
              


              /*
              (titolo != null) 
             
              ? Text(titolo! , style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.indigo.shade300, fontWeight: FontWeight.bold))
              : Text(AppLocalizations.of(context)!.testoAvviso, style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.indigo.shade300, fontWeight: FontWeight.bold)),
             */

             /*
              icon: (tornaIndietro) ? Align(
                          alignment: Alignment.bottomLeft,
                          child: IconButton( 
                            padding: EdgeInsets.zero,                                
                                    style: const ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.transparent)),
                                    onPressed: ()async => context.pop(),
                                    icon:  const Icon(Icons.arrow_back, color: Colors.black,)
                                    ),
                                )
                                */
                               // : SizedBox(width: 5,),
             
            
              backgroundColor: Colors.indigo.shade50,
              // Colors.blueGrey.shade200,
            
              content: Padding(
                padding: const EdgeInsets.only(left: 15, bottom: 15, top: 15),                             
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                              
                      Flexible(
                      child: SingleChildScrollView(
                      child: 
                      Column(
                        children: [
            

                             if(myEnum == EnumAlertShow.salvaPrimaEvento)
                          Text(AppLocalizations.of(context)!.salvaPrimaEvento,
                          textAlign: textAlign, style: themeBodyLarge),



                          if(myEnum == EnumAlertShow.notificaPersistenteNonAttiva)
                          Text(AppLocalizations.of(context)!.noNotificaPersistente,

                          textAlign: textAlign, style: themeBodymedium),

      
                        if(myEnum == EnumAlertShow.ottimizzazioneBatteria)
                          Text(AppLocalizations.of(context)!.batteriaNonOttimizzata,
                          textAlign: textAlign, style: themeBodymedium),


                      if(myEnum == EnumAlertShow.botAttivo)
                          Text(AppLocalizations.of(context)!.botAttivato,
                          textAlign: textAlign, style: themeBodyLarge),

                          if(myEnum == EnumAlertShow.botDisattivo)
                          Text(AppLocalizations.of(context)!.botDisattivato,
                          textAlign: textAlign, style: themeBodyLarge),

                     if(myEnum == EnumAlertShow.eliminaTuttoEventi)
                          Text(AppLocalizations.of(context)!.eliminaTuttoEventi,
                          textAlign: textAlign, style: themeBodyLarge),

                   
                   if(myEnum == EnumAlertShow.collaboratoriEventi)
                          Text(AppLocalizations.of(context)!.organizzatoreOCollaboratore,
                          textAlign: textAlign, style: themeBodyLarge),



                   if(myEnum == EnumAlertShow.campiVuotiPerEventi)
                          Text("${AppLocalizations.of(context)!.campiObbligatori} $elemento1",
                          textAlign: textAlign, style: themeBodyLarge),


                  if(myEnum == EnumAlertShow.eliminaEvento)
                      Text(AppLocalizations.of(context)!.vuoiEliminareEvento(elemento1, elemento2, elemento3),
                      textAlign: textAlign, style: themeBodyLarge
                      ),

                  //EnumAlertShow.eliminaOrario

                    if(myEnum == EnumAlertShow.eliminaPartecipante)
                      Text(AppLocalizations.of(context)!.vuoiEliminarePartecipante(elemento1, elemento2),
                      textAlign: textAlign, style: themeBodyLarge
                      ),

                      if(myEnum == EnumAlertShow.listaPartecipanti)
                          Text(AppLocalizations.of(context)!.nonPartecipanti,
                          textAlign: textAlign, style: themeBodyLarge),


                        if(myEnum == EnumAlertShow.versioneAppNuova)
                          Text(AppLocalizations.of(context)!.aggiornaOraTesto,
                          textAlign: textAlign, style: themeBodyLarge),
                         
                        if(myEnum == EnumAlertShow.limiteOrari)
                          Text(AppLocalizations.of(context)!.limiteCreazioneOrari(elemento1),
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
            
                        if(myEnum == EnumAlertShow.limiteDate)
                          Text(AppLocalizations.of(context)!.limiteCreazioneDate(elemento1),
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                        if(myEnum == EnumAlertShow.eliminaData)
                          Text(AppLocalizations.of(context)!.testoSicuroEliminarData(elemento1),
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
            
                           if(myEnum == EnumAlertShow.noCancellaData)
                          Text(AppLocalizations.of(context)!.dataContieneAppuntamenti(elemento1),
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                            if(myEnum == EnumAlertShow.soloInCreazione)
                          Text(AppLocalizations.of(context)!.testoNonPuoCreareAppuntamenti,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                            if(myEnum == EnumAlertShow.permessiNotifica)
                          Text(AppLocalizations.of(context)!.lAppNonHaPermissiNotifiche,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                            if(myEnum == EnumAlertShow.primaRichiestaContatti )
                          Text(AppLocalizations.of(context)!.testoPermessoContatti,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
                    
                          if(myEnum == EnumAlertShow.permessoNegatoContatti)
                          Text(AppLocalizations.of(context)!.testoNegatoPermissiContatti,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                         if(myEnum == EnumAlertShow.mandareAlleImpostazioniPerIcontatti)
                          Text(AppLocalizations.of(context)!.testoPermissiContattiBloccati,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
            
                        if (myEnum == EnumAlertShow.orariAllDelete)
                            Text(
                            AppLocalizations.of(context)!.orariAllDelete ,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
            
                        if (myEnum == EnumAlertShow.appuntamentiEditaCancella)
                            Text(
                            AppLocalizations.of(context)!.appuntamentiEditaCancella(elemento1, elemento2, elemento3),
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                    
                              
                        if (myEnum == EnumAlertShow.crearePrimaGliOrari)
                            Text(
                              textAlign: textAlign,
                            AppLocalizations.of(context)!.crearePrimaGliOrari ,
                              style: themeBodyLarge
                          ),
                              
                              
                              
                              
                      if (myEnum == EnumAlertShow.orariAddOUpdate)
                          Text(
                            AppLocalizations.of(context)!.orariAddOUpdate(dateString),
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                              
                    if (myEnum == EnumAlertShow.eliminaTutto)
                          Text(
                            AppLocalizations.of(context)!.eliminaTutto,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                              
                    
                    if (myEnum == EnumAlertShow.checkWhatsApp)
                          Text(
                            AppLocalizations.of(context)!.checkWhatsApp,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                              
                              
                        
                    if (myEnum == EnumAlertShow.checkUnoSolo)
                        Text(
                            AppLocalizations.of(context)!.checkUnoSolo,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                              
                    
                        //*************************************************************************************** */
                              
                    if (myEnum == EnumAlertShow.dateSenzaOrario)
                          Text(
                            AppLocalizations.of(context)!.dateSenzaOrario(dateString),
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                              
                        //*********************************************************************************** */
                        //*************************************************************************************** */
                        if (myEnum == EnumAlertShow.deleteTutto)
                          Text(
                            AppLocalizations.of(context)!.deleteTutto,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                        //******************************************************************* */ 
                      if (myEnum == EnumAlertShow.eliminaOrario)
                          Text(
                            AppLocalizations.of(context)!.eliminaOrario(elemento1),
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),
                        //******************************************************************* */ 
                  
                      if (myEnum == EnumAlertShow.dateOrariAlloStatoIniziale)
                        Text(
                          AppLocalizations.of(context)!.dateOrariAlloStatoIniziale,
                          textAlign: textAlign,
                          style: themeBodyLarge
                          ),
                      
                       //*********************************************************************************** */
                        if (myEnum == EnumAlertShow.escoDeleteDate)
                        Text(AppLocalizations.of(context)!.escoDeleteDate,
                            textAlign: textAlign,
                            style: themeBodyLarge
                          ),                                                      
                        ],
                      )                                           
                    ))                                 
                      ],
                    ),
                  ),
                
              ),
              //**************      BOTTONI BOTTONI   **************************** */
            
              actions: [
                if (myEnum == EnumAlertShow.escoDeleteDate ||  myEnum == EnumAlertShow.checkWhatsApp || myEnum == EnumAlertShow.dateSenzaOrario  || myEnum == EnumAlertShow.checkUnoSolo || myEnum == EnumAlertShow.deleteTutto || myEnum == EnumAlertShow.eliminaTutto || myEnum == EnumAlertShow.dateOrariAlloStatoIniziale || myEnum == EnumAlertShow.orariAddOUpdate || myEnum == EnumAlertShow.crearePrimaGliOrari || myEnum == EnumAlertShow.orariAllDelete || myEnum == EnumAlertShow.primaRichiestaContatti || myEnum == EnumAlertShow.appuntamentiEditaCancella || myEnum == EnumAlertShow.eliminaOrario || myEnum == EnumAlertShow.permessiNotifica  || myEnum == EnumAlertShow.noCancellaData || myEnum == EnumAlertShow.eliminaData || myEnum == EnumAlertShow.permessoNegatoContatti || myEnum == EnumAlertShow.mandareAlleImpostazioniPerIcontatti || myEnum == EnumAlertShow.soloInCreazione || myEnum == EnumAlertShow.limiteDate || myEnum == EnumAlertShow.limiteOrari ||  myEnum == EnumAlertShow.versioneAppNuova || myEnum == EnumAlertShow.eliminaEvento || myEnum == EnumAlertShow.listaPartecipanti || myEnum == EnumAlertShow.eliminaPartecipante || myEnum == EnumAlertShow.campiVuotiPerEventi || myEnum == EnumAlertShow.collaboratoriEventi || myEnum == EnumAlertShow.eliminaTuttoEventi || myEnum == EnumAlertShow.botAttivo || myEnum == EnumAlertShow.botDisattivo || myEnum == EnumAlertShow.ottimizzazioneBatteria || myEnum == EnumAlertShow.notificaPersistenteNonAttiva || myEnum == EnumAlertShow.salvaPrimaEvento)
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
            
                      if(onevisibileButton)
                      MyTextButton(
                        onPressed: primoBottom,
                        style: TextButton.styleFrom(
                          minimumSize: Size(100, 40),
                          backgroundColor: Colors.indigo.shade50,
                          elevation: 3,
                          shadowColor: Colors.blue.shade50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(18),
                             side: BorderSide(color: Colors.blue, width: 1)
                            )), 
                        child: Text(textButtonOne, 
                              style: theme.bodyMedium!.copyWith(color: Colors.blue, fontWeight: FontWeight.bold)
                               )
                        ),
            //AppTheme.widthDispositivoAll < 100) ?
            
            
                      if(twoVisibileButton)
                        MyTextButton(
                        onPressed: secondoBottom,
                        style: TextButton.styleFrom(
                          minimumSize: Size(100, 40),
                          backgroundColor: Colors.blueGrey.shade400,
                          // Colors.indigo.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(18),
                            side: BorderSide(color: Colors.blueGrey.shade400, width: 1)
                            )), 
                        child: Text(textButtonTwo, style: 
                              theme.bodyMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.bold)
                                 ,),
                        ),
                    ],
                  ),
             
                  //*************     altri pulsanti */
              if(myEnum == EnumAlertShow.altriPulsanti)  // non utilizzato
               Column(
                spacing: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02,
                          xxl: 0.01, xxxl: 0.01),
                children:
                [
                      if(onevisibileButton)
                    SizedBox(
                      width: AppTheme.widthDispositivoAll * 0.65,
                      height: 35,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.teal, width: 1.7)),
                        onPressed: primoBottom,
                        child: Text(textButtonOne, style: theme.bodyMedium!.copyWith(color: Colors.teal, fontWeight: FontWeight.bold)),
                                    ),
                    ),

                     if(twoVisibileButton)
                          SizedBox(
                          width: AppTheme.widthDispositivoAll * 0.65,
                          height: 40,
                          child: OutlinedButton(
                               style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                side: BorderSide(color: Colors.transparent, width: 0.01)),
                                onPressed: secondoBottom,
                          child: Text(textButtonTwo, style: theme.bodyMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                            
                            ),
                                                )    

               ],
               )
                //********************************************************************************** */           
             
              ],
              actionsPadding:const EdgeInsets.symmetric(horizontal: 5, vertical: 20), 
              actionsAlignment: MainAxisAlignment.center,
            ),
          );
        });
  
  
  
  }

  
}
