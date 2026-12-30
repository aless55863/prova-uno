
// app_routes.dart — progetto WEB. SOSTITUISCE tutto il file.
//
// Rotte:
//   /scannerEventoPage                       pagina principale del partecipante (i suoi eventi)
//   /scannerEventoPage/SimulazioneChatPage   chat        (si apre sopra la pagina principale)
//   /scannerEventoPage/dentroCardNtfy        dettagli    (si apre sopra la pagina principale)
//   /e/<argomento del PR>                    indirizzo del QR: scarica la scheda e apre la chat
//
// La chat e i dettagli sono rotte "figlie" della pagina principale: così, quando il partecipante
// arriva dal QR, la pila è [pagina principale, chat] e il pulsante indietro torna ai suoi eventi.
// I nomi delle rotte non cambiano: pushNamed(ChatPageSimulazione.name, ...) funziona come prima.

import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/chat_simulata/page_ui_chat_simulata.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/dentro_card_ntfy.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/partecipante_scannerizza_qr_code.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/pagina_apri_evento.dart';

class AppRouter {
  AppRouter();

  static const _paginaPrincipale = '/scannerEventoPage';

  GoRouter routes() => GoRouter(
        // Usata solo quando l'indirizzo nel browser è la radice "/".
        initialLocation: _paginaPrincipale,

        // Indirizzo sconosciuto (scritto a mano o vecchio): torna alla pagina principale.
        onException: (_, __, router) => router.go(_paginaPrincipale),

        routes: [
          GoRoute(
            path: _paginaPrincipale,
            name: PartecipanteScannerEvento.name,
            builder: (context, state) {
               final extra = state.extra;
             return PartecipanteScannerEvento(eventoGiaPrenotato: extra is int ? extra : null);
         },

            routes: [
              GoRoute(
                path: 'SimulazioneChatPage',
                name: ChatPageSimulazione.name,
                // Il browser può ricaricare la pagina: senza "extra" la chat non sa quale evento aprire.
                redirect: (context, state) => state.extra == null ? _paginaPrincipale : null,
                builder: (context, state) {
                  final perExtra = state.extra! as Map<String, dynamic>;
                  return ChatPageSimulazione(
                    idUnivoco: perExtra['idUnivoco'] as int,
                    prOpartecipante: perExtra['prOpartecipante'] as PrOpartecipante,
                  );
                },
              ),
              GoRoute(
                path: 'dentroCardNtfy',
                name: DentroCardNtfy.name,
                redirect: (context, state) => state.extra == null ? _paginaPrincipale : null,
                builder: (context, state) {
                  final extraCardNtfy = state.extra! as Map<String, dynamic>;
                  return DentroCardNtfy(
                    evento: extraCardNtfy['evento'] as EventoModel,
                    partecipante: extraCardNtfy['partecipante'] as PartecipantiModelEventiUi,
                  );
                },
              ),
            ],
          ),

          // Indirizzo contenuto nel QR: https://reservebot.parteci.workers.dev/e/<argomento del PR>
          GoRoute(
            path: '/e/:argomento',
            name: PaginaApriEvento.name,
            builder: (context, state) => PaginaApriEvento(argomento: state.pathParameters['argomento']!),
          ),
        ],
      );
}