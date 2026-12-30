

//************************************************************************* */
//! Il PR quando crea un nuovo evento salva nella tabella eventi :  
//!    1) l' argomento (cioè l'indirizzo della cassetta di questo evento) da inserire nel QR code
//!    2) chiave publica del PR da inserire nel QR code
//!    3) chiave privata del PR
//!      

//************************************************** */
  
//! il Partecipante quando scannerizza il QR code , deve salvare nella tabella eventi 
//!    1) l' evento con i puti 2 e 3 di  sottto
//!    2) l' argomento (cioè l'indirizzo della cassetta di questo evento) trovato nel QR code
//!    3) la chiave publica del PR trovata  nel QR code
//!    4) il numero di WhatsApp del PR , da utilizzare quando la risposta di Ntfy è 200 quindi true , per avvisare il PR che deve aprire l' app per sincronizzare
//!    4) dopo aver terminato la chat fa una query della tabella Eventi e poi chiama la funzione statica
//!    ProvaNtfy.invia(argomento, chiavePubblica, datiPartecipante)
//******************************************************************** */

//!     Quando il PR apre la mia app, inizia la sincronizzazione andando a chiamare la fumzione statica 
//!    ProvaNtfy.sincronizza({
   //! argomento,     // l'indirizzo della cassetta di questo evento da prendere dalla tabella eventi
  //! chiavePrivata, // la chiave privata di questo evento (dalla tabella eventi)

  //!   la lista di Map che ritorna la si salva nella tabella partecipanti
  //! se il PR è Senza rete deve uscire un messaggio che lo informa: se la sincronizzazione fallisce, il PR deve vederlo e poter riprovare. Non deve sembrare che non ci siano partecipanti.
   //!   Eliminazione: il giorno dopo l’evento svuota il campo della chiave privata nella riga dell’evento (non la riga intera, che serve per lo storico).
//*************************************************** */
//! il PR nel QR code deve inserire 
//! 1) l' argomento (l'indirizzo della cassetta)
//! 2) la sua chiave pubblica (PR) e dati dell' evento
//! 3) il suo numero di whatsApp

   // ntfy_server.dart — progetto WEB (reserve_bot_web). SOSTITUISCE tutto il file.
//
// Stessa classe NtfyServer e stessi metodi dell'app Android, così i Cubit e le pagine
// copiati dall'app la usano senza modifiche. Cambia solo il "motore":
//   cifratura  → Web Crypto del browser (al posto di Kotlin)
//   rete       → fetch del browser (al posto di HttpClient di dart:io)
//   diretta    → WebSocket del browser (al posto di WebSocket di dart:io)
// Nessun pacchetto esterno: dart:js_interop fa parte di Dart.
//
// Il formato del pacchetto è identico a quello di Kotlin:
//   chiave pubblica effimera (91 byte) + IV (12 byte) + testo cifrato con etichetta GCM, in Base64.
//
// Questo file contiene anche la cifratura della vecchia classe NtfyWeb: ntfy_web.dart non serve più.

import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:math';
import 'package:flutter/foundation.dart';

// Un messaggio letto da una cassetta: l'id serve per cancellarlo dal server dopo il salvataggio.
// evento: argomento dell'evento (usato solo dalla cassetta unica del PR).
class MessaggioCassetta {
  final String id;
  final Map<String, dynamic> dati;
  final String evento;
  const MessaggioCassetta(this.id, this.dati, [this.evento = '']);
}

class NtfyServer {
  // Indirizzo del nostro server e della pagina web del partecipante.
  static const server = 'https://api.reservebot.org';
  static const paginaWeb = 'https://reservebot.org';

  static final _argomentoValido = RegExp(r'^[a-z0-9-]{8,64}$');

  // ── Generatori ──────────────────────────────────────────────────────────────

  static String _casuale(int quanti) {
    const c = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final r = Random.secure();
    return List.generate(quanti, (_) => c[r.nextInt(c.length)]).join();
  }

