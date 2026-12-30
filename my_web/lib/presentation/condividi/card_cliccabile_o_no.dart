


import 'package:flutter/material.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/condividi/campo_testo_professionale.dart';

class CardCliccabile extends StatelessWidget {
  final Color colore;
  final IconData? icona;
  final Widget? titolo;
  final Widget? descrizione;
  
  final String? etichetta;
  final Widget? extra;
  final VoidCallback? onTap;
  final bool conIcona;
  final bool conPulsante;
  final Widget? pulsante;
  final bool conTextField;
  final String? hintTextField;
  final Widget? testoTextField;
  final double? bordo;
  final double circularCard;
  final double marginiOrizzontali;
  final double marginiVerticali;
  final String fileName;
  final double paddingVerticale;
  final double paddingOrizzontale;
  

  const CardCliccabile({
    super.key,
    required this.colore,
    this.icona,
    this.titolo,
    this.descrizione,
    this.etichetta,
    this.onTap,
    this.extra,
    this.conIcona = true,
    this.conPulsante = false,
    this.conTextField = false,
    this.testoTextField,
    this.hintTextField,
    this.bordo = 0.35,
    this.fileName = '',
    this.circularCard = 16,
    this.marginiOrizzontali = 0,
    this.marginiVerticali = 0,
    this.pulsante,
    this.paddingOrizzontale = 10,
    this.paddingVerticale = 10
  });

  @override
Widget build(BuildContext context) {

  
  final theme = Theme.of(context).textTheme;
  return Card(
    
    elevation: 0,
    margin: EdgeInsetsGeometry.symmetric(
      vertical: marginiVerticali,
      horizontal: marginiOrizzontali
    ),
    clipBehavior: Clip.antiAlias,
    color: colore.withValues(alpha: 0.06),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(circularCard),
      side: BorderSide(color: colore.withValues(alpha: bordo)),
    ),
    child: InkWell(
      onTap: null,
      child: Padding(
        padding:  EdgeInsets.symmetric(
          vertical: paddingVerticale, horizontal: paddingOrizzontale
         ),
        child: Column(
          children: [
            Row(
              children: [
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (titolo != null)
                        Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: titolo)
                        ),
                     
                     if(conTextField)
                       Column(
                       
                         children: [
                           Padding(
                             padding: const EdgeInsets.only(top: 15),
                             child: testoTextField),
                           Padding(
                             padding: const EdgeInsets.only(top: 15, bottom: 8),
                             child: CampoTestoProfessionale(suggerimento: hintTextField),
                           ),
                           
                     
                         ],
                       ),
                     
                      Row(
                        children: [
                          if(conIcona &&  !conTextField)
                          CircleAvatar(
                            radius: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.05, xxl: 0.04, xxxl: 0.04),
                            backgroundColor: colore.withValues(alpha: 0.15),
                            child: Icon(icona, color: colore, size:
                              Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.07, xxl: 0.05, xxxl: 0.05)
                             
                             ), ),
                          
                           if(conIcona &&  !conTextField)
                           SizedBox(width:Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.03)),
                         
                          if(!conTextField && descrizione != null)
                          Expanded(child: descrizione!),

                        ],
                      ),

                         if(conPulsante)
                         Padding(
                           padding: EdgeInsets.only(
                            top: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.015)),
                           child: Center(
                             child: pulsante
                           ),
                         )
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (extra != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Column(
                  children: [
                   // const Divider(height: 1),
                    extra!,
                  ],
                ),
              ),
          ],
        ),
      ),
    ),
  );
}


}

