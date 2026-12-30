# Reserve bot — Cloudflare: concetti e comandi

Documento di riferimento per i due progetti che girano su Cloudflare:

| Progetto (cartella) | Worker | Indirizzo | Contenuto |
|---|---|---|---|
| `reservebot-api` | `reservebot-api` | `https://reservebot-api.parteci.workers.dev` | **codice** (`src/index.js`, `src/fcm.js`): il server |
| `reserve_bot_web` | `reservebot` | `https://reservebot.parteci.workers.dev` | **solo file** (`build/web`): la pagina Flutter web del partecipante |

---

## 1. Che cos'è un Worker

Un **Worker** è un piccolo programma che Cloudflare esegue sui suoi server, distribuiti in centinaia di città del mondo.
- Non si gestisce nessun computer: si carica il codice e Cloudflare lo esegue quando arriva una richiesta, nel data center più vicino a chi la fa.
- Oltre la soglia gratuita si pagano solo le richieste, non il tempo in cui il Worker resta fermo.
- Un Worker può contenere **codice** (il server), **solo file** (la pagina web), oppure entrambi.

**Indirizzo gratuito:** ogni Worker riceve un indirizzo così composto:

```
<nome del Worker>.<sottodominio dell'account>.workers.dev
   reservebot          parteci
```

Il nome del Worker è il campo `"name"` del file `wrangler.jsonc`. Se si pubblica con un nome diverso, Wrangler crea un **secondo** Worker con un altro indirizzo, invece di aggiornare quello esistente.

---

## 2. Terminologia

### 2.1 Quello che Reserve bot usa già

| Termine | Significato | In Reserve bot |
|---|---|---|
| **Worker** | programma eseguito da Cloudflare | il server e la pagina |
| **Static assets** | file consegnati così come sono, senza codice | la pagina Flutter web (`build/web`) |
| **Durable Object** | un'"istanza" con un nome, il suo piccolo database SQLite e il suo codice; ne esiste una sola per nome in tutto il mondo | ogni cassetta (una per argomento) |
| **Alarm** | sveglia di un Durable Object | raggruppamento delle notifiche FCM, pulizia dei messaggi scaduti |
| **WebSocket con ibernazione** | collegamento aperto che non costa mentre è fermo | ascolto in diretta della cassetta (`/diretta`), "ping" → "pong" automatico |
| **D1** | database SQLite gestito da Cloudflare | `reservebot-db`, tabella `schede` |
| **Binding** | il "cavo" che collega un Worker a una risorsa, con un nome | `CASSETTA` (Durable Object), `reservebot_db` (D1) |
| **Secret** | variabile nascosta: si scrive ma non si rilegge | `FIREBASE_SERVICE_ACCOUNT` |
| **Cron Trigger** | esecuzione a orario fisso | pulizia notturna `0 3 * * *` |
| **Migration** | istruzione che cambia la struttura | `v1`/`v2` dei Durable Object in `wrangler.jsonc`; i file `.sql` per D1 |
| **Wrangler** | programma da terminale per gestire tutto | `npx wrangler ...` |
| **`wrangler.jsonc`** | file di configurazione di un Worker | uno per progetto |
| **Deployment / Version** | ogni pubblicazione crea una versione; si può tornare indietro | il "Current Version ID" nel terminale |
| **Observability / Logs** | registri di ciò che fa il Worker | i `console.log` del server |
| **Single-page application** | ogni indirizzo sconosciuto riceve `index.html` | `/e/<argomento>` arriva a GoRouter |
| **Compatibility date** | data delle regole di funzionamento del Worker | `compatibility_date` in `wrangler.jsonc` |

### 2.2 Quello che Reserve bot non usa ancora

| Termine | Cosa fa | Possibile uso |
|---|---|---|
| **Dominio personalizzato (Custom Domain)** | un indirizzo proprio al posto di `workers.dev` | link e QR con il marchio Reserve bot |
| **Registrar** | acquisto di domini a prezzo di costo | comprare il dominio |
| **Turnstile** | verifica gratuita e quasi invisibile "sei una persona?" | bloccare le prenotazioni finte dei bot sulla pagina web |
| **Rate Limiting** | limite di richieste per indirizzo in un certo tempo | limitare gli abusi verso il server |
| **R2** | archivio di file (immagini, PDF), senza costi di scaricamento | immagini dei post, locandine |
| **KV** | archivio chiave-valore molto veloce in lettura | configurazioni e testi globali |
| **Queues** | code di lavori da eseguire dopo | invii di massa, lavori pesanti |
| **Workflows** | processi a più passi che durano ore o giorni | promemoria del giorno prima dell'evento |
| **Email Routing / Email Workers** | ricevere ed elaborare email sul proprio dominio | `supporto@...`, segnalazioni |
| **Workers AI** | modelli di intelligenza artificiale eseguiti da Cloudflare | testi automatici per i post |
| **Zero Trust Access** | protezione con login di pagine riservate | pagina di amministrazione |
| **WAF / DDoS** | protezione da attacchi | già attiva in automatico |
| **Pages** | prodotto precedente per i siti statici | sostituito dai Worker con static assets |

