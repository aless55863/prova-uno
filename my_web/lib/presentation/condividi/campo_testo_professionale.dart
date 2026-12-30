
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reserve_bot_web/dimensioni.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import 'package:reserve_bot_web/tastiera.dart';
// import 'package:reserve_bot/.../flutter_custom_keyboard.dart';

/// GLOBALI
final ValueNotifier<String> testoCampo = ValueNotifier<String>('');
 TextEditingController _controllerCampo = TextEditingController();

OverlayEntry? _overlayCampo;
bool _maiuscoloCampo = false;

void _mostraTastieraCampo(BuildContext context, {int maxLength = 15}) {
  if (_overlayCampo != null) return;

  _overlayCampo = OverlayEntry(
    builder: (_) => Stack(
      children: [
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: FlutterCustomKeyboard(
            controller: _controllerCampo,
            isUpperCase: _maiuscoloCampo,
            maxLength: maxLength,
            onShiftPressed: () {
              _maiuscoloCampo = !_maiuscoloCampo;
              _overlayCampo?.markNeedsBuild();
            },
            onChanged: (v) => testoCampo.value = v,
            onClose: chiudiTastieraCampo,
          ),
        ),
      ],
    ),
  );

  Overlay.of(context).insert(_overlayCampo!);
  isKeyboardVisible.value = true;
}

void chiudiTastieraCampo() {
  
  _overlayCampo?.remove();
  _overlayCampo = null;
  isKeyboardVisible.value = false;
}

void _svuotaCampo() {
  _controllerCampo.clear();
  testoCampo.value = '';

  chiudiTastieraCampo();
}

class CampoTestoProfessionale extends StatefulWidget {
  const CampoTestoProfessionale({
    super.key,
    this.suggerimento = 'Nick name',
    this.maxLength = 16,
 
  }) ;

 
  final String? suggerimento;
  final int maxLength;

  @override
  State<CampoTestoProfessionale> createState() => _CampoTestoProfessionaleState();


}




class _CampoTestoProfessionaleState extends State<CampoTestoProfessionale> {


    @override
  void initState() {
     _controllerCampo = TextEditingController(text: '');
     /*
       _controllerCampo.addListener(() {
    testoCampo.value = _controllerCampo.text;
   
  });
  */
    super.initState();
  }

   @override
  void dispose() {
   _svuotaCampo();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  
     final theme = Theme.of(context).textTheme;
     
    OutlineInputBorder bordo(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c, width: w),
        );

    return SizedBox(
      width: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.larghezza, perTutti: 0.80),
   //   height: Dimensioni.responsiveDiagonale(tipo: LarghezzaAltezza.altezza, perTutti: 0.065),
      child: Form(
        
        child: TextFormField(
          
          autovalidateMode: AutovalidateMode.onUserInteraction,
         validator: (value) {
  // Campo vuoto: nessun messaggio
  if (value == null || value.isEmpty) return null;

  // 1° controllo: il primo carattere deve essere "+"
  if (!value.startsWith('+')) {
    return 'Il numero deve iniziare con "+" e il prefisso del paese (es. +39)';
  }

  // L'utente ha appena digitato "+": nessun messaggio, sta ancora scrivendo
  final cifre = value.substring(1);
  if (cifre.isEmpty) return null;

  // 2° controllo: dopo il "+" ci devono essere solo cifre
  if (!RegExp(r'^[0-9]+$').hasMatch(cifre)) {
    return 'Dopo il "+" puoi inserire solo numeri';
  }

  return null; // Input valido
},
          controller: _controllerCampo,
          keyboardType: TextInputType.none,
          showCursor: true,
          maxLength: widget.maxLength,
          inputFormatters: [LengthLimitingTextInputFormatter(widget.maxLength)],
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          onTap: () {
            _mostraTastieraCampo(context, maxLength: widget.maxLength);
          
           
          }, 
          onChanged: (v) {
           print("testoCampo    *******     ${testoCampo.value}");
            testoCampo.value = v;

          },
          decoration: InputDecoration(
          
            hintText: widget.suggerimento,
            helperText: ' ',      // riserva sempre lo spazio per l'errore
            errorMaxLines: 2,     // il messaggio può andare su due righe
            counterText: '',
            hintStyle: theme.bodyMedium!.copyWith(color: Colors.blueGrey.shade500),
           // labelStyle: theme.bodyMedium!.copyWith(color: Colors.blueGrey.shade300),
           
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: bordo(Colors.blueGrey.shade600),
            focusedBorder: bordo(Colors.blueGrey.shade700),
            suffixIcon: ValueListenableBuilder<String>(
              valueListenable: testoCampo,
              builder: (_, valore, __) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${valore.length}/${widget.maxLength}',
                      style: theme.bodyMedium!.copyWith(color: Colors.black, fontWeight: FontWeight.w400)),
                  valore.isEmpty
                      ? const SizedBox(width: 12)
                      : IconButton(
                          icon: const Icon(Icons.close,
                           size: 25, color: Colors.red,),
                          onPressed: _svuotaCampo,
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}