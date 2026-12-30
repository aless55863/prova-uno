# Reserve bot — Architettura dei canali e regole decise

Aggiornato al 25 novembre 2026 (server con notifiche FCM).

## Chi è chi

- **PR**: crea l'evento con l'app Android. Possiede la **chiave privata del PR** e il **codice segreto del PR**, che non escono mai dal suo telefono.
- **Partecipante**: si iscrive con l'app Android oppure con la pagina web. Possiede la **chiave privata del partecipante** e il **codice segreto del partecipante**, che non escono mai dal suo telefono.
- **Server**: `https://reservebot-api.parteci.workers.dev` (Cloudflare: Worker + Durable Objects + D1).
- **Pagina web del partecipante**: `https://reservebot.parteci.workers.dev`.

## I nomi usati

| Nome | Chi lo crea | Dove sta | Segreto? |
|---|---|---|---|
| Argomento del PR | app del PR, una volta per evento | QR, collegamento del Post, scheda | No, è pubblico |
| Chiave pubblica del PR | app del PR, una volta per evento | scheda | No |
| Chiave privata del PR | app del PR | solo tabella `Eventi` del PR | **Sì** |
| Codice segreto del PR | app del PR | solo tabella `Eventi` del PR (il server conserva solo l'impronta) | **Sì** |
| Argomento del partecipante | telefono del partecipante, una volta per prenotazione | dentro il pacchetto cifrato per il PR | Lo conoscono solo partecipante e PR |
| Chiave pubblica del partecipante | telefono del partecipante | dentro il pacchetto cifrato per il PR | Lo conoscono solo partecipante e PR |
| Chiave privata del partecipante | telefono del partecipante | solo tabella `PartecipantiEventi` del partecipante | **Sì** |
| Codice segreto del partecipante | telefono del partecipante | solo tabella `PartecipantiEventi` del partecipante (il server conserva solo l'impronta) | **Sì** |
| Chiave della chat dell'evento (futura) | app del PR, una volta per evento | dentro la conferma, cifrata per ogni partecipante | Solo PR e partecipanti confermati |

## I canali di un evento

| Canale | Identificato da | Chi scrive | Chi legge | A che cosa serve |
|---|---|---|---|---|
| Scheda dell'evento | argomento del PR | solo il PR (codice segreto del PR) | tutti | dati dell'evento e campo `avviso` |
| Cassetta del PR | argomento del PR | tutti (pacchetti cifrati con la chiave pubblica del PR) | il PR | prenotazioni e messaggi privati al PR |
| Cassetta del partecipante | argomento del partecipante | il PR (cifrato con la chiave pubblica del partecipante) | il partecipante | conferme e messaggi privati dal PR |
| Argomento FCM `ev-<argomento del PR>` | argomento del PR | solo il server | i partecipanti iscritti (app Android) | avviso "scheda cambiata" |
| Argomento FCM `pr-<argomento del PR>` | argomento del PR | solo il server | il PR | avviso "nuove prenotazioni" (1 minuto dopo il primo pacchetto, poi al massimo ogni 30 minuti) |
| Argomento FCM `pa-<argomento del partecipante>` | argomento del partecipante | solo il server | il partecipante | avviso "il PR ti ha risposto" (stesse regole di raggruppamento) |
| Chat dell'evento (futura) | argomento del PR | i partecipanti confermati (cifrato con la chiave della chat) | i partecipanti confermati | messaggi tra partecipanti |

## Gli indirizzi del server

| Chi | Operazione | Che cosa fa |
|---|---|---|
| App del PR | POST `/scheda/<argomento del PR>` + `X-Segreto` + `X-Fine-Evento` | crea la scheda e registra il PR come proprietario della sua cassetta |
| App del PR | PUT `/scheda/<argomento del PR>` + `X-Segreto` + `X-Fine-Evento` | modifica la scheda (non può spostare la fine in avanti); se la scheda cambia davvero, avvisa i partecipanti con FCM |
| App del PR | DELETE `/scheda/<argomento del PR>` + `X-Segreto` | chiude la scheda (resta la riga di memoria); se l'evento non era finito, avvisa i partecipanti con FCM |
| Partecipante | GET `/scheda/<argomento del PR>` | legge la scheda (fino alla fine esatta dell'evento) |
| Partecipante | POST `/cassetta/<argomento del partecipante>/proprietario` + `X-Segreto` | diventa proprietario della sua cassetta |
| Chiunque | POST `/cassetta/<argomento>` | deposita un pacchetto cifrato (massimo 4.096 byte, massimo 1.000 messaggi) |
| Chiunque | GET `/cassetta/<argomento>` | legge i messaggi presenti, una riga JSON per messaggio, poi chiude |
| Chiunque | WebSocket `/cassetta/<argomento>/diretta` | riceve i messaggi presenti e poi quelli nuovi; risponde "pong" al "ping" |
| Proprietario | DELETE `/cassetta/<argomento>?ids=...` + `X-Segreto` | cancella i messaggi già salvati |

## I flussi

### PR
1. Il PR crea l'evento: l'app genera argomento, chiavi e codice segreto **una sola volta**.
2. App del PR → POST della scheda → l'app crea il QR e il collegamento `https://reservebot.parteci.workers.dev/e/<argomento del PR>`.
3. Il PR modifica l'evento: app del PR → PUT della scheda (eventualmente con `avviso`) → il server invia un avviso FCM a `ev-<argomento del PR>`.
4. All'apertura: app del PR → GET della cassetta del PR → salva i partecipanti → DELETE dei messaggi salvati e della spazzatura → POST delle conferme nelle cassette dei partecipanti.
5. Con la pagina aperta: WebSocket sulla cassetta del PR, stessi passi del punto 4.
6. Un giorno dopo la fine dell'evento: ultima sincronizzazione → DELETE della scheda → l'app svuota argomento, chiavi e codice segreto.

### Partecipante
1. Partecipante → GET della scheda (dal collegamento o dal QR).
2. Dopo la chat simulata: crea argomento, chiavi e codice segreto del partecipante (una sola volta) → POST `/proprietario`.
3. Partecipante → POST del pacchetto cifrato con la chiave pubblica del PR nella cassetta del PR. Il pacchetto contiene `tipo: "prenotazione"`, argomento e chiave pubblica del partecipante, `ntfyInviatoIl`.
4. Partecipante → WebSocket sulla sua cassetta → riceve la conferma (con lo stesso `inviatoIl`) → salva "confermato" → DELETE della conferma.
5. Modifica della prenotazione: nuovo POST con lo stesso `idUtente`; il PR sostituisce la riga (`replace`) e rimanda la conferma.
6. App Android: iscrizione all'argomento FCM `ev-<argomento del PR>`; GET della scheda solo dopo l'avviso. Pagina web: GET della scheda a ogni apertura.

## Le regole decise

- **Scadenza della scheda:** la scheda sparisce alla fine esatta dell'evento (giorno di `dataFine` + `orarioFine`). Ogni notte il server cancella le schede scadute.
- **Regola 1:** il server rifiuta lo spostamento in avanti della fine dell'evento. Per un'altra data serve un evento nuovo.
- **Regola 2:** dopo la scadenza il server conserva una riga con argomento e data di fine per un anno, così l'argomento non si può riusare; poi la cancella.
- **Regola 3:** l'app del PR rifiuta di creare il QR per un evento finito; la pulizia svuota argomento, chiavi e codice segreto.
- **Limite:** un evento non può finire oltre un anno da oggi.
- **Cassette:** i messaggi scadono dopo 10 giorni; una cassetta inutilizzata per 30 giorni cancella tutto.
- **Tabella `PartecipantiEventi` del PR:** salvataggio con `replace` (le modifiche del partecipante sostituiscono la riga).
- **Notifiche raggruppate delle cassette:** la prima parte 1 minuto dopo il primo messaggio, poi al massimo una ogni 30 minuti; quando il proprietario fa DELETE dei messaggi salvati, la notifica in attesa si annulla.
- **Avviso dei cambiamenti:** campo `avviso` nella scheda (un solo PUT del PR) + notifica FCM all'argomento `ev-<argomento del PR>`.
- **Chat tra partecipanti (futura):** sull'argomento del PR, protetta dalla chiave della chat che il PR consegna dentro la conferma. La chat privata tra due partecipanti avviene solo se il secondo partecipante acconsente.
- **Pagamento (futuro):** il server verificherà la ricevuta di Google prima di accettare la scheda di un evento nuovo.
