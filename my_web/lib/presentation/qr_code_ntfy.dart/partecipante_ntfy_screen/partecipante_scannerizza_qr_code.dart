import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/presentation/bottom_navigation_bar.dart';
import 'package:reserve_bot_web/presentation/condividi/card_cliccabile_o_no.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/ntfy_server.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/avviso.dart'; // NUOVO
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/cardEventoNtfy.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/pulsanti_galleria_scansiona.dart';


final ValueNotifier<int?> chatSimulata = ValueNotifier<int?>(null); 


class PartecipanteScannerEvento extends StatefulWidget {
  static final String name = '/scannerEventoPage';

  final bool? esitoInvia;
  final int? eventoGiaPrenotato; // NUOVO: idUnivoco, se il partecipante riapre un evento già prenotato

  const PartecipanteScannerEvento({super.key, this.esitoInvia, this.eventoGiaPrenotato});

  @override
  State<PartecipanteScannerEvento> createState() =>
      _PartecipanteScannerEventoState();
}

class _PartecipanteScannerEventoState extends State<PartecipanteScannerEvento> {
  @override
  void initState() {
    super.initState();
    EventiCubitUi.instanza.queryAllEventi();
    chatSimulata.value = null;
    WidgetsBinding.instance.addPostFrameCallback((_) => _controllaSchede()); // NUOVO
  }

  // NUOVO — Il partecipante apre la pagina: se un PR ha cambiato la scheda di un suo evento,
  // la pagina salva la scheda nuova e glielo dice. Se arriva da un evento già prenotato
  // (link, Galleria o Scansiona), un solo avviso "Hai già prenotato" contiene anche i cambiamenti.
  Future<void> _controllaSchede() async {
    final schedeCambiate = await EventiCubitUi.instanza.controllaSchede();
    if (!mounted) return;
    final dettagli = schedeCambiate.isEmpty ? null : _Cambiamenti(schedeCambiate);

    final idPrenotato = widget.eventoGiaPrenotato;
    if (idPrenotato != null) {
      final titolo = EventiCubitUi.instanza.state.listaEventi
              .where((e) => e.idEvento == idPrenotato)
              .firstOrNull
              ?.titoloEvento ??
          '';
      await avvisa(
        context,
        icona: Icon(Icons.check, color: Colors.green.shade600, size: 28),
        titolo: 'Hai già prenotato',
        testo: 'Sei stato/a inserito/a correttamente in lista per partecipare all\'evento «$titolo». '
            'Tocca il pulsante dell\'evento per vedere i dettagli, modificarli o eliminare la tua partecipazione.',
        dettagli: dettagli,
      );
    } else if (dettagli != null) {
      await avvisa(
        context,
        titolo: schedeCambiate.length == 1 ? 'Evento modificato' : 'Eventi modificati',
        dettagli: dettagli,
      );
    }
  }