  // Argomento della cassetta.
  static String generaArgomento() => 'rb-${_casuale(24)}';

  // Codice segreto: lo conosce solo il dispositivo che lo crea. Il server ne conserva solo l'impronta.
  static String generaSegreto() => _casuale(40);

  // Coppia di chiavi del partecipante, negli stessi formati di Kotlin (X.509 e PKCS#8), in Base64.
  static Future<({String pubblica, String privata})> generaChiavi() async {
    final s = _crypto.subtle;
    final coppia = await s.generateKey(_curva, true, _usi(['deriveBits'])).toDart;
    final pub = (await s.exportKey('spki', coppia.publicKey).toDart).toDart.asUint8List();
    final priv = (await s.exportKey('pkcs8', coppia.privateKey).toDart).toDart.asUint8List();
    return (pubblica: base64Encode(pub), privata: base64Encode(priv));
  }

  // ── Collegamento del Post e del QR ───────────────────────────────────────────

  // Il collegamento contiene solo l'argomento: https://.../e/<argomento>
  static String linkEvento(String argomento) => '$paginaWeb/e/$argomento';

  // Dal testo letto nel QR ricava l'argomento. Restituisce null se il QR non è di Reserve bot.
  static String? argomentoDaLink(String testo) {
    final uri = Uri.tryParse(testo.trim());
    if (uri == null) return null;
    final parti = uri.pathSegments;
    if (parti.length != 2 || parti[0] != 'e') return null;
    return _argomentoValido.hasMatch(parti[1]) ? parti[1] : null;
  }

  // ── Richiesta generica al server (fetch del browser) ─────────────────────────

  static Future<({int stato, String corpo})> _richiesta(
    String metodo,
    String percorso, {
    String? corpo,
    Map<String, String> intestazioni = const {},
  }) async {
    final opzioni = corpo == null
        ? _OpzioniFetch(method: metodo, headers: intestazioni.jsify()!)
        : _OpzioniFetch(method: metodo, headers: intestazioni.jsify()!, body: corpo);
    final risposta = await _fetch('$server$percorso', opzioni).toDart.timeout(const Duration(seconds: 20));
    final testo = (await risposta.text().toDart).toDart;
    return (stato: risposta.status, corpo: testo);
  }

  // ── Schede degli eventi ──────────────────────────────────────────────────────

  // Partecipante: GET della scheda. null se l'evento è finito, non esiste o manca la rete.
  static Future<Map<String, dynamic>?> leggiScheda(String argomento) async {
    try {
      final r = await _richiesta('GET', '/scheda/$argomento');
      if (r.stato != 200) return null;
      return jsonDecode(r.corpo) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('leggiScheda errore: $e');
      return null;
    }
  }

  // ── Cassette ─────────────────────────────────────────────────────────────────

  // Il partecipante diventa proprietario della sua cassetta di risposta.
  // Si può ripetere: se la cassetta è già sua, il server risponde comunque "ok".
  static Future<bool> registraProprietario({
    required String argomento,
    required String segreto,
    bool delPr = false,
  }) async {
    try {
      final r = await _richiesta(
        'POST',
        '/cassetta/$argomento/proprietario',
        intestazioni: {'X-Segreto': segreto, if (delPr) 'X-Ruolo': 'pr'},
      );
      return r.stato == 200 || r.stato == 201;
    } catch (e) {
      debugPrint('registraProprietario errore: $e');
      return false;
    }
  }

