// pagina_apri_evento.dart — progetto WEB. SOSTITUISCE tutto il file.
// Si trova in lib/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/
//
// Il partecipante tocca il link, oppure legge il QR con "Galleria" o "Scansiona":
// il browser apre /e/<argomento del PR> → questa pagina:
//   1. GET /scheda/<argomento del PR>
//   2. il partecipante ha già inviato la prenotazione (POST) per questo evento?
//      sì → PartecipanteScannerEvento con l'avviso "Hai già prenotato"; lì vede la prenotazione
//           e può modificarla
//      no → salva la scheda nella tabella Eventi (IndexedDB) e apre la chat
// Se la scheda non c'è (evento finito o annullato) o manca la rete, lo dice e offre
// il pulsante per tornare agli eventi del partecipante.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/condividi/pulsante_singolo.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart'; // NUOVO
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/page_ui_chat_simulata.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/ntfy_server.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/partecipante_scannerizza_qr_code.dart';

class PaginaApriEvento extends StatefulWidget {
  static const String name = 'apriEvento';

  final String argomento; // argomento del PR, preso dall'indirizzo
  const PaginaApriEvento({super.key, required this.argomento});

  @override
  State<PaginaApriEvento> createState() => _PaginaApriEventoState();
}

class _PaginaApriEventoState extends State<PaginaApriEvento> {
  bool _nonDisponibile = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _apri());
  }

  Future<void> _apri() async {
    final router = GoRouter.of(context);
    final scheda = await NtfyServer.leggiScheda(widget.argomento);
    final idUnivoco = scheda?['idUnivoco'];
    if (scheda == null || idUnivoco is! int) {
      if (mounted) setState(() => _nonDisponibile = true);
      return;
    }

    // NUOVO — Prenotazione già inviata (ntfyInviatoIl c'è solo dopo un POST riuscito):
    // niente chat, il partecipante va ai suoi eventi. PartecipanteScannerEvento riceve l'evento
    // e mostra l'avviso "Hai già prenotato" (con i cambiamenti del PR, se ci sono).
    final prenotazione = await PartecipantiEventiCubitUi.instanza.queryPartecipanteChat(idEvento: idUnivoco.toString());
    if (prenotazione['ntfyInviatoIl'] != null) {
      router.goNamed(PartecipanteScannerEvento.name, extra: idUnivoco);
      return;
    }

    await EventiCubitUi.instanza.salvaEventoBroadcast(scheda);

    // Una sola navigazione: GoRouter costruisce la pila [pagina principale, chat].
    router.goNamed(
      ChatPageSimulazione.name,
      extra: {'idUnivoco': idUnivoco, 'prOpartecipante': PrOpartecipante.partecipante},
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    if (!_nonDisponibile) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 24,
            children: [
              Text(
                'Questo evento non è disponibile: è terminato, è stato annullato, '
                'oppure manca la connessione.',
                textAlign: TextAlign.center,
                style: theme.bodyLarge,
              ),
              SingoloPulsanteMedio(
                onPressed: () => context.goNamed(PartecipanteScannerEvento.name),
                sfondoPulsante: Colors.lightBlue.shade900,
                testo: Text(
                  'I tuoi eventi',
                  style: theme.bodyLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                larghezzaPulsante: 260,
                altezzaPulsante: 50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
