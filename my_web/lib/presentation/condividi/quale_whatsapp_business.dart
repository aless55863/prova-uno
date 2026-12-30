


/*


import 'package:flutter/services.dart';

//**************************************************************************** */

 


class FileReceiveService {
  static const EventChannel _eventChannel = EventChannel('com.reserve_bot/riceviFileBroadcast');

  static final Stream fileStream = _eventChannel.receiveBroadcastStream().asBroadcastStream();

}



class QualeWhatsApp {
  static const platform = MethodChannel('com.reserve_bot/condividiFile');


   static Future<String?> salvaContattoPr({required String nome, required String numero}) async {
  final salvato = await platform.invokeMethod<bool>('addContact', {'name': nome, 'phone': numero});
  return salvato == true ? "valido" : null;
}


   static Future<bool?> contattoPresente(String numero) async {
  return platform.invokeMethod<bool>('contactExists', {'phone': numero});
}


     static Future<List<String>> prScieglieFilePartecipanteDaImportare() async {
  final lista = await platform.invokeListMethod<String>('importFiles');
  return lista ?? [];
}



// PR: apre l'elenco dei gestori file; restituisce i testi JSON dei file scelti
static Future<List<String>> scegliFileConGestore() async {
  final lista = await platform.invokeListMethod<String>('importFilesFileManager');
  return lista ?? [];
}