  // Cifra i dati con la chiave pubblica del destinatario e fa POST nella sua cassetta.
  static Future<bool> invia({
    required String argomento,
    required String chiavePubblica,
    required Map<String, dynamic> datiPartecipante,
  }) async {
    try {

   final cancella = datiPartecipante['tipo'] == 'cancellazione'; // NUOVO
final pacchetto = await _cifra(chiavePubblica: chiavePubblica, testo: jsonEncode(datiPartecipante));
final r = await _richiesta(
  'POST',
  '/cassetta/$argomento${cancella ? '?tipo=cancellazione' : ''}', // CAMBIA
  corpo: pacchetto,
);
debugPrint('invio: ${r.stato}');
return r.stato == 200 || (cancella && r.stato == 410); // CAMBIA: 410 = evento già finito

/*
      final pacchetto = await _cifra(chiavePubblica: chiavePubblica, testo: jsonEncode(datiPartecipante));
      final r = await _richiesta('POST', '/cassetta/$argomento', corpo: pacchetto);
      debugPrint('invio: ${r.stato}');
      return r.stato == 200;
      */
    } catch (e) {
      debugPrint('invio errore: $e');
      return false;
    }
  }

  // DELETE dei messaggi già letti. Solo il proprietario (codice segreto) può farlo.
  static Future<bool> cancella({
    required String argomento,
    required String segreto,
    required List<String> ids,
  }) async {
    if (ids.isEmpty) return true;
    try {
      for (var i = 0; i < ids.length; i += 200) {
        final gruppo = ids.sublist(i, min(i + 200, ids.length)).join(',');
        final r = await _richiesta('DELETE', '/cassetta/$argomento?ids=$gruppo', intestazioni: {'X-Segreto': segreto});
        if (r.stato != 200) return false;
      }
      return true;
    } catch (e) {
      debugPrint('cancella errore: $e');
      return false;
    }
  }

  // ── Ascolto in diretta (WebSocket del browser) ───────────────────────────────

  static final Map<String, _WebSocket> _ascolti = {};

