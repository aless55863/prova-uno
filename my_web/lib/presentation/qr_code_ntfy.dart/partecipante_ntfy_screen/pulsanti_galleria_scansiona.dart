// pulsanti_galleria_scansiona.dart — progetto WEB. SOSTITUISCE tutto il file.
// Si trova in lib/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/
//
// I pulsanti "Galleria" e "Scansiona" della pagina web. Il QR non lo legge più Kotlin
// (QrNativo funziona solo nell'app Android): lo legge il browser con web/leggi_qr.js.
// "Scansiona" apre la fotocamera con il mirino e la lettura parte da sola.
// Poi il partecipante segue la stessa strada del link: PaginaApriEvento.

import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/presentation/condividi/pulsante_singolo.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/ntfy_server.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/avviso.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/pagina_apri_evento.dart';

// Funzioni di web/leggi_qr.js.
// "Galleria": testo del QR, '' se nella foto non c'è un QR, null se il partecipante chiude senza scegliere.
@JS('leggiQrReservebot')
external JSPromise<JSString?> _qrDaFoto();

// "Scansiona": fotocamera con il mirino. Testo del QR, null con "Annulla",
// errore se il browser non dà la fotocamera.
@JS('scansionaQrReservebot')
external JSPromise<JSString?> _qrDaFotocamera();

Widget pulsanti(BuildContext context) {
  final themeText = Theme.of(context).textTheme;

  return Row(
    children: [
      Expanded(
        child: SingoloPulsanteMedio(
          spacing: 8,
          sfondoPulsante: Colors.lightBlue.shade900,
          circularRight: 0,
          icona: Icons.photo_library_outlined,
          coloreIcona: Colors.lightBlue.shade50,
          onPressed: () => _leggi(context, _qrDaFoto()),
          testo: Text(
            'Galleria',
            textAlign: TextAlign.center,
            style: themeText.bodyMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          larghezzaPulsante: AppTheme.widthDispositivoAll * 0.43,
          altezzaPulsante: AppTheme.heightDispositivoAll * 0.06,
        ),
      ),
      Expanded(
        child: SingoloPulsanteMedio(
          sfondoPulsante: Colors.white,
          coloreBordo: Colors.lightBlue.shade900,
          circularLeft: 0,
          icona: Icons.qr_code,
          coloreIcona: Colors.lightBlue,
          onPressed: () => _leggi(context, _qrDaFotocamera()),
          testo: Text(
            'Scansiona',
            textAlign: TextAlign.center,
            style: themeText.bodyMedium!.copyWith(color: Colors.lightBlue.shade900, fontWeight: FontWeight.w700),
          ),
          larghezzaPulsante: AppTheme.widthDispositivoAll * 0.43,
          altezzaPulsante: AppTheme.heightDispositivoAll * 0.06,
        ),
      ),
    ],
  );
}

// Partecipante: sceglie la foto del QR o lo inquadra con la fotocamera → il browser legge il link
// del PR → PaginaApriEvento, come se avesse toccato il link sul social.
// La funzione JavaScript si chiama già dentro il tocco (nell'onPressed): il browser apre la galleria solo così.
Future<void> _leggi(BuildContext context, JSPromise<JSString?> lettura) async {
  String? testo;
  try {
    testo = (await lettura.toDart)?.toDart;
  } catch (e) {
    // Solo "Scansiona": permesso della fotocamera negato, oppure il browser di un social non la dà.
    debugPrint('Fotocamera: $e');
    if (!context.mounted) return;
    await avvisa(
      context,
      titolo: 'Fotocamera non disponibile',
      testo:
          'Il browser non permette di usare la fotocamera. Fai uno screenshot del QR e tocca «Galleria», '
          'oppure apri reservebot.org in Chrome o in Safari. Se hai negato il permesso, puoi riattivarlo '
          'dalle impostazioni del sito nel browser.',
    );
    return;
  }
  if (testo == null || !context.mounted) return; // il partecipante ha chiuso senza scegliere

  final argomento = NtfyServer.argomentoDaLink(testo);
  if (argomento == null) {
    await avvisa(
      context,
      titolo: testo.isEmpty ? 'Nessun QR trovato' : 'QR non valido',
      testo: testo.isEmpty
          ? 'Nella foto non c\'è un QR leggibile. Prova con una foto in cui il QR è intero, nitido e ben illuminato.'
          : 'Questo QR non è di Reserve bot. Usa il QR che il PR ha pubblicato sul social.',
    );
    return;
  }

  context.goNamed(PaginaApriEvento.name, pathParameters: {'argomento': argomento});
}
