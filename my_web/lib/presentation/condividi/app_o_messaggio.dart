
import 'package:flutter/material.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/presentation/condividi/card_cliccabile_o_no.dart';
import 'package:reserve_bot_web/presentation/condividi/pulsante_singolo.dart';




class AppOmessaggio extends StatelessWidget {

  final Function(String value) onConferma;
  final bool cliccabile;
  final Color coloreCard;
  final IconData? iconaUno;
  final IconData? iconaDue;
  final IconData? iconaTre;
  final bool cheIcona;
  final bool conIcona;
  final bool conPulsante;
 

  const AppOmessaggio({super.key,
   required this.onConferma,
   required this.cliccabile,
   required this.coloreCard,
   this.iconaUno,
   this.iconaDue,
   this.iconaTre,
   required this.cheIcona,
   this.conIcona = true,
   this.conPulsante = false
    
   });


@override
Widget build(BuildContext context) {

  final appLocalizations = AppLocalizations.of(context)!;

  final theme = Theme.of(context).textTheme;
  final stileDescrizione = theme.bodySmall!.copyWith(color: Colors.blueGrey, fontWeight: FontWeight.w500);
     
  final stileTitolo = theme.bodyLarge!.copyWith(fontWeight: FontWeight.w600, color: coloreCard);
       

  return Padding(
    padding: const EdgeInsets.fromLTRB(5, 8, 5, 24),
    child: Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
      
          CardCliccabile(
           conIcona: (conIcona) ? true : false,
          colore: coloreCard,
          icona: (cheIcona) ? iconaUno! : iconaUno!,
          titolo: Row( 
            spacing: 5,
            children: [
            Text(appLocalizations.testoPr, style: stileTitolo,), 
            Icon(Icons.arrow_forward, color: Colors.red.shade300,),
             Text(appLocalizations.testoOrganizzatore,  style: stileTitolo,),
          ],),
          // "Organizzatore -> Staff porta",
          descrizione: Text(appLocalizations.descrizionePrOrganizatore, style: stileDescrizione) ,
          
         
             conPulsante: conPulsante,
             pulsante: _pulsante(context: context,
              fileName: 'prOrga.reservabot', 
              onTap: (cliccabile)
           ? ()=> onConferma('prOrga.reservabot')
           : null  
              ),
             conTextField: false,

           
          
        ),




         CardCliccabile(
           conIcona: (conIcona) ? true : false,
          colore: coloreCard,
          icona: (cheIcona) ? iconaDue! : iconaUno!,
          titolo: Row( 
            spacing: 5,
            children: [
            Text(appLocalizations.testoOrganizzatore, style: stileTitolo,), 
            Icon(Icons.arrow_forward, color: Colors.red.shade300,),
             Text(appLocalizations.testoStaffPorta,  style: stileTitolo,),
          ],),
          // "Organizzatore -> Staff porta",
          descrizione: Text(appLocalizations.descrizioneOrganizatoreStaff, style: stileDescrizione) ,
         
             conPulsante: conPulsante,
             pulsante: _pulsante(
              context: context,
               fileName: 'orgaPr.reservabot',
                onTap: (cliccabile)
           ? ()=> onConferma('orgaPr.reservabot')
           : null  
                ),

             conTextField: false,

          
        ),


        
        CardCliccabile(
           conIcona: (conIcona) ? true : false,
          colore: coloreCard,
          icona: (cheIcona) ? iconaTre! : iconaUno!,
          // Icons.chat_bubble_outline,
          titolo:  Text(appLocalizations.titoloMessaggioDiTesto, style: stileTitolo,) ,
          descrizione: Text(appLocalizations.descrizionePartecipantiMessagioTesto, style: stileDescrizione) ,
          conPulsante: conPulsante,
          conTextField: false,
          pulsante: _pulsante(
            context: context,
             fileName: 'messaggioTesto.reservabot',
              onTap: (cliccabile)
           ? ()=> onConferma('messaggioTesto.reservabot')
           : null 
              ),


         
        ),
       
      SizedBox(height: 5,),


      ],
    ),
  );
}
}



Widget _pulsante({required BuildContext context,   required String fileName, 
  required dynamic Function()? onTap

}){
   
final theme = Theme.of(context).textTheme;
return SingoloPulsanteMedio(
                              
                              larghezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.55, l: 0.55, xl: 0.55, xxl: 0.55, xxxl: 0.55),
                              altezzaPulsante: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.05, l: 0.05, xl: 0.05, xxl: 0.05, xxxl: 0.05), 
                                sfondoPulsante: (fileName == "prOrga.reservabot") ? Colors.lightBlue.shade900
                                :  (fileName == "orgaPr.reservabot") ?  Colors.lightBlue.shade700 : Colors.teal.shade100,
                              testo: Text(AppLocalizations.of(context)!.condividi, style: theme.bodyLarge!.copyWith(color:
                              (fileName == "prOrga.reservabot") ? Colors.white :  (fileName == "orgaPr.reservabot") ? Colors.white : Colors.lightBlue.shade900,
                                fontWeight: (fileName == "orgaPr.reservabot") ? FontWeight.w700 : FontWeight.bold)),
                             coloreBordo: (fileName == "prOrga.reservabot") ? Colors.transparent
                                :  (fileName == "orgaPr.reservabot") ?  Colors.lightBlue.shade900 : Colors.transparent,
                              onPressed: onTap,
                               );


  
}