  // Apre il collegamento in diretta sulla cassetta: il server consegna subito i messaggi presenti
  // e poi quelli nuovi appena arrivano. Ogni messaggio decifrato passa a quandoArriva, uno alla volta.
  // Il metodo termina quando il collegamento si chiude (fermaAscolto, rete caduta, pagina chiusa).
  static Future<void> ascolta({
    required String argomento,
    required String chiavePrivata,
    required Future<void> Function(MessaggioCassetta messaggio) quandoArriva,
    void Function()? cassettaLetta,
  }) {
    fermaAscolto(argomento); // un solo collegamento per argomento
    final chiuso = Completer<void>();
    final ws = _WebSocket('${server.replaceFirst('https://', 'wss://')}/cassetta/$argomento/diretta');
    _ascolti[argomento] = ws;

    // Il browser non ha il "ping" automatico: ogni 30 secondi la pagina manda "ping"
    // e il server risponde "pong" da solo, senza svegliare la cassetta.
    final ping = Timer.periodic(const Duration(seconds: 30), (_) {
      if (ws.readyState == 1) ws.send('ping');
    });
    // Se il collegamento non si apre entro 15 secondi, si chiude.
    final apertura = Timer(const Duration(seconds: 15), () {
      if (ws.readyState != 1) ws.close();
    });

    var coda = Future<void>.value(); // i messaggi si gestiscono uno alla volta, nell'ordine di arrivo
   
   ws.onopen = ((JSAny _) => ws.send('ping')).toJS; // NUOVO
   
    ws.onmessage = ((_EventoMessaggio evento) {
      final dato = evento.data;
      if (!dato.isA<JSString>()) return;
      final testo = (dato as JSString).toDart;
      coda = coda.then((_) async {

        if (testo == 'pong') return cassettaLetta?.call(); // NUOVO

        Map<String, dynamic> m;
        try {
          m = jsonDecode(testo) as Map<String, dynamic>;
        } catch (_) {
          return; // per esempio "pong"
        }
        if (m['event'] != 'message') return;
        try {
          final dati = await _decifra(m['message'] as String, chiavePrivata);
          await quandoArriva(MessaggioCassetta(m['id'] as String, dati, (m['topic'] ?? '') as String));
        } catch (_) {
          // non decifrabile: lo ignora
        }
      });
    }).toJS;

    ws.onclose = ((JSAny _) {
      ping.cancel();
      apertura.cancel();
      if (_ascolti[argomento] == ws) _ascolti.remove(argomento);
      coda.whenComplete(() {
        if (!chiuso.isCompleted) chiuso.complete();
      });
    }).toJS;

    return chiuso.future;
  }

  // Senza argomento chiude tutti i collegamenti, con argomento chiude solo quello.
  static void fermaAscolto([String? argomento]) {
    if (argomento == null) {
      final aperti = _ascolti.values.toList();
      _ascolti.clear();
      for (final ws in aperti) {
        ws.close();
      }
    } else {
      _ascolti.remove(argomento)?.close();
    }
  }

  // ── Cifratura (Web Crypto: stesso risultato di CifraturaHandler.kt) ──────────

  static final _curva = _AlgoCurva(name: 'ECDH', namedCurve: 'P-256');
  static final _sale = utf8.encode('reservabot-v1'); // uguale al Kotlin
  static const _lunghezzaPubblica = 91;
  static const _lunghezzaIv = 12;

  static JSArray<JSString> _usi(List<String> usi) => usi.map((u) => u.toJS).toList().toJS;

  static Uint8List _casualiByte(int quanti) {
    final r = Random.secure();
    return Uint8List.fromList(List.generate(quanti, (_) => r.nextInt(256)));
  }

  // Accordo ECDH + HMAC-SHA256 con il sale "reservabot-v1": stessa chiave AES di Kotlin.
  static Future<JSObject> _derivaChiave(JSObject privata, JSObject pubblica) async {
    final s = _crypto.subtle;
    final segreto = await s.deriveBits(_AlgoAccordo(name: 'ECDH', public: pubblica), privata, 256).toDart;
    final chiaveHmac = await s
        .importKey('raw', _sale.toJS, _AlgoHmac(name: 'HMAC', hash: 'SHA-256'), false, _usi(['sign']))
        .toDart;
    final grezza = await s.sign('HMAC'.toJS, chiaveHmac, segreto).toDart;
    return s.importKey('raw', grezza, _AlgoNome(name: 'AES-GCM'), false, _usi(['encrypt', 'decrypt'])).toDart;
  }

  // Cifra il testo con la chiave pubblica del destinatario.
  static Future<String> _cifra({required String chiavePubblica, required String testo}) async {
    final s = _crypto.subtle;
    final pubblicaDest = await s.importKey('spki', base64Decode(chiavePubblica).toJS, _curva, false, _usi([])).toDart;
    final effimera = await s.generateKey(_curva, true, _usi(['deriveBits'])).toDart;
    final pubEffimera = (await s.exportKey('spki', effimera.publicKey).toDart).toDart.asUint8List();
    final chiaveAes = await _derivaChiave(effimera.privateKey, pubblicaDest);

    final iv = _casualiByte(_lunghezzaIv);
    final cifrato = (await s
            .encrypt(_AlgoGcm(name: 'AES-GCM', iv: iv.toJS, tagLength: 128), chiaveAes, utf8.encode(testo).toJS)
            .toDart)
        .toDart
        .asUint8List();

    // pacchetto = chiave pubblica effimera (91) + iv (12) + testo cifrato
    return base64Encode(Uint8List.fromList([...pubEffimera, ...iv, ...cifrato]));
  }

  // Decifra un pacchetto con la propria chiave privata.
  static Future<Map<String, dynamic>> _decifra(String pacchetto, String chiavePrivata) async {
    final s = _crypto.subtle;
    final privata =
        await s.importKey('pkcs8', base64Decode(chiavePrivata).toJS, _curva, false, _usi(['deriveBits'])).toDart;
    final dati = base64Decode(pacchetto);
    if (dati.length < _lunghezzaPubblica + _lunghezzaIv + 16) {
      throw const FormatException('Pacchetto troppo corto');
    }
    final pubEffimera =
        await s.importKey('spki', dati.sublist(0, _lunghezzaPubblica).toJS, _curva, false, _usi([])).toDart;
    final iv = dati.sublist(_lunghezzaPubblica, _lunghezzaPubblica + _lunghezzaIv);
    final cifrato = dati.sublist(_lunghezzaPubblica + _lunghezzaIv);

    final chiaveAes = await _derivaChiave(privata, pubEffimera);
    final chiaro = (await s
            .decrypt(_AlgoGcm(name: 'AES-GCM', iv: iv.toJS, tagLength: 128), chiaveAes, cifrato.toJS)
            .toDart)
        .toDart
        .asUint8List();
    return jsonDecode(utf8.decode(chiaro)) as Map<String, dynamic>;
  }
}

// ───────────────────────── Collegamenti al browser ─────────────────────────

@JS('crypto')
external _Crypto get _crypto;

extension type _Crypto._(JSObject _) implements JSObject {
  external _Subtle get subtle;
}

extension type _Subtle._(JSObject _) implements JSObject {
  external JSPromise<_CoppiaChiavi> generateKey(JSAny algoritmo, bool esportabile, JSArray<JSString> usi);
  external JSPromise<JSArrayBuffer> exportKey(String formato, JSObject chiave);
  external JSPromise<JSObject> importKey(
      String formato, JSAny dati, JSAny algoritmo, bool esportabile, JSArray<JSString> usi);
  external JSPromise<JSArrayBuffer> deriveBits(JSAny algoritmo, JSObject chiave, int bit);
  external JSPromise<JSArrayBuffer> sign(JSAny algoritmo, JSObject chiave, JSAny dati);
  external JSPromise<JSArrayBuffer> encrypt(JSAny algoritmo, JSObject chiave, JSAny dati);
  external JSPromise<JSArrayBuffer> decrypt(JSAny algoritmo, JSObject chiave, JSAny dati);
}

extension type _CoppiaChiavi._(JSObject _) implements JSObject {
  external JSObject get publicKey;
  external JSObject get privateKey;
}

// Oggetti { ... } passati a Web Crypto
extension type _AlgoCurva._(JSObject _) implements JSObject {
  external factory _AlgoCurva({String name, String namedCurve});
}

extension type _AlgoAccordo._(JSObject _) implements JSObject {
  external factory _AlgoAccordo({String name, JSObject public});
}

extension type _AlgoHmac._(JSObject _) implements JSObject {
  external factory _AlgoHmac({String name, String hash});
}

extension type _AlgoNome._(JSObject _) implements JSObject {
  external factory _AlgoNome({String name});
}

extension type _AlgoGcm._(JSObject _) implements JSObject {
  external factory _AlgoGcm({String name, JSUint8Array iv, int tagLength});
}

// fetch del browser
@JS('fetch')
external JSPromise<_Risposta> _fetch(String indirizzo, _OpzioniFetch opzioni);

extension type _OpzioniFetch._(JSObject _) implements JSObject {
  external factory _OpzioniFetch({String method, JSAny headers, String body});
}

extension type _Risposta._(JSObject _) implements JSObject {
  external int get status;
  external JSPromise<JSString> text();
}

// WebSocket del browser
@JS('WebSocket')
extension type _WebSocket._(JSObject _) implements JSObject {
  external set onopen(JSFunction? funzione); // NUOVO
  external _WebSocket(String indirizzo);
  external int get readyState; // 0 in apertura, 1 aperto, 2 in chiusura, 3 chiuso
  external void send(String dato);
  external void close();
  external set onmessage(JSFunction? funzione);
  external set onclose(JSFunction? funzione);
}

extension type _EventoMessaggio._(JSObject _) implements JSObject {
  external JSAny? get data;
}