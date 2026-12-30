# Reserve bot – Sicurezza, segnalazioni e blocchi (implementazioni future)

Documento di riferimento, 29 novembre 2026. Contiene solo flussi, nessun codice.
Gli attori sono: **PR**, **partecipante**, **server** (Cloudflare), **sviluppatore** (tu), **Google**.

---

## 1. Conferma del PR senza testo leggibile

### Quando vale la regola
| Periodo | Il partecipante legge il testo della conferma del PR? |
|---|---|
| Prima della monetizzazione | **No** |
| Monetizzazione attiva, mese di prova gratuito | **No** |
| Monetizzazione attiva, PR che ha pagato 1 € | **Sì** |

### Flusso
```
PR            ── POST conferma cifrata ──────────▶ argomento del partecipante
Partecipante  ── GET / WebSocket ────────────────▶ argomento del partecipante
App partecipante: decifra, controlla tipo='conferma' e inviatoIl,
                  imposta ntfyConfermato=1 e mostra SOLO una frase fissa:
                  "Il PR ha ricevuto la tua prenotazione".
                  Il testo del PR NON viene mostrato e NON viene salvato.
Partecipante  ── DELETE conferma ────────────────▶ argomento del partecipante
```

### Chi decide se il testo è leggibile
- Il **server** decide, non il PR. Il PR potrebbe mentire, il server no.
- Il server aggiunge alla scheda un campo che solo lui può scrivere, per esempio `testoPrAbilitato: true/false`.
- Il server lo mette a `true` solo dopo aver verificato con Google il pagamento del PR (non durante il mese di prova).
- Il partecipante legge il campo con la GET della scheda.

### ⚠️ Buco da chiudere: il campo `avviso`
- Oggi il PR fa una PUT della scheda con un `avviso` scritto da lui, e il server lo manda come testo della notifica FCM a tutti i partecipanti (argomento `ev-<argomento del PR>`).
- In questo modo il PR può scrivere a tutti un testo libero, per esempio "scrivimi al 333...".
- **Proposta:** finché `testoPrAbilitato` è `false`, il server ignora `avviso` e manda solo la notifica fissa "evento aggiornato". Il partecipante poi apre la scheda aggiornata.
- La scheda resta comunque testo libero. È pubblica, il server e lo sviluppatore la possono leggere, e si può segnalare.

---

## 2. Monetizzazione: cosa passa davvero a Google

```
PR       ── acquisto 1 € (Google Play) ──────────▶ Google
App PR   ── POST ricevuta di acquisto ───────────▶ server
Server   ── verifica ricevuta ───────────────────▶ Google
Server: salva  argomento del PR ↔ numero ordine Google (GPA.xxxx)
        e imposta testoPrAbilitato = true
```

- Google conosce l'account e il metodo di pagamento del PR. Il server conserva **solo il numero d'ordine**, nessun dato personale.
- Se un'autorità ti chiede chi è il PR di una scheda, tu le dai il numero d'ordine. Poi l'autorità chiede i dati a Google.
- Il numero d'ordine va conservato per un tempo stabilito, per esempio un anno come la riga di memoria della scheda chiusa. Da decidere con il legale.
- **Limite:** un PR può pagare con una carta regalo Google Play comprata in contanti. Il pagamento quindi **scoraggia** i malintenzionati, ma non garantisce l'identità.
- **Limite legale:** tu resti responsabile della gestione delle segnalazioni (DSA, artt. 16-18). Google ti dà la tracciabilità, non si prende la tua responsabilità.

---

## 3. Il partecipante blocca il PR (come su WhatsApp)

Il blocco è immediato, non serve alcuna segnalazione e vale solo per quel partecipante.

```
Partecipante (app): tocca "Non voglio più messaggi da questo PR"
App partecipante: segna l'evento come "PR bloccato" nel database locale
App partecipante: ignora e cancella ogni messaggio futuro arrivato
                  all'argomento del partecipante per quell'evento
                  (DELETE dei messaggi senza mostrarli)
App partecipante: si disiscrive dall'argomento FCM pa-<argomento del partecipante>
```

