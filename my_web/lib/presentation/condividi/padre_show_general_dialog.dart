




import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/condividi/campo_testo_professionale.dart';
import 'package:reserve_bot_web/tastiera.dart';


class PadreShowGeneralDialog {
  
  final Widget titolo;
  final Widget corpo;
  final Widget Function(BuildContext dialogContext, ValueChanged<String> onConferma) interazioneBuilder;
  final Color sfondo;
  final Offset offset;
  final String fileName;
 // final bool tornaIndietro;

  PadreShowGeneralDialog({
    required this.titolo,
    required this.corpo,
    required this.interazioneBuilder,
    required this.sfondo,
    required this.offset,
    this.fileName = ""
  //  required this.tornaIndietro
  });

  Future<String?> showGeneralDialogScegliTipoCondivisione({
    required BuildContext context,
  }) async {
      

    isKeyboardVisible.value = false;
   
    final heightAll = AppTheme.heightDispositivoAll;
    //final theme = titoloStyle;

    return await showGeneralDialog<String>(
      context: context,
      barrierDismissible: false,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            bottom: true, top: false, left: false, right: false,
            child: Material(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: PopScope(
                canPop: false,
                 onPopInvokedWithResult: (didPop, result) async{
                   //se canPop è true anche didPop è true,
                                        if (didPop) return;
                    if (isKeyboardVisible.value) {
                     chiudiTastieraCampo();
                  
                    } else {
                     context.pop();
                    }

                 },
                child: SingleChildScrollView(
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: heightAll * 1
                      
                      ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: sfondo,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, spreadRadius: 5, blurRadius: 10),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensioni.responsiveDiagonale(
                          tipo: LarghezzaAltezza.larghezza,
                          perTutti: 0.02, xxs: 0.03, xs: 0.03, xxl: 0.08, xxxl: 0.08,
                        ),
                        vertical: Dimensioni.responsiveDiagonale(
                          tipo: LarghezzaAltezza.altezza, perTutti: 0.03,
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: ValueListenableBuilder(
                          valueListenable: isKeyboardVisible,
                          builder: (context, value, child) {
                            return Column(
                              spacing: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02),
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                            
                                    //******************************************************** */
                                    child: IconButton(
                                      style: const ButtonStyle(
                                        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
                                      ),
                                      onPressed: () {
                                         dialogContext.pop();
                                         
                                      }, 
                            
                                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                                    ),
                                  ),
                                ),
                                    //****************************************************************** */
                            
                            
                                titolo,
                            
                                corpo,
                
                                
                                interazioneBuilder(
                                  dialogContext,
                                  (valore) => Navigator.pop(dialogContext, valore),
                                ),
                                            
                               
                                    (isKeyboardVisible.value && fileName == "prOrga.reservabot") 
                                ? SizedBox(height: AppTheme.tastieraAltezza / 2)
                                             
                                  : SizedBox(height: 0,),      
                                            
                              ],
                            );
                          }
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: offset,
            // Offset(0, 1) = parte da sotto  ----  Offset(1, 0) = parte da destra ******  Offset(-1, 0) = parte da sinistra
            end: const Offset(0, 0),
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
          child: child,
        );
      },
    );
  }
}

