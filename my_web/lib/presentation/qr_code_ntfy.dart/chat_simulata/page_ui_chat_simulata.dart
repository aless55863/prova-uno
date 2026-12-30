





import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/generated/l10n/app_localizations.dart';
import 'package:reserve_bot_web/presentation/cubit/eventi_cubit_ui.dart';
import 'package:reserve_bot_web/presentation/cubit/partecipanti_eventi_ui_cubit.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_messaggio_simulato.dart';
import 'package:reserve_bot_web/presentation/cubit/cubit_momentanei_simulazione.dart';
import 'package:reserve_bot_web/presentation/qr_code_ntfy.dart/partecipante_ntfy_screen/partecipante_scannerizza_qr_code.dart';
import 'package:reserve_bot_web/tastiera.dart';




class ChatPageSimulazione extends StatefulWidget {


  static String name = '/SimulazioneChatPage';
  
  final int idUnivoco;
  final PrOpartecipante prOpartecipante;

 // final String? idEventoSingolo;

  const ChatPageSimulazione({super.key, required this.idUnivoco, required this.prOpartecipante});

  @override
  State<ChatPageSimulazione> createState() => _ChatPageSimulazioneState();
}

class _ChatPageSimulazioneState extends State<ChatPageSimulazione> {
  
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();
  
  late final CubitSimulazioneChat _cubit;

  OverlayEntry? _keyboardOverlay;
  bool _isUpperCase = false;

  @override
  void initState() {
    super.initState();
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    _cubit = CubitSimulazioneChat(
      locale: locale, 
      idEventoSingolo: widget.idUnivoco,
      prOpartecipante: widget.prOpartecipante
      )..inizia();

    // Quando la tastiera si apre/chiude la lista cambia altezza: torna in fondo
    isKeyboardVisible.addListener(_dopoCambioTastiera);
  }

  @override
  void dispose() {
    isKeyboardVisible.removeListener(_dopoCambioTastiera);
    _chiudiTastiera(inDispose: true);
    _cubit.close(); // chiude anche la conversazione finta nel database
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _dopoCambioTastiera() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _vaiInFondo());
  }

  // ---------------------------------------------------------------------------
  // TASTIERA CUSTOM
  // ---------------------------------------------------------------------------
  void _mostraTastiera() {
    if (_keyboardOverlay != null) return; // già aperta

    _keyboardOverlay = OverlayEntry(
      builder: (_) => Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: FlutterCustomKeyboard(
              controller: _controller,
              isUpperCase: _isUpperCase,
              onShiftPressed: () {
                _isUpperCase = !_isUpperCase;
                _keyboardOverlay?.markNeedsBuild();
              },
              // La tastiera scrive già nel controller: qui non serve altro
              onChanged: (_) {},
              onClose: _chiudiTastiera,
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_keyboardOverlay!);
    isKeyboardVisible.value = true;
  }

  void _chiudiTastiera({bool inDispose = false}) {
    if (_keyboardOverlay == null) return;
    _keyboardOverlay?.remove();
    _keyboardOverlay = null;

       if (inDispose) {
    // L'albero è bloccato: aggiorna i notificatori solo dopo il frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isKeyboardVisible.value = false;
      isFiltroAperto.value = false;
    });
  } else {
    isKeyboardVisible.value = false;
    isFiltroAperto.value = false;
  }

   // isKeyboardVisible.value = false;
   // isFiltroAperto.value = false;
  }

  // ---------------------------------------------------------------------------

  void _invia() {
    final testo = _controller.text;
    if (testo.trim().isEmpty) return;
    _cubit.inviaMessaggioUtente(testo, QualeMessaggio.successivo);
    _controller.clear();
  }

  void _vaiInFondo() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(
      _scroll.position.maxScrollExtent,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context).textTheme;
    // Altezza occupata dalla tastiera custom (la sua SafeArea inclusa)
    final double altezzaTastiera =
        AppTheme.tastieraAltezza + MediaQuery.of(context).padding.bottom;

    return BlocProvider.value(
      value: _cubit,
      child: MultiBlocListener(
          listeners: [
              BlocListener<CubitSimulazioneChat, StateChatSimulazione>(
              // Si attiva solo quando ARRIVA un messaggio del bot
              listenWhen: (prima, dopo) =>
                  dopo.messaggi.length > prima.messaggi.length &&
                  !dopo.messaggi.last.isUser,
              listener: (context, state) => _chiudiTastiera(),
      
            ),

               BlocListener<MomentaneiCubitSimulazione, MomentaneiSimulazioneState>(
               bloc: MomentaneiCubitSimulazione.instanza,
              listenWhen: (prima, dopo) =>
                  dopo.esci == Esci.si,
                 
              listener: (context, state)async {
                  
      final hay =   await EventiCubitUi.instanza.deleteEventoId(idEvento: widget.idUnivoco!);
               debugPrint('***********  eventi eliminati $hay eventi');  

              if (!context.mounted) return;
              context.pop();
              } 
      
            ),

              BlocListener<PartecipantiEventiCubitUi, PartecipantiEventiStateUi>(
                 bloc: PartecipantiEventiCubitUi.instanza,

                
                listenWhen: (prima, dopo) =>
          widget.prOpartecipante == PrOpartecipante.partecipante &&
             dopo.prenotazioniSalvate != prima.prenotazioniSalvate,

                  listener: (context, state)async {

                  if(widget.prOpartecipante == PrOpartecipante.partecipante){

                     final ok = await PartecipantiEventiCubitUi.instanza.partecipanteInvia(idEvento:  widget.idUnivoco!);
                    
                       chatSimulata.value = widget.idUnivoco;
                
                  if (!mounted) return;
         final messaggero = ScaffoldMessenger.of(context); // preso prima del pop
            context.pop();
          if (!ok) {
            messaggero.showSnackBar(
                  SnackBar(
                    content: const Text('Invio non riuscito'),
                    duration: const Duration(seconds: 10),
                    action: SnackBarAction(
                          label: 'Riprova',
                          onPressed: () => PartecipantiEventiCubitUi.instanza
                         .partecipanteInvia(idEvento: widget.idUnivoco!),
                  ),
                 ),
            );
         }
                

                  }
                 
        
                  },
              ),
          ],
                  child: ValueListenableBuilder(
                  valueListenable: isKeyboardVisible,
                  builder: (context, tastieraAperta, child) => PopScope(
                     canPop: !tastieraAperta,
                   onPopInvokedWithResult: (didPop, result) {
                       if (didPop) return;
                      _chiudiTastiera();
           },
          child: child!,
        ),
                child: Scaffold(
                  // La tastiera di sistema non compare mai: niente ridimensionamenti automatici
                  resizeToAvoidBottomInset: false,
                  appBar: AppBar(
                   
                    title:  Text(AppLocalizations.of(context)!.nostroEvento, style: theme.titleMedium!.copyWith(color: Colors.blueGrey.shade900, fontWeight: FontWeight.w500))),
                  body: ValueListenableBuilder<bool>(
                    valueListenable: isKeyboardVisible,
                    builder: (context, tastieraVisibile, _) {
                      return Padding(
                        // Spinge su la chat e il campo di testo sopra la tastiera custom
                        padding: EdgeInsets.only(bottom: tastieraVisibile ? altezzaTastiera : 0),
                        child: Column(
                          children: [
                            Expanded(
                              child: BlocBuilder<CubitSimulazioneChat, StateChatSimulazione>(
                                builder: (context, state) {
                                  
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) => _vaiInFondo());
                
                                  return ListView.builder(
                                    controller: _scroll,
                                    padding: const EdgeInsets.all(16),
                                    itemCount: state.messaggi.length,
                                    itemBuilder: (context, i) {
                                      final m = state.messaggi[i];
                                      return Align(
                                        alignment: m.isUser
                                            ? Alignment.centerRight
                                            : Alignment.centerLeft,
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(vertical: 4),
                                          padding: const EdgeInsets.all(12),
                                          constraints: BoxConstraints(
                                            maxWidth: MediaQuery.of(context).size.width * 0.85,
                                          ),
                                          decoration: BoxDecoration(
                                            color: m.isUser
                                                ? Colors.lightBlue.withValues(alpha: 0.08)
                                                : const Color(0xFFDCF8C6),
                                                 
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Text(m.testo, style: theme.bodyMedium!.copyWith(color: Colors.black),),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child:
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.02), 
                                        left: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.03), ),
                                      child: TextField(
                                                          controller: _controller,
                                                          readOnly: true,
                                                          showCursor: true,
                                                          keyboardType: TextInputType.none,
                                                          onTap: _mostraTastiera ,
                                                          decoration: InputDecoration(
                                                            hintText: "     ${AppLocalizations.of(context)!.scriviMessaggio}",
                                                            hintStyle: theme.bodyLarge!.copyWith(color: Colors.blueGrey.shade700),
                                                            enabledBorder: UnderlineInputBorder(
                                                           borderSide: BorderSide(
                                                                 color: Colors.lightBlue.shade900, // Scegli il colore desiderato
                                                                 width: 1.5,        // Imposta qui lo spessore che preferisci
                                                            ),
                                          ),
                                                            
                                                            )
                                                            ),
                                    ),
                            
                          ),
                        
                                   
                               
                                  const SizedBox(width: 8),
                                  IconButton(icon: Icon(Icons.send, color: Colors.lightBlue.shade800,
                                   size: AppTheme.widthDispositivoAll * 0.09,
                                  ), onPressed:
                                   _invia
                                   ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
      ),
    );
  }
}
