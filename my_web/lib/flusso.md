1. Partecipante: inquadra il QR con la fotocamera
   → il browser apre https://reservebot.parteci.workers.dev/e/<argomento del PR>
2. Pagina web (rotta GoRouter /e/:argomento):
   GET /scheda/<argomento del PR> → salva la scheda in localStorage "Eventi" → apre la chat
3. Chat: lavora solo in memoria (MomentaneiCubitSimulazione), come nell'app
4. Fine della chat: il bot salva la prenotazione in localStorage "PartecipantiEventi"
5. Pagina web (PartecipantiEventiCubitUi.partecipanteInvia, versione web):
   crea l'argomento, la coppia di chiavi e il codice segreto del partecipante
   e li salva nella riga della prenotazione
   POST /cassetta/<argomento del partecipante>/proprietario   (X-Segreto)
   POST /cassetta/<argomento del PR>  pacchetto cifrato con la chiave pubblica del PR
   (il server lo sposta nella cassetta unica del PR)
6. Pagina web: mostra le schede degli eventi del partecipante (CardEventoNtfy)
7. Ogni scheda non ancora confermata apre il WebSocket /cassetta/<argomento del partecipante>/diretta
   arriva la conferma del PR (tipo 'conferma' + inviatoIl giusto)
   → ntfyConfermato = 1 in localStorage → DELETE della conferma (X-Segreto)
8. Il partecipante chiude il browser e lo riapre dopo giorni:
   la pagina