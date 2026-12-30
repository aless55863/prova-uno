// avviso.dart — progetto WEB. FILE NUOVO.
// Mettilo in lib/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/
//
// Avviso al partecipante con il tuo PadreShowGeneralDialog e il pulsante "Ho capito".
// Si usa per tutti i messaggi brevi della pagina web, al posto delle SnackBar.

import 'package:flutter/material.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/presentation/condividi/padre_show_general_dialog.dart'; // ⚠ metti il percorso del tuo file
import 'package:reserve_bot_web/presentation/condividi/pulsante_singolo.dart';

// titolo in grassetto, con un'icona a sinistra se serve (per esempio il segno di spunta verde);
// testo: il messaggio; dettagli: un widget sotto il testo (per esempio i cambiamenti della scheda).
Future<bool> avvisa(

  BuildContext context, {
  String pulsante = 'Ho capito',                       // NUOVO: dopo "Widget? dettagli,"
  Color? colore,
  required String titolo,
  String testo = '',
  Widget? icona,
  Widget? dettagli,
}) async {
  final theme = Theme.of(context).textTheme;
  final risposta = await PadreShowGeneralDialog( 
    titolo: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        if (icona != null) icona,
        Flexible(
          child: Text(titolo, style: theme.titleMedium!.copyWith(fontWeight: FontWeight.w700)),
        ),
      ],
    ),
    corpo: SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          if (testo.isNotEmpty) Text(testo, style: theme.bodyLarge),
          if (dettagli != null) dettagli,
        ],
      ),
    ),
    sfondo: Colors.white,
    offset: const Offset(0, 1),
    interazioneBuilder: (contestoFinestra, onConferma) => SingoloPulsanteMedio(
      onPressed: () => onConferma('sì'),
      sfondoPulsante: colore ?? Colors.lightBlue.shade900,
      testo: Text(
        pulsante,
        style: theme.bodyLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      larghezzaPulsante: AppTheme.widthDispositivoAll * 0.6,
      altezzaPulsante: AppTheme.heightDispositivoAll * 0.06,
    ),
  ).showGeneralDialogScegliTipoCondivisione(context: context);

  return risposta != null; 
}



// NUOVO — Mostra una rotellina finché "lavoro" non finisce.
Future<T> attendi<T>(BuildContext context, Future<T> lavoro) async {
  final navigatore = Navigator.of(context, rootNavigator: true);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const PopScope(canPop: false, child: Center(child: CircularProgressIndicator())),
  );
  try {
    return await lavoro;
  } finally {
    navigatore.pop();
  }
}