
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/tutti_show_dialog_creazione.dart';


class TuttiShowDialogImplementazione {




     static Future<void> erroreCampiVuoti(BuildContext context, List<EnumModuloEventi> campiMancanti)async{

                                    
        List<String> nomiCampi = [];
                                        
    if (campiMancanti.contains(EnumModuloEventi.titoloEvento)) {
                 nomiCampi.add(AppLocalizations.of(context)!.titoloEvento);
       }
    if (campiMancanti.contains(EnumModuloEventi.luogoEvento)) {
                   nomiCampi.add(AppLocalizations.of(context)!.luogoEvento); 
        }
                                        
     // Unisce i nomi con una "e" (es. "Nome dell'evento e Luogo dell'evento")
       String campiVuoti = nomiCampi.join(" ${AppLocalizations.of(context)!.e} ");

        await TuttiShowDialog(
                     elementiDaInserire: [campiVuoti],
                      myEnum: EnumAlertShow.campiVuotiPerEventi,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }



/*

static Future<void> versioneNuovaApp(BuildContext context)async{
     const appId = "com.aletul.reserve_bot";
     const String webPlayStoreUrl = "https://play.google.com/store/apps/details?id=$appId";
     const urlAppPayStore= "market://details?id=$appId";

        final Uri webUrl = Uri.parse(webPlayStoreUrl);
        final openStore = Uri.parse(urlAppPayStore);

      await TuttiShowDialog(
        myEnum: EnumAlertShow.versioneAppNuova,
        titolo: AppLocalizations.of(context)!.aggiornaOraTitolo,
        textButtonOne: AppLocalizations.of(context)!.testoBottonNo, onevisibileButton: true,
        textButtonTwo: AppLocalizations.of(context)!.aggiornaOra, twoVisibileButton: true,
        primoBottom: () async =>  SystemNavigator.pop(),
        secondoBottom: () async {
         try {
                if (await canLaunchUrl(openStore)) {
                  await launchUrl(openStore, mode: LaunchMode.externalApplication);
                }else{
                  //si por alguna razon no tiene la playstore como en huawei nuevos abre la web
                  await launchUrl(webUrl, mode: LaunchMode.externalApplication);
                } 
                  } catch (e) {
                    print('No se pudo abrir la tienda $e'); 
                  }
        }).customShowDialog(context);
 }
*/
//************************************************** */



  //******************************************************************************************* */




  //******************************************************************************************* */




//****************************************************************************************** */


/*

static Future<void> soloInPostCreazione(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.soloInCreazione,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }



//******************************************************************** */


static Future<void> noPartecipantiEvento(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.listaPartecipanti,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }


//***************************************************************** */


//******************************************************************* */

  static Future<void> salvaPrimaEvento(BuildContext context)async{

     await TuttiShowDialog(
          tornaIndietro: true,
                      myEnum: EnumAlertShow.salvaPrimaEvento,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk,
                      onevisibileButton: true,
                      primoBottom: () async {

                    context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

  }

//*********************************************************************** */
static Future<void> notificaPersistenteDisattivata(BuildContext context)async{
        await TuttiShowDialog(
          tornaIndietro: true,
                      myEnum: EnumAlertShow.notificaPersistenteNonAttiva,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonConcedi, onevisibileButton: true,
                      primoBottom: () async {

                    context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }

//************************************************************* */

static Future<void> permessiBatteria(BuildContext context)async{
        await TuttiShowDialog(
          tornaIndietro: true,
                      myEnum: EnumAlertShow.ottimizzazioneBatteria,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonConcedi, onevisibileButton: true,
                      primoBottom: () async {
                          
                    await platformBatteria.invokeMethod('openBatterySettings');

                    context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }
//****************************************************************************************** */
static Future<void> accettarePermessiNotifica(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.permessiNotifica,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonConcedi, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                      },
                      textButtonTwo: '', twoVisibileButton: false,
                     
                    ).customShowDialog(context);

      }


//****************************************************************************** */

 static Future<void> botAttivato(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.botAttivo,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      textButtonTwo: '', twoVisibileButton: false,
                      primoBottom: () => context.pop(),
                    ).customShowDialog(context);
      }


//************************************************************************ */

 static Future<void> botDisattivato(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.botDisattivo,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      textButtonTwo: '', twoVisibileButton: false,
                      primoBottom: () => context.pop(),
                    ).customShowDialog(context);
      }


//*********************************************************************************** */
 static Future<void> permessiNegatoContatti(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.permessoNegatoContatti,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                      textButtonTwo: '', twoVisibileButton: false,
                      primoBottom: () => context.pop(),
                    ).customShowDialog(context);
      }

//************************************************************************************** */


   static Future<void> organizzatoreOCollaboratore(BuildContext context)async{
        await TuttiShowDialog(
          tornaIndietro: true,
                      myEnum: EnumAlertShow.collaboratoriEventi,
                      textButtonOne: AppLocalizations.of(context)!.organizzatore, onevisibileButton: true,
                      primoBottom: () async {

                     // EventiCubitUi.instanza.impostaRuolo(EnumRuoliEventi.organizzatore); 
                       
                          context.pop();

                         context.pushNamed(UnoScreenDateRangeEventi.nameRoute,
                                    extra: {'addoindice': AddoIndice.add}, );
                      },
                      textButtonTwo: AppLocalizations.of(context)!.collaboratore, twoVisibileButton: true,
                      secondoBottom: (){
                          context.pop();
                        context.pushNamed(CollaboratoreEvento.nameRoute);
                      } 
                    ).customShowDialog(context);
      }

//********************************************************************* */


  static Future<void> mandareAlleImpostazioniContatti(BuildContext context)async{
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.mandareAlleImpostazioniPerIcontatti,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonConcedi, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                          openAppSettings();
                      },
                      textButtonTwo: AppLocalizations.of(context)!.testoBottonNo, twoVisibileButton: true,
                      secondoBottom: ()=> context.pop()
                    ).customShowDialog(context);
      }

//*********************************************************************************** */
 static Future<int> primaRichiestaPermessiContact(BuildContext context, WhatsAppContact what)async{
        int torna = 0;
        await TuttiShowDialog(
                      myEnum: EnumAlertShow.primaRichiestaContatti,
                      textButtonOne: AppLocalizations.of(context)!.testoBottonConcedi, onevisibileButton: true,
                      primoBottom: () async {
                          context.pop();
                        await context.read<ContactPermissionBloc>().requestContactPermission(context, what);                       
                        
                      },
                      textButtonTwo: AppLocalizations.of(context)!.testoBottonNo, twoVisibileButton: true,
                      secondoBottom: (){
                        context.pop();
                         TuttiShowDialogImplementazione.permessiNegatoContatti(context);
                       
                      } 
                    ).customShowDialog(context);

        return torna;
      }

//************************************************************* */

static Future<void> nonPuoiCancellareData(BuildContext context, StateDate rowState)async{

    await TuttiShowDialog(
               elementiDaInserire: [rowState.date],
                textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                textButtonTwo: '', twoVisibileButton: false,
                primoBottom: () => context.pop(),
                myEnum: EnumAlertShow.noCancellaData)
            .customShowDialog(context);
      }


//************************************************************************* */
 //******************************************************************** */        

Future<void> ultimoCheckSocial(BuildContext context)async{

    await TuttiShowDialog(
                textButtonOne: AppLocalizations.of(context)!.testoBottonOk, onevisibileButton: true,
                textButtonTwo: '', twoVisibileButton: false,
                primoBottom: () => context.pop(),
                myEnum: EnumAlertShow.checkUnoSolo)
            .customShowDialog(context);
      }

//************************************************************************* */

Future<void> eliminaCheckSocial(BuildContext context)async{
      await TuttiShowDialog(
        myEnum: EnumAlertShow.checkWhatsApp,
        textButtonOne: AppLocalizations.of(context)!.testoBottonNo, onevisibileButton: true,
        textButtonTwo: AppLocalizations.of(context)!.testoBottonCancella, twoVisibileButton: true,
        primoBottom: () async => context.pop(),
        secondoBottom: () async {
          context.pop();
        final unAttimo =  await context.read<SocialCubitUi>().cancelAllContactString();
        final aspetta =  await context.read<SocialCubitUi>().updateStateBool(Social.WhatsApp, false);
        }).customShowDialog(context);
 }


//**************************************************************************** */

  static Future<void> eliminaData(BuildContext context, StateDate stateRow)async{
      await TuttiShowDialog(
        elementiDaInserire: [stateRow.date],
        myEnum: EnumAlertShow.eliminaData,
        textButtonOne: AppLocalizations.of(context)!.testoBottonNo, onevisibileButton: true,
        textButtonTwo: AppLocalizations.of(context)!.testoBottonCancella, twoVisibileButton: true,
        primoBottom: () async => context.pop(),
        secondoBottom: () async {
          context.pop();
    await context.read<DateCubitUi>().deleteRowOnlyBloc(stateRow.date);                                                                            

        }).customShowDialog(context);
 }

//********************************************************************************* */

static Future<void> eliminaEvento(BuildContext context, EventoModel stateRow, int correctIndex) async {
  
  // Leggiamo i dati direttamente da stateRow che ci è arrivato pulito dall'AppBar
  final dataInizioEvento = DateFormat('EEEE d MMM', Intl.defaultLocale).format(stateRow.dataInizio);
  final datafineEvento = DateFormat('EEEE d MMM', Intl.defaultLocale).format(stateRow.dataFine);
  final titoloEvento = stateRow.titoloEvento;

  await TuttiShowDialog(
    elementiDaInserire: [titoloEvento, dataInizioEvento, datafineEvento],
    myEnum: EnumAlertShow.eliminaEvento,
    textButtonOne: AppLocalizations.of(context)!.testoBottonNo, 
    onevisibileButton: true,
    textButtonTwo: AppLocalizations.of(context)!.testoBottonCancella, 
    twoVisibileButton: true,
    primoBottom: () async => context.pop(),
    secondoBottom: () async {
      
   
      // 1. PRIMA chiudiamo la finestra dell'AlertDialog
      context.pop();
     
      // 2. DOPO diciamo al Cubit di eliminare l'evento
      // Questo farà aggiornare lo stato, farà scattare il BlocListener
      // della schermata sottostante, e chiuderà la pagina senza crash!
      if (context.canPop()) {
           context.pop();
         } else {
           if (SocialCubitUi.qualeMomento == CheMomentoEnum.creazione) {
             context.goNamed(TreScreenCreazioneEventi.name);
           } else {
             context.goNamed(ScreenPostCreazioneUno.routeName);
           }
         }
      final aaa =  await Future.delayed(Duration(milliseconds: 300));
      EventiCubitUi.instanza.eleminaEvento(correctIndex);
      
    }
  ).customShowDialog(context);
}


//********************************************************************************** */
 static Future<void> limiteDate(BuildContext context, String cheCategoria)async{

    await TuttiShowDialog(
          elementiDaInserire: [cheCategoria],
          myEnum: EnumAlertShow.limiteDate,
          onevisibileButton: true, twoVisibileButton:false,
          textButtonOne: AppLocalizations.of(context)!.testoBottonOk, textButtonTwo: '',
          primoBottom: () => context.pop(),
          ).customShowDialog(context);
    }
 
//************************************************************* */
 static Future<void> limiteOrari(BuildContext context, String cheCategoria)async{

    await TuttiShowDialog(
          elementiDaInserire: [cheCategoria],
          myEnum: EnumAlertShow.limiteOrari,
          onevisibileButton: true, twoVisibileButton:false,
          textButtonOne: AppLocalizations.of(context)!.testoBottonOk, textButtonTwo: '',
          primoBottom: () => context.pop(),
          ).customShowDialog(context);
    }
//****************************************************************************** */

static Future<void> creaPrimaGliOrari(BuildContext context)async{

    await TuttiShowDialog(
          myEnum: EnumAlertShow.crearePrimaGliOrari,
          onevisibileButton: true, twoVisibileButton:false,
          textButtonOne: AppLocalizations.of(context)!.testoBottonOk, textButtonTwo: '',
          primoBottom: () => context.pop(),
          ).customShowDialog(context);
    }

//**************************************************************************** */

static Future<void> avvisoOrariAzioneOk(
      BuildContext context, List<String> mySelectDate,
      List<String> newOrari
      )async{

      final aaa = mySelectDate;
      final dateConOrari = OrariDateMoltepliciCubit.instanza.controlloSeHannoOrari();
          
                              
            if(dateConOrari.isNotEmpty){
          
                      await TuttiShowDialog(
                          myEnum: EnumAlertShow.orariAddOUpdate,
                          elementiDaInserire: dateConOrari, 
                          onevisibileButton: true, twoVisibileButton: true,
                          textButtonOne: AppLocalizations.of(context)!.testoBottonSostituisci, 
                          textButtonTwo: AppLocalizations.of(context)!.testoBottonAggiungi,                              
                          primoBottom: ()async{ 
                              
                              await  DateCubitUi.instanza.provaAddMultiOrariConBloc(
                              mySelectDate: mySelectDate,
                              newOrari: newOrari, what: OrariUpdateOrInsertDelete.sostituisci);

                            OrariDateMoltepliciCubit.instanza.emtyGiorniOrariFestiviDataSelected();                   
                                          
                                context.pop();
                                
                              await Avvisi.avvisoOrari(context); 
                                  },
                          secondoBottom: ()async{
                              await DateCubitUi.instanza.provaAddMultiOrariConBloc(
                                  mySelectDate: mySelectDate,
                                  newOrari: newOrari, what: OrariUpdateOrInsertDelete.aggiungi );
                              
                                OrariDateMoltepliciCubit.instanza.emtyGiorniOrariFestiviDataSelected(); 
                              
                                            context.pop();

                                await Avvisi.avvisoOrari(context);       
                                  
                                }
                                ).customShowDialog(context); 
                                    
                              }else if(dateConOrari.isEmpty){
                                          
                              await  context.read<DateCubitUi>().provaAddMultiOrariConBloc(
                                  mySelectDate: mySelectDate,
                                  newOrari: newOrari , what: OrariUpdateOrInsertDelete.sostituisci);
                                                
                            OrariDateMoltepliciCubit.instanza.emtyGiorniOrariFestiviDataSelected(); 
                              
                              await Avvisi.avvisoOrari(context); 
                                              
                                }
      
      }
      */

}