
import 'dart:async';

import 'package:flutter/material.dart';


import 'package:flutter/services.dart';
import 'package:reserve_bot_web/app_theme.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/vibrazioni_pulsanti.dart';

final ValueNotifier<bool> isKeyboardVisible = ValueNotifier<bool>(false);
final ValueNotifier<bool> isFiltroAperto = ValueNotifier<bool>(false);

class FlutterCustomKeyboard extends StatefulWidget {
  final TextEditingController controller;
  final bool isUpperCase;
  final VoidCallback onShiftPressed;
  final Function(String) onChanged;
  final VoidCallback onClose;
  final int? maxLength;
  final EnumModuloEventi? quale;

  const FlutterCustomKeyboard({
    super.key,
    required this.controller,
    required this.isUpperCase,
    required this.onShiftPressed,
    required this.onChanged,
    required this.onClose,
    this.maxLength,
    this.quale
  });

  @override
  State<FlutterCustomKeyboard> createState() => _FlutterCustomKeyboardState();
}

class _FlutterCustomKeyboardState extends State<FlutterCustomKeyboard> {
  bool _showSymbols = false; // Stato per switch lettere / numeri e speciali
  bool _isCapsLocked = false; // Mantiene lo stato se premuto per 2 secondi

  @override
  Widget build(BuildContext context) {
    final double screenWidth = AppTheme.widthDispositivoAll;
    
    // Calcolo altezza basato su 4 righe fisse per non cambiare il layout dell'app
    const int numeroRighe = 4;
    final double altezzaTastoDinamica = (AppTheme.tastieraAltezza - 20) / numeroRighe;

    // DEFINIZIONE SET TASTI (Lettere vs Simboli/Internazionali)
    final List<String> r1 = _showSymbols 
        ? ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0']
        : ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'];
    
    final List<String> r2 = _showSymbols 
        ? ['ì', 'ñ', 'à', 'ò', 'ù', 'è', 'é', '(', ')', '/']
        : ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'];
        
    final List<String> r3 = _showSymbols 
        ? [':', '"', '@', '?', '€', '!', '&', '-', '+']
        : ['z', 'x', 'c', 'v', 'b', 'n', 'm'];

    return Material(
      color: const Color(0xFF263238),
      elevation: 20,
      child: SafeArea(
        bottom: true,
        top: false,
        child: Container(
          width: screenWidth,
          height: AppTheme.tastieraAltezza,
          padding: const EdgeInsets.fromLTRB(2, 10, 2, 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // RIGA 1
              _buildRow(r1, !_showSymbols, altezzaTastoDinamica),
              
              // RIGA 2 (con padding per le lettere, intera per i simboli)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: _showSymbols ? 0 : screenWidth * 0.05
                ),
                child: _buildRow(r2, !_showSymbols, altezzaTastoDinamica),
              ),
              
              // RIGA 3 (Speciali: Shift/Simboli + tasti + Backspace)
              _buildSpecialRow(r3, altezzaTastoDinamica, screenWidth),
              
              // RIGA 4 (Space bar e chiusura)
              _buildSpaceBar(altezzaTastoDinamica),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<String> keys, bool applyCase, double h) {
    return Row(
      children: keys.map((k) {
        String label = applyCase ? ((widget.isUpperCase || _isCapsLocked) ? k.toUpperCase() : k.toLowerCase()) : k;
        return Expanded(
          child: _KeyboardButton(
            label: label,
            height: h,
            onTap: () => _handleInput(label),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSpecialRow(List<String> keys, double h, double screenWidth) {
    return Row(
      children: [
        // Tasto SHIFT (solo se non siamo in modalità simboli)
        Expanded(
          flex: 15,
          child: _KeyboardButton(
            icon: _showSymbols ? Icons.text_fields : Icons.arrow_upward,
            height: h,
            color: (widget.isUpperCase || _isCapsLocked) && !_showSymbols ? Colors.blueAccent : const Color(0xFF37474F),
            onTap: _showSymbols ? () => setState(() => _showSymbols = false) : widget.onShiftPressed,
            onLongPress: _showSymbols 
                ? null 
                : () {
                    HapticFeedback.mediumImpact();
                    setState(() {
                      _isCapsLocked = true;
                    });
                    if (!widget.isUpperCase) {
                      widget.onShiftPressed();
                    }
                  },
          ),
        ),
        ...keys.map((k) {
          String label = ((widget.isUpperCase || _isCapsLocked) && !_showSymbols) ? k.toUpperCase() : k;
          return Expanded(
            flex: 10,
            child: _KeyboardButton(label: label, height: h, onTap: () => _handleInput(label)),
          );
        }).toList(),
        // Tasto BACKSPACE
        Expanded(
          flex: 15,
          child: _KeyboardButton(
            icon: Icons.backspace_outlined,
            height: h,
            color: const Color(0xFF37474F),
            onTap: _handleBackspace,
            isRepeatable: true, // <---- LA MAGIA SI ATTIVA QUI , tenendo premuto la x continua a cancellare le lettere
          ),
        ),
      ],
    );
  }

  Widget _buildSpaceBar(double h) {
    return Row(
      children: [
        Expanded(
          flex: 20, 
          child: _KeyboardButton(
            label: _showSymbols ? 'ABC' : '?123', 
            height: h,
            color: const Color(0xFF37474F), 
            onTap: () => setState(() => _showSymbols = !_showSymbols),
          ),
        ),
        // Pulsante laterale sinistro della barra spaziatrice: VIRGOLA
        Expanded(
          flex: 11,
          child: _KeyboardButton(
            label: ',',
            height: h,
            onTap: () => _handleInput(','),
          ),
        ),
        Expanded(
          flex: 33, 
          child: _KeyboardButton(label: ' ', height: h, onTap: () => _handleInput(' ')),
        ), 
        // Pulsante laterale destro della barra spaziatrice: PUNTO
        Expanded(
          flex: 11,
          child: _KeyboardButton(
            label: '.',
            height: h,
            onTap: () => _handleInput('.'),
          ),
        ),
        Expanded(
          flex: 20, 
          child: _KeyboardButton(
            icon: Icons.check,
            height: h,
            color: const Color(0xFF80CBC4),
            iconColor: const Color(0xFF263238),
            onTap: widget.onClose,
          ),
        ),
      ],
    );
  }

  void _handleInput(String char) {
    HapticFeedback.mediumImpact();
    
    final text = widget.controller.text;
    final selection = widget.controller.selection;
//RegExp(r'^[0-9,.]+$')
    // --- CONTROLLO FILTRO PREZZO ---
  if (widget.quale == EnumModuloEventi.prezzoPrive || widget.quale == EnumModuloEventi.prezzoBase
    || widget.quale == EnumModuloEventi.prezzoTavolo
  ) { 
    // 1. Permetti solo numeri, punto e virgola (blocca tutte le lettere)
    if (!RegExp(r'^[0-9,.]+$').hasMatch(char)) {
      HapticFeedback.heavyImpact(); // Vibrazione d'errore
      return; // Blocca la digitazione delle lettere!
    }

    // 2. Impedisci l'inserimento di più di una virgola o punto
    bool haGiaSeparatore = text.contains(',') || text.contains('.');
    if ((char == ',' || char == '.') && haGiaSeparatore) {
      HapticFeedback.heavyImpact();
      return; // Blocca se c'è già un decimal separator
    }
  }



    // Se il cursore non è valido, lo forziamo alla fine
    int start = selection.baseOffset >= 0 ? selection.baseOffset : text.length;
    int end = selection.extentOffset >= 0 ? selection.extentOffset : text.length;

    // Per sicurezza, se l'utente ha selezionato del testo al contrario
    if (start > end) {
      final temp = start;
      start = end;
      end = temp;
    }

    // Inseriamo il carattere esattamente dove si trova il cursore o rimpiazziamo il testo evidenziato
    final newText = text.replaceRange(start, end, char);
    
    // 2. LA MAGIA DEL LIMITE QUI:
    // Se abbiamo impostato un limite e la nuova parola lo supera, ci fermiamo!
    if (widget.maxLength != null && newText.length > widget.maxLength!) {
      HapticFeedback.mediumImpact(); // Dà una bella vibrazione "forte" di errore
      return; // Blocca la digitazione!
    }

    // Aggiorniamo il controller riposizionando il cursore subito dopo la lettera inserita
    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: start + char.length),
    );

    widget.onChanged(widget.controller.text);

    // Se lo Shift temporaneo era attivo e NON è presente il Caps Lock, ritorna minuscolo
    if (widget.isUpperCase && !_isCapsLocked) {
      widget.onShiftPressed();
    }
  }

  void _handleBackspace() {
    HapticFeedback.mediumImpact();
    
    final text = widget.controller.text;
    final selection = widget.controller.selection;

    if (text.isEmpty) return;

    int start = selection.baseOffset >= 0 ? selection.baseOffset : text.length;
    int end = selection.extentOffset >= 0 ? selection.extentOffset : text.length;

    if (start > end) {
      final temp = start;
      start = end;
      end = temp;
    }

    String newText;
    int cursorPosition;

    // Caso A: L'utente ha evidenziato più lettere e preme cancella
    if (start != end) {
      newText = text.replaceRange(start, end, "");
      cursorPosition = start;
    } 
    // Caso B: Cancella semplicemente la lettera precedente al cursore
    else if (start > 0) {
      newText = text.replaceRange(start - 1, start, "");
      cursorPosition = start - 1;
    } 
    // Caso C: Il cursore è tutto a sinistra, non c'è niente da cancellare
    else {
      return; 
    }

    // Aggiorniamo il controller col nuovo testo e la nuova posizione del cursore
    widget.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: cursorPosition),
    );
    
    widget.onChanged(widget.controller.text);
  }
}

class _KeyboardButton extends StatefulWidget {
  final String? label;
  final IconData? icon;
  final Color? color;
  final Color? iconColor;
  final double height;
  final VoidCallback onTap;
  final VoidCallback? onLongPress; // Aggiunto per il rilevamento prolungato dello shift
  
  // NUOVA VARIABILE: Dichiara se il tasto può sparare a raffica
  final bool isRepeatable; 

  const _KeyboardButton({
   // super.key, // Aggiunto per le best practices di Flutter
    this.label, 
    this.icon, 
    this.color, 
    this.iconColor, 
    required this.height, 
    required this.onTap,
    this.onLongPress,
    this.isRepeatable = false, // Di default i tasti NON sono a raffica
  });

  @override
  State<_KeyboardButton> createState() => _KeyboardButtonState();
}

class _KeyboardButtonState extends State<_KeyboardButton> {
  bool _isPressed = false;
  int _tapSequence = 0;
  
  // Per calcolare esattamente quanto tempo tieni il dito sul vetro
  DateTime? _pressTime;

  Timer? _delayTimer;
  Timer? _repeatTimer;
  Timer? _longPressTimer; // Timer specifico per i 2 secondi dello shift

  void _cancelTimers() {
    _delayTimer?.cancel();
    _repeatTimer?.cancel();
    _longPressTimer?.cancel();
  }

  @override
  void dispose() {
    _cancelTimers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.color ?? const Color(0xFF455A64);
    final pressedColor = const Color(0xFFB0BEC5); 
    final theme = Theme.of(context).textTheme;
    return MyInkWell(
      onTapDown: (_) {
        _pressTime = DateTime.now(); // Registriamo l'istante esatto del tocco
        widget.onTap();
        setState(() => _isPressed = true);

        final currentSequence = ++_tapSequence;

        // Gestione pressione prolungata di 2 secondi (2000 millisecondi) per il tasto Shift
        if (widget.onLongPress != null) {
          _longPressTimer = Timer(const Duration(milliseconds: 2000), () {
            if (mounted && _isPressed) {
              widget.onLongPress!();
            }
          });
        }

        // L'ANIMAZIONE PERFETTA PER I TOCCHI VELOCI (100ms)
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted && currentSequence == _tapSequence) {
            // Se è il tasto Backspace E il dito sta ancora aspettando la raffica, non lo spegniamo!
            if (widget.isRepeatable && _delayTimer != null && _delayTimer!.isActive) {
              return;
            } 
            // Se la mitragliatrice è già partita, non lo spegniamo!
            else if (widget.isRepeatable && _repeatTimer != null && _repeatTimer!.isActive) {
              return;
            } 
            // In tutti gli altri casi (lettere normali, o tocco rapido), SPEGNILo.
            else {
              setState(() => _isPressed = false);
            }
          }
        });

        // LOGICA RAFFICA SOLO PER BACKSPACE
        if (widget.isRepeatable) {
          _cancelTimers();
          _delayTimer = Timer(const Duration(milliseconds: 400), () {
            _repeatTimer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
              widget.onTap();
            });
          });
        }
      },
      onTapUp: (_) {
        _cancelTimers();
        
        // LA MAGIA: 
        // Se hai tenuto il dito per meno di 100ms (tocco fulmineo), NON FACCIAMO NIENTE qui.
        // Lasciamo che sia il Future di 100ms a spegnere il colore, così vedi l'animazione perfetta!
        // Ma se hai tenuto premuto a lungo, spegniamo la luce ORA.
        if (_pressTime != null && DateTime.now().difference(_pressTime!).inMilliseconds >= 100) {
          setState(() => _isPressed = false);
          _tapSequence++; 
        }
      },
      onTapCancel: () {
        _cancelTimers();
        setState(() => _isPressed = false);
        _tapSequence++;
      },
      
      child: Container(
        height: widget.height - 5, 
        margin: const EdgeInsets.symmetric(horizontal: 1.5, vertical: 2.5),
        decoration: BoxDecoration(
          color: _isPressed ? pressedColor : baseColor,
          borderRadius: BorderRadius.circular(5),
          boxShadow: _isPressed ? [] : [
            const BoxShadow(color: Colors.black45, offset: Offset(0, 1), blurRadius: 1)
          ],
        ),
        child: Center(
          child: widget.icon != null 
            ? Icon(widget.icon, color: _isPressed ? Colors.black : (widget.iconColor ?? Colors.white70),
            // size: widget.height * 0.4
             )
            : Text(
                widget.label ?? '', 
                style: theme.bodyMedium!.copyWith(
                  color: _isPressed ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w400
                )
               
              ),
        ),
      ),
    );
  }
}