**Decisione aperta:** dopo il blocco, il partecipante deve ricevere ancora le notifiche `ev-` "evento annullato / aggiornato"? Queste notifiche hanno testo fisso, scritto dal server, non dal PR.
- Se sì, l'app resta iscritta a `ev-<argomento del PR>`.
- Se no, l'app si disiscrive anche da `ev-`.

---

## 4. Segnalazioni allo sviluppatore

### Flusso
```
Partecipante (app): tocca "Segnala" e sceglie un motivo
App partecipante ── POST /segnalazione/<argomento del PR> ──▶ server
                    { argomento del partecipante, motivo, copia facoltativa del testo }
Server: conta UNA sola segnalazione per ogni argomento del partecipante
Server: se le segnalazioni raggiungono la soglia N (es. 3)
        ── notifica ──▶ sviluppatore
Sviluppatore: legge la scheda (è in chiaro) e decide
Sviluppatore ── blocco ──▶ server: la scheda diventa una lapide con stato "bloccata"
App PR: alla GET/PUT successiva riceve "scheda bloccata" + motivo (DSA art. 17)
```

### Regole
- **Una soglia raggiunta non blocca da sola.** Fa partire solo un tuo controllo. Le segnalazioni false dei concorrenti quindi non chiudono l'evento.
- **Eccezione, motivi gravi:** per "riguarda un minore" e "pericolo per la vita o la sicurezza", **basta 1 segnalazione** perché tu riceva subito l'avviso.
  - Se il pericolo è reale, devi informare la polizia (DSA art. 18).
- **Debolezza da conoscere:** non c'è login, quindi un concorrente può creare prenotazioni finte e mandare più segnalazioni. La soglia e il tuo controllo umano servono proprio a questo. Il login con il telefono (punto 5) toglierebbe questa debolezza.
- **Facoltativo (DSA art. 16):** chi segnala dovrebbe sapere com'è andata. L'app del partecipante può fare una GET `/segnalazione/<id>` per leggere l'esito.

---

## 5. Futuro: login con il numero di telefono (PR e partecipante)

| Metodo | Come funziona | Stato oggi (nov 2026) |
|---|---|---|
| Codice via SMS (come WhatsApp) | Il server manda un codice per SMS e l'app lo legge da sola (SMS Retriever API) | Funziona in Italia, ma ogni SMS costa |
| Verifica tramite SIM/operatore (Firebase Phone Number Verification) | L'operatore conferma il numero senza SMS | **Italia non supportata.** Serve un account di fatturazione |

Conseguenze da decidere prima:
- Il numero è un dato personale. Questo cambia la regola attuale "nessun numero di telefono salvato" e la privacy (GDPR).
- **Proposta semplice:** il server salva solo l'**impronta** (hash) del numero, non il numero. Così tu non hai un elenco di numeri. Se un'autorità ti porta un numero, puoi però verificare se corrisponde a un PR.
- Google Play: dal 27 gennaio 2027 il permesso READ_CALL_LOG non si può più usare per la verifica. Si usano SMS Retriever API o Digital Credentials API.

---

## 6. Riepilogo delle decisioni

| # | Decisione | Stato |
|---|---|---|
| 1 | Il testo della conferma del PR non è leggibile prima della monetizzazione e nel mese di prova | ✅ Deciso |
| 2 | Campo `testoPrAbilitato` scritto solo dal server dopo il pagamento verificato | 🔲 Da confermare |
| 3 | `avviso` ignorato finché `testoPrAbilitato` è falso | 🔲 Da confermare |
| 4 | Il server conserva il numero d'ordine Google ↔ argomento del PR | 🔲 Durata da decidere con il legale |
| 5 | Il partecipante blocca il PR in modo immediato e solo per sé | ✅ Deciso |
| 6 | Dopo il blocco: tenere o no le notifiche `ev-` | 🔲 Da decidere |
| 7 | Segnalazioni: soglia N, poi controllo dello sviluppatore | ✅ Deciso (N da fissare) |
| 8 | Motivi gravi: avviso allo sviluppatore alla prima segnalazione | 🔲 Da confermare |
| 9 | Login con il telefono (SMS) e impronta del numero sul server | 🔲 Futuro |