  // Toglie spazi, "+", trattini e lo "00" iniziale: wa.me vuole solo cifre, con il prefisso internazionale.
static String normalizzaNumero(String numero) {
  var cifre = numero.replaceAll(RegExp(r'[^0-9]'), '');
  if (cifre.startsWith('00')) cifre = cifre.substring(2);
  return cifre;
}

// PARTECIPANTE: apre la chat WhatsApp del PR con il testo già scritto.
// Restituisce false se il numero è vuoto o se WhatsApp non si apre.
static Future<bool> apriChatWhatsApp({
  required String numero,
  required String testo,
  required String pacchetto,
}) async {
  final cifre = normalizzaNumero(numero);
  if (cifre.isEmpty) return false;
  final indirizzo = 'https://wa.me/$cifre?text=${Uri.encodeComponent(testo)}';
  final ok = await platform.invokeMethod<bool>(
    'apriWhatsApp',
    {'url': indirizzo, 'packageName': pacchetto},
  );
  return ok == true;
}


/*
  static Future<void> condividiEventoPartecipanti({
   required BuildContext context,
   required String fileName,
   required int idEvento
    }) async {
     Color impostzColori = (fileName == "prOrga.reservabot") ? Colors.brown : (fileName == "orgaPr.reservabot") ? Colors.lightBlue.shade900 : Colors.teal;
    
    String jsonEvento = '';
 
   final theme = Theme.of(context).textTheme;
   final appLocalizations = AppLocalizations.of(context)!;
   final stileDescrizione = theme.bodyMedium!.copyWith(color: impostzColori, fontWeight: FontWeight.w500); 

    try {
      // 1. Chiediamo a Kotlin quali app WhatsApp sono presenti
      final List<dynamic> installedApps = await platform.invokeMethod('getInstalledWhatsAppApps');
      final List<String> appsWhatsApp = installedApps.cast<String>();

      if (appsWhatsApp.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(appLocalizations.messagioAppsWhatsAppVuote), duration: Duration(seconds: 20),
          ),
        );
        return;
      }

      // 2. Se è presente solo un'app, inviamo direttamente
      if (appsWhatsApp.length == 1) {

        if(fileName == "schedaEvento.reservabot"){  

           final tornaNulla = await PadreShowGeneralDialog(
              offset: Offset(0, 1),            
              titolo:  Text(appLocalizations.testoInviaEvento, style: theme.titleSmall!.copyWith(color: Colors.blueGrey.shade700, fontWeight: FontWeight.w600),),            
              sfondo: Colors.white,
              
              corpo: CardCliccabile(
                
                colore: Colors.teal, 
                     icona: Icons.calendar_month,
                      descrizione: Text(appLocalizations.descrizioneInviaEvento, style: theme.bodyMedium!.copyWith(color: Colors.teal, fontWeight: FontWeight.w400),),
                    ),
                
              
              interazioneBuilder: (dialogContext, onConferma) => SingoloPulsanteMedio(
                larghezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.70),
            altezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.055, l: 0.05, xl: 0.05, xxl: 0.05, xxxl: 0.05), 
                testo: Text(AppLocalizations.of(context)!.condividiEvento, style: theme.titleSmall!.copyWith(color: Colors.teal, fontWeight: FontWeight.w500)),
                coloreBordo: Colors.teal,
                spacing: 6,
                icona: Icons.share, coloreIcona: Colors.red,
                
                onPressed: () async{
                  if(context.mounted){
                       jsonEvento = await EventiCubitUi.instanza.eventoComeJson(idEvento);
                     await  inviaToPackage(jsonEvento: jsonEvento, cheWhatsApp: appsWhatsApp.first, fileName: fileName);
                            context.pop();
                           
                           }
       
                            onConferma('non serve');
                },
               
             ),
            ).showGeneralDialogScegliTipoCondivisione(context: context);
       
        }

        if(fileName != "schedaEvento.reservabot"){
              final tornaNulla = await PadreShowGeneralDialog(
              fileName: "prOrga.reservabot",
              offset: Offset(0, 1),            
              titolo:  Text(appLocalizations.titoloCondividiPartecipante, style: theme.titleSmall!.copyWith(color: Colors.blueGrey.shade700, fontWeight: FontWeight.w600),),            
              sfondo: Colors.white,
              //prOrga.reservabot   orgaPr.reservabot
              corpo: CardCliccabile(
                conTextField: (fileName == "prOrga.reservabot") ? true : false,
                testoTextField: Text(AppLocalizations.of(context)!.mettiNickName, style: theme.bodyMedium!.copyWith(color: Colors.brown, fontWeight: FontWeight.w500)),
                fileName: fileName,
               
                colore:  impostzColori, 
                icona: Icons.calendar_month,
                descrizione: 
                      (fileName == "prOrga.reservabot")
                      ? Text("")
                      : (fileName == "orgaPr.reservabot") 
                      ? Text(appLocalizations.descrizioneCondivideListaPartecipantiFile, style: stileDescrizione) 
                      : Text(appLocalizations.descrizioneCondivideListaPartecipantiTesto, style: stileDescrizione) 
                      
                    ),
                
              
              interazioneBuilder: (dialogContext, onConferma) => Padding(
                padding: const EdgeInsets.only(top: 8),
                child: SingoloPulsanteMedio(
                  larghezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.70),
                            altezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.055, l: 0.05, xl: 0.05, xxl: 0.05, xxxl: 0.05), 
                  testo: Text(AppLocalizations.of(context)!.condividi, style: theme.bodyLarge!.copyWith(color:
                  impostzColori, fontWeight: FontWeight.w600
                   )),
                  coloreBordo: impostzColori,
                  spacing: 6,
                  icona: Icons.share, coloreIcona: Colors.red,
                  
               onPressed: () async {
                     const numeroPr = '+39dafare';
                     const nomePr = 'piripicchio';

                         final presente = await QualeWhatsApp.contattoPresente(numeroPr);

                  if (presente != true) {   // false oppure null (permesso non concesso)
                   final salvato = await QualeWhatsApp.salvaContattoPr(nome: nomePr, numero: numeroPr);
                  if (!context.mounted) return;
                     if (salvato == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Contatto non salvato. Riprova.')),
                     );
                   return;
                    }
              }

                  jsonEvento = await PartecipantiEventiCubitUi.instanza.partecipantiComeJson(idEvento);
                  if (jsonEvento.isNotEmpty) {
                 await inviaToPackage(jsonEvento: jsonEvento, cheWhatsApp: appsWhatsApp.first, fileName: fileName);
                 }
                     if (context.mounted) context.pop();
                         onConferma('non serve');
            },
                 
                             ),
              ),
            ).showGeneralDialogScegliTipoCondivisione(context: context);

               
        }
        
        return;
      
      }


/*
      // 3. Se sono presenti sia WhatsApp che Business, mostriamo il Dialog Flutter
      if (context.mounted) {

 
          
           final tornaNulla = await PadreShowGeneralDialog(
              offset: Offset(0, 1),
              sfondo: Colors.white,
              titolo: (fileName == "schedaEvento.reservabot") ?
               Text(appLocalizations.testoInviaEvento, style: theme.titleSmall!.copyWith(color: Colors.black, fontWeight: FontWeight.w600),)
               :
               Text(appLocalizations.testoInviaPartecipanti,  style: theme.bodyLarge!.copyWith(color: Colors.black),),
              
              
             // corpo: (fileName == "schedaEvento.reservabot") ?
              corpo: (fileName == "schedaEvento.reservabot") 
                    ? CardCliccabile(
                      
                      colore: Colors.teal, 
                             icona: Icons.calendar_month,
                             descrizione: Text(appLocalizations.testoInviaEventoDueWhatsapp, style: theme.bodyMedium!.copyWith(color: Colors.teal, fontWeight: FontWeight.w400)),
                    )
               
                  :
                    
                  CardCliccabile(
                conTextField: (fileName == "prOrga.reservabot") ? true : false,
                testoTextField: Text(AppLocalizations.of(context)!.mettiNickName, style: theme.bodyMedium!.copyWith(color: Colors.brown, fontWeight: FontWeight.w500)),
                fileName: fileName,
                
                colore:  impostzColori, 
                     icona: Icons.calendar_month,
                descrizione: 
                      (fileName == "prOrga.reservabot")
                      ? Text("")
                      : (fileName == "orgaPr.reservabot") 
                      ? Text(appLocalizations.descrizioneCondivideListaPartecipantiFile , style: stileDescrizione,)
                      : Text(appLocalizations.descrizioneCondivideListaPartecipantiTesto, style: stileDescrizione,),
                    ),
                interazioneBuilder: (dialogContext, onConferma) => CheWhatsAppPulsanti(
                idEvento: idEvento,
                fileName: fileName,
                onConferma: onConferma,
             ),
            ).showGeneralDialogScegliTipoCondivisione(context: context);


      }

      */
    } on PlatformException catch (e) {
      debugPrint("Errore condivisione: ${e.message}");
    }
  }

*/

/*
  static Future<void> inviaToPackage({
   required String jsonEvento, required String cheWhatsApp, required String fileName}) async {
    await platform.invokeMethod('shareFileToPackage', {
      'jsonContent': jsonEvento,
      'fileName': fileName,
      'packageName': cheWhatsApp,

    });
  }



}

*/
*/
 