Il terminale può mostrare un avviso sul nuovo programma `cf` di Cloudflare: Wrangler continua a funzionare.

---

## 3. Pagina del partecipante (`reserve_bot_web`)

### 3.1 Configurazione (`wrangler.jsonc`, nella cartella principale del progetto)

```jsonc
{
  "name": "reservebot",
  "compatibility_date": "2026-11-19",
  "preview_urls": false,
  "assets": {
    "directory": "./build/web",
    "not_found_handling": "single-page-application"
  }
}
```

### 3.2 Pubblicare una modifica

`flutter build web` **non pubblica**: costruisce la pagina solo sul computer, nella cartella `build\web`.
`npx wrangler deploy` carica quella cartella su Cloudflare. Dopo ogni modifica, sempre tutti e due, in quest'ordine:

```
flutter build web
npx wrangler deploy
```

### 3.3 Altri comandi

| Comando | Quando |
|---|---|
| `flutter run -d chrome` | provare la pagina sul PC prima di pubblicarla |
| `flutter analyze` | cercare errori nel codice |
| `flutter clean` poi `flutter pub get` | dopo aver cambiato `pubspec.yaml`, o se la compilazione si comporta in modo strano |
| `npx wrangler deployments list` | elenco delle pubblicazioni |
| `npx wrangler rollback` | tornare alla versione precedente |

**Nota sulle prove:** la cifratura del browser (Web Crypto) funziona solo su `https://` oppure su `localhost`.
La pagina servita dal PC e aperta dal telefono con `http://192.168...` non può cifrare: la cifratura si prova con Chrome sul PC o sulla pagina pubblicata.

---

## 4. Server (`reservebot-api`)

### 4.1 Cosa lanciare dopo una modifica

| Cosa è stato modificato | Comandi |
|---|---|
| `src/index.js` o `src/fcm.js` | `npx wrangler deploy` |
| `wrangler.jsonc` (binding, cron, classi dei Durable Object) | `npx wrangler deploy` |
| Struttura della tabella D1 (per esempio una colonna nuova) | prima `npx wrangler d1 execute reservebot-db --remote --file=migrazione.sql` (e `--local` per le prove sul PC), poi `npx wrangler deploy` |
| Un secret | `npx wrangler secret put NOME` (attivo subito, senza deploy) |

### 4.2 Altri comandi

| Comando | A cosa serve |
|---|---|
| `npx wrangler tail` | **log in diretta** del server mentre si fa una prova: il più utile per trovare errori |
| `npx wrangler dev` | il server sul PC (`http://localhost:8787`) con D1 e cassette locali, senza toccare quelli veri |
| `npx wrangler d1 execute reservebot-db --remote --command "SELECT * FROM schede"` | leggere la tabella vera |
| `npx wrangler d1 export reservebot-db --remote --output=backup.sql` | copia di sicurezza del database |
| `npx wrangler d1 time-travel info reservebot-db` | fino a quando si può riportare indietro il database ("Viaggio nel tempo" nel sito) |
| `npx wrangler secret list` | nomi dei secret (non i valori) |
| `npx wrangler deployments list` | elenco delle pubblicazioni |
| `npx wrangler rollback` | tornare alla versione precedente |
| `npx wrangler login` | entrare nell'account Cloudflare |
| `npx wrangler whoami` | controllare con quale account si è collegati |

---

## 5. Wrangler installato nel progetto

`npx wrangler` usa la copia di Wrangler installata **nella cartella del progetto** (`node_modules`).
Se nella cartella non c'è, scarica l'ultima versione pubblicata e chiede `Ok to proceed? (y)` ogni volta che Cloudflare ne pubblica una nuova.

Per installarlo nel progetto (una volta sola, dalla cartella del progetto):

```
npm install --save-dev wrangler
```

Per aggiornarlo quando si vuole:

```
npm install --save-dev wrangler@latest
```

Nel progetto Flutter web aggiungere `node_modules/` al file `.gitignore`.