  @override
  void dispose() {
    NtfyServer.fermaAscolto(); //chiude tutto. il partecipante esce: l'app chiude il GET
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

   
    
    final themeText = Theme.of(context).textTheme;
        
    return Scaffold(
      appBar: AppBar(
        leading: null,

        backgroundColor: Colors.lightBlue.shade900,
        title: Text(
          'Scansiona il QR dell\'evento',
          style: themeText.bodyMedium!.copyWith(color: Colors.white),
        ),
      ),
      bottomNavigationBar: BottomNavigationBarPartecipanti(),
      body: Center(
        child: BlocBuilder<EventiCubitUi, EventiState>(
          bloc: EventiCubitUi.instanza,
          builder: (context, state) {
            debugPrint('scanner ricostruito: ${state.listaEventi.length} eventi');
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
        
                if (state.listaEventi.isEmpty)  //!! immagine
        
                  Container(
                    height: AppTheme.heightDispositivoAll * 0.25,
                    width: AppTheme.widthDispositivoAll * 0.90,
                    margin: EdgeInsetsDirectional.only(top: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02)),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Card(
                      // color: Colors.red,
                     
        
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: Colors.lightBlue.shade50,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 12,
                      shadowColor: Colors.grey.shade300,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: FadeInImage(
                          placeholderFit: BoxFit.contain,
                          placeholder: const AssetImage(
                            // image.urlAssets
                            'assets/images/loading.gif',
                          ),
                          image: AssetImage(
                            'assets/images/eventi.png',
                          ),
        
                          height: Dimensioni.responsiveDiagonale(
                            tipo: LarghezzaAltezza.altezza, perTutti: 0.22, m: 0.23, l: 0.23, xl: 0.26, xxl: 0.30, xxxl: 0.30,
                          ),
        
                          width: Dimensioni.responsiveDiagonale(
                            tipo: LarghezzaAltezza.larghezza, perTutti: 0.80,  xxs: 0.40,  l: 0.45,  xl: 0.40,  xxl: 0.40,  xxxl: 0.40,
                          ),
        
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
        
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: CardCliccabile(
                    marginiOrizzontali: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.05),
                    marginiVerticali: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02),
                    circularCard: 20,
                    bordo: 0.55,
                    conIcona: false,
                    colore: Colors.lightBlue.shade900,
                    titolo: Text(
                      "Come partecipare all' evento",
                      style: themeText.bodyLarge!.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    descrizione: Text("Se vuoi assistere all' evento , tocca il pulsante galleria per scegliere il QR code (prima fai lo screenshot del QR dell' evento sul social ). Oppure tocca il pulsante 'scansiona' per inquafrare con la tua fotocamera il QR code dell' evento ",
                    style: themeText.bodyMedium!.copyWith(color: Colors.black, fontWeight: FontWeight.w400),
                    ),
                     
                
                    extra: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: pulsanti(context),
                    ),
                  ),
                ),
        
                            
                     Expanded(
                      child: ListView.builder(
                        itemCount: state.listaEventi.length,
                        itemBuilder: (context, index) {
                          final eventoCorrente = state.listaEventi[index];
        
                          return CardEventoNtfy(
                            key: ValueKey(eventoCorrente.idEvento), // NUOVO
                            eventModel: eventoCorrente,
                           
                           
                          );
                        },
                      ),
                    )
                  
               
              ],
            );
          },
        ),
      ),
    );
  }
}


// NUOVO — Cambiamenti delle schede dentro l'avviso: per ogni campo il valore nuovo in grassetto
// e sotto quello di prima, piccolo e barrato. I testi del PR stanno in un riquadro giallo.
class _Cambiamenti extends StatelessWidget {
  const _Cambiamenti(this.schede);

  final List<SchedaCambiata> schede;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        for (final scheda in schede) ...[
          Text('Il PR ha cambiato «${scheda.titolo}»', style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w700)),
          for (final c in scheda.cambiamenti)
            c.prima == null ? _testoDelPr(c, t) : _riga(c, c.prima!, t),
        ],
      ],
    );
  }

  Widget _testoDelPr(Cambiamento c, TextTheme t) => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: Colors.amber.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border(left: BorderSide(color: Colors.amber.shade700, width: 4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(c.nome, style: t.bodySmall!.copyWith(color: Colors.brown.shade600, fontWeight: FontWeight.w600)),
            Text(c.dopo, style: t.bodyLarge),
          ],
        ),
      );

  Widget _riga(Cambiamento c, String prima, TextTheme t) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(c.nome, style: t.bodyMedium!.copyWith(color: Colors.blueGrey.shade600))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(c.dopo, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w700)),
              Text(
                prima,
                style: t.bodySmall!.copyWith(color: Colors.blueGrey.shade400, decoration: TextDecoration.lineThrough),
              ),
            ],
          ),
        ],
      );
}




class BottomNavigationBarPartecipanti extends StatelessWidget {
  const BottomNavigationBarPartecipanti({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    //  final allWidth = AppTheme.widthDispositivoAll;
    // final qualeMomento = SocialCubitUi.qualeMomento;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: Dimensioni.responsiveDiagonale(
          tipo: LarghezzaAltezza.altezza,
          perTutti: 0.005,
          xl: 0.008,
          xxl: 0.01,
          xxxl: 0.01,
        ),
      ),
      decoration: BoxDecoration(color: Colors.lightBlue.shade900),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "QR Code",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

              onTap: () async {},
            ),

            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "da fare",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

              onTap: () async {},
            ),

            CustomNavButton(
              iconWidget: Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: Colors.white,
                    size: Dimensioni.responsiveDiagonale(
                      tipo: LarghezzaAltezza.larghezza,
                      perTutti: 0.06,
                    ),
                  ),
                ],
              ),
              testo: Text(
                "da fare",
                style: theme.bodySmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),

              indicatorColor: Colors.white.withValues(alpha: 0.2),

              onTap: () async {},
            ),
          ],
        ),
      ),
    );
  }
}