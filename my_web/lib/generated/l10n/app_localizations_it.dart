// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get comment_ui => '--- STRINGHE DELLA UI ---';

  @override
  String get categorieAppuntamenti => 'Categorie d\'appuntamento';

  @override
  String get botAttivo => 'Bot  Attivo';

  @override
  String get botinattivo => 'Bot  inattivo';

  @override
  String get scrittaCambiamenti => 'Salva per confermare i cambiamenti';

  @override
  String get tabBarAgenda => 'Agenda';

  @override
  String get tabBarSocial => 'Social';

  @override
  String get tabBarAppuntam => 'Appuntam';

  @override
  String get collaboratori => 'Collaboratori';

  @override
  String get testoCartaRappresentanti => 'Rappresentanti';

  @override
  String get testoCartaIncontroDiLavoro => 'Incontro di lavoro';

  @override
  String get testoCartaColloquioDiLavoro => 'Colloquio di lavoro';

  @override
  String get pulsanteMoltepliciDate => 'Crea molteplici date';

  @override
  String get creaOrariTestoButton => 'crea orari';

  @override
  String get myCardButtonCreaOrari => 'Crea Orari';

  @override
  String get testoLabel => 'filtra';

  @override
  String get testoBottonCreaMoltepliciOrari => 'Crea molteplici orari';

  @override
  String get testoBottonFiltraSenzaOrari => 'filtra senza orari';

  @override
  String get testoTodos => 'tutti';

  @override
  String get testoLunedi => 'lunedì';

  @override
  String get testoMartedi => 'martedì';

  @override
  String get testoMercoledi => 'mercoledì';

  @override
  String get testoGiovedi => 'giovedì';

  @override
  String get testoVenerdi => 'venerdì';

  @override
  String get testoSabato => 'sabato';

  @override
  String get testoDomenica => 'domenica';

  @override
  String get testoSenzaOrari => 'Senza orari';

  @override
  String get creaOrariSingolarmente => 'Crea orari singolarmente';

  @override
  String get guidaCreaListaOrari =>
      'In alto, scegli l\'orario e poi tocca il pulsente aggiungi, ripeti questa azione per creare la tua lista degli orari.';

  @override
  String get giorniFestiviCancellatiDate =>
      'Scegli i giorni festivi o non lavorativi, che saranno esclusi nel passo successivo per la creazione delle date';

  @override
  String get testoAllaFineSoloPerSocial =>
      'Questa applicazione (Reserve bot) è un prodotto indipendente e non è in alcun modo affiliato, supportato o sponsorizzato da WhatsApp o altre piattaforme di messaggistica.';

  @override
  String get testoBottonUlteriore => 'Inserisci gli orari per queste date';

  @override
  String get testoBottonRipristinaTutto => 'Indietro allo stato iniziale';

  @override
  String get testoBottonEliminaTutto => 'Elimina tutto';

  @override
  String get testoBottonCancellaDate => 'Cancella tutte le date';

  @override
  String get testoBottonHome => 'Home';

  @override
  String get letteraL => 'L';

  @override
  String get letteraMa => 'M';

  @override
  String get letteraMe => 'M';

  @override
  String get letteraG => 'G';

  @override
  String get letteraV => 'V';

  @override
  String get letteraS => 'S';

  @override
  String get letteraD => 'D';

  @override
  String get testoBottonIndietro => 'Indietro';

  @override
  String get testoBottonAvanti => 'Avanti';

  @override
  String get salvaButton => 'salva';

  @override
  String get dataInizio => 'data d\'inizio';

  @override
  String get dataFine => 'data di fine ';

  @override
  String get selezIntervallo => 'Seleziona Intervallo';

  @override
  String get testoBottonCondividiAppuntam => 'Condividi appuntam.';

  @override
  String get testoBottonNo => 'No';

  @override
  String get testoBottonOk => 'Ok';

  @override
  String get testoBottonConcedi => 'Concedi';

  @override
  String get testoBottonContinua => 'Continua';

  @override
  String get testoStatoIniziale => 'Stato iniziale';

  @override
  String get testoBottonSostituisci => 'Sostituisci';

  @override
  String get testoBottonAggiungi => 'Aggiungi';

  @override
  String get testoBottonCancella => 'Cancella';

  @override
  String get testoBottonElimina => 'Elimina';

  @override
  String get testoBottonEsci => 'Esci';

  @override
  String get testoAvviso => 'Avviso';

  @override
  String get illimitati => 'illimitati';

  @override
  String get campiObbligatori =>
      'I campi che seguono sono vuoti ma sono obbligatori,';

  @override
  String vuoiEliminareEvento(
    Object elemento1,
    Object elemento2,
    Object elemento3,
  ) {
    return 'Vuoi eliminare l\' evento con titolo $elemento1, con data d\'inizio $elemento2, e con la data di fine $elemento3?';
  }

  @override
  String vuoiEliminarePartecipante(Object elemento1, Object elemento2) {
    return 'vuoi eliminare il partecipante $elemento1 all\' evento con titolo \' $elemento2 \' ?';
  }

  @override
  String get nonPartecipanti =>
      'Non ci sono ancora partecipanti per questo evento!\n Quando ci saranno i partecipanti potrai condividerli per WhatsApp selezionando una di queste opzioni :  ';

  @override
  String get nonPartecipantiSolo =>
      'Non ci sono ancora partecipanti per questo evento!';

  @override
  String get titoloEvento => 'Inserisci titolo (necessario)';

  @override
  String get titoloCondividiPartecipante => 'Condividi partecipanti';

  @override
  String get partecipantiSolo => 'Partecipanti';

  @override
  String get condividiPartecipanti =>
      'la funzionalità condividerà la lista dei partecipanti al collaboratore all\' entrata dell\'evento, quest\'ultimo dovrà tenere la nostra app \'Reserve Bot\' installata sul suo cellulare, in questo modo digitando il codice o il nome del partecipante, visualizzerà i suoi dati e potrà spuntare l\' arrivo all\'evento del partecipante  ';

  @override
  String get condividi => 'Condividi';

  @override
  String get condividiEvento => 'Condividi evento';

  @override
  String get testoInviaEvento => 'Invia evento';

  @override
  String get testoInviaPartecipanti => 'Invia partecipanti';

  @override
  String get titoloCondividiWhatsapp => 'Condividi partecipanti';

  @override
  String get testoPr => 'Pr';

  @override
  String get testoOrganizzatore => 'Organizzatore';

  @override
  String get testoStaffPorta => 'Staff porta';

  @override
  String get titoloMessaggioDiTesto => 'Messaggio di testo';

  @override
  String get descrizionePrOrganizatore =>
      'Il Pr invia i partecipanti come FILE all\'organizzatore che dalla nostra app visualizzerà tutto esattamente come te. Deve aver installato la nostra app';

  @override
  String get descrizioneOrganizatoreStaff =>
      'l\' organizzatore invia il FILE, con tutti i partecipanti ricevuti dai PR allo staff all\' ingresso che visualizzerà dalla nostra app tutto. Deve aver installato la nostra app';

  @override
  String get descrizionePartecipantiMessagioTesto =>
      'la lista dei partecipanti viene inviata come semplice messaggio di testo, ideale per PR indipendenti.';

  @override
  String get titoloDatiNecessariEvento => 'Dati necessari';

  @override
  String get descrizioneInviaEvento =>
      'Cliccando su \'Condividi evento\' invierai ai tuoi PR o collaboratori, tramite WhatsApp,\n la scheda evento che hai creato. Solo se hanno già installato questa app la visualizzeranno esattamente come te.';

  @override
  String get testoInviaEventoDueWhatsapp =>
      'Invia ai tuoi PR o collaboratori la scheda evento che hai creato.\nSolo se hanno già installato questa app la visualizzeranno esattamente come te. Da quale tuo WhatsApp vuoi inviare l\' evento creato?';

  @override
  String get descrizioneCondivideListaPartecipantiFile =>
      'Condividi la lista dei partecipanti dell\' evento allo staff alla porta come File';

  @override
  String get descrizioneCondivideListaPartecipantiTesto =>
      'Condividi la lista dei partecipanti dell\' evento come semplice messaggio di testo';

  @override
  String get mettiNickName =>
      'Inserisci il tuo NICK NAME, sarà visibile all\' organizzatore per ogni partecipante, senza il numero di cellulare del partecipante';

  @override
  String get descrizioneCondividiWhatsapp =>
      'Clicca l\' opzione per condividere i partecipanti dell\'evento su WhatsApp. Come FILE o semplice messaggio di testo';

  @override
  String get messagioAppsWhatsAppVuote =>
      'Nessuna versione di WhatsApp trovata sul dispositivo.';

  @override
  String get datiNecessariEvento =>
      'I dati necessari dell\'evento saranno comunicati a chi ti contatta sulla tua chat in maniera predefinita, insieme alle date e orari di inizio e fine evento. Se lasci l\' opzione \'ospiti aggiuntivi\' a 0, il partecipante sarà informato che non potrà essere accompagnato da altre persone';

  @override
  String get salvaPrimaEvento =>
      'Devi prima salvare l\' evento e poi puoi condividerlo';

  @override
  String get titoloDatiOpzionaliEvento => 'Dati opzionali';

  @override
  String get datiOpzionaliEvento =>
      'I dati opzionali come \' informazioni aggiuntive\' e \'aggiungi modifiche\' se inseriti, saranno comunicati dal bot ai partecipanti dell\'evento nel menù principale sulla tua chat. \'Aggiungi modifiche\' potrebbe essere molto utile se vuoi comunicare ai partecipanti cambiamenti occorsi all\' ultimo momento';

  @override
  String get eliminaTuttoEventi =>
      'Vuoi eliminare tutti gli eventi? Se tocchi il pulsante elimina si cancelleranno anche tutte le liste dei partecipanti e la configurazione dei social. Ti ricordiamo che puoi mettere in pausa il bot (toccando il pulsante verde), in questo modo il bot non risponderà più alle notifiche';

  @override
  String get guidaEventiTreScreenTitolo1 => '1. Utilizzo consigliato';

  @override
  String get guidaEventiTreScreenTesto1 =>
      'Usa il calendario sia per creare eventi che per visualizzarli, puoi toccare i pulsantini con i mesi e cliccare sulla data';

  @override
  String get guidaEventiTreScreenTitolo2 => 'Stessa data';

  @override
  String get guidaEventiTreScreenTesto2 =>
      'Puoi creare Eventi con la stessa data d\'inizio, però ti consigliamo di modificare gli altri parametri';

  @override
  String get informazioniAggiuntiveFacoltativo =>
      'Informazioni aggiuntive (opzionale)';

  @override
  String get aggiungiLuogo => 'Aggiungi luogo (necessario)';

  @override
  String get modificheEventoFacoltativo =>
      'Aggiungi modifiche occorse successivamente alla creazione dell\'evento (opzionale)';

  @override
  String get prezzoStandard => 'Prezzo';

  @override
  String get luogoEvento => 'Luogo dell\'evento';

  @override
  String get e => 'e';

  @override
  String get ospitiIllimitati => 'Accompagnatori illimitati';

  @override
  String get ospitiAggiuntivi => 'Accompagnatori aggiuntivi';

  @override
  String get ingressoStandard => 'Ingresso standard';

  @override
  String get informazioniPrive =>
      'Inserisci le informazioni per il privé (facoltativo) .....  esempio : tavolo e tre accompagnatori compreso nel prezzo';

  @override
  String get donneGratis => 'Donne gratis';

  @override
  String get quantiOspiti => 'quanti ospiti';

  @override
  String get creaEvento => 'crea evento';

  @override
  String get togliFiltro => 'togli il filtro';

  @override
  String get erroreDiBattitura => 'Errore di battitura! Riprova a digitare';

  @override
  String get caricamentoPartecipanti => 'Caricamento partecipanti in corso...';

  @override
  String get creaDateEvento =>
      'Crea la data di inizio e fine del tuo evento, tocca due volte consecutive la stessa data se il tuo evento termina nello stessa giornata, altrimenti tocca due date differenti. Alla fine tocca salva in alto a destra.';

  @override
  String limiteCreazioneDate(String elemento1) {
    return 'Hai superato il limite massimo per creare nuove date per la categoria $elemento1';
  }

  @override
  String limiteCreazioneOrari(String elemento1) {
    return 'Hai superato il limite massimo per creare nuovi orari per la categoria $elemento1';
  }

  @override
  String testoSicuroEliminarData(String elemento1) {
    return 'Sei sicuro che vuoi eliminare la data $elemento1?';
  }

  @override
  String dataContieneAppuntamenti(String elemento1) {
    return 'La data $elemento1 non può essere eliminata perché contiene degli appuntamenti';
  }

  @override
  String get testoNonPuoCreareAppuntamenti =>
      'Non puoi ancora creare appuntamenti in questa fase. Prosegui con i prossimi passi e salva le modifiche per abilitarli.';

  @override
  String get lAppNonHaPermissiNotifiche =>
      'L\'app non ha i permessi per le notifiche, per utilizzare l\'app nella prossima schermata nelle impostazioni, devi cercare il nome della nostra app \'Reserve_bot\', cliccare sopra e concedere i permessi.';

  @override
  String get testoPermissiContattiBloccati =>
      'I permessi per i contatti sono stati bloccati. Non potrai selezionare WhatsApp, adesso puoi riabilitarli solo manualmente nelle impostazioni del dispositivo.';

  @override
  String get testoNegatoPermissiContatti =>
      'Hai negato i permessi per i contatti, in questo modo non potrai selezionare WhatsApp';

  @override
  String get testoPermessoContatti =>
      'Il bot per agendare appuntamenti in WhatsApp, ha bisogno dei permessi dei contatti, nessun dato sarà salvato su server esterni. Vuoi continuare?';

  @override
  String get orariAllDelete =>
      'Vuoi cancellare tutti gli orari che vedi sullo schermo?';

  @override
  String appuntamentiEditaCancella(
    String elemento1,
    String elemento2,
    String elemento3,
  ) {
    return 'Sei sicuro di voler cancellare l\'appuntamento di $elemento1, alle ore $elemento2, a nome di $elemento3?';
  }

  @override
  String get crearePrimaGliOrari =>
      'Devi prima creare gli orari e solo dopo puoi aggiungerli alle date';

  @override
  String orariAddOUpdate(String dateString) {
    return 'La data $dateString possiede già degli orari. Vuoi eliminare tali orari preesistenti e sostituirli con quelli adesso creati? Oppure desideri aggiungere i nuovi orari a quelli già esistenti?';
  }

  @override
  String get eliminaTutto =>
      'Vuoi Eliminare tutto? Se premi Elimina, si cancelleranno date, orari, social, prenotazioni effetuate. Ti ricordiamo che puoi anche mettere in pausa il bot di questo negozio.';

  @override
  String get checkWhatsApp =>
      'Se deselezioni si andranno a cancellare anche tutti i contatti che hai scelto. ¿Vuoi davvero cancellare le tue scelte?';

  @override
  String get checkUnoSolo =>
      'Perlomeno deve esserci un social selezionato per permettere al bot di rispondere. Ti ricordiamo che puoi mettere in pausa il tutto, in questo modo la risposta del bot non sarà inviata';

  @override
  String dateSenzaOrario(String dateString) {
    return 'Se vuoi continuare, devi creare gli orari per le date : $dateString. Oppure nella schermata precedente, tocca la X per cancellare la data che non vuoi utilizzare';
  }

  @override
  String get deleteTutto =>
      'Vuoi davvero cancellare tutte le date e gli orari?';

  @override
  String eliminaOrario(String elemento1) {
    return 'Sei sicuro di voler eliminare l\'orario $elemento1 ?';
  }

  @override
  String get dateOrariAlloStatoIniziale =>
      'Vuoi davvero che le date e gli orari ritornano allo stato iniziale, come oggi all\'apertura dell\'app?';

  @override
  String get escoDeleteDate =>
      'Se tocchi ESCI si perderanno tutti i cambiameni effettuati, devi prima salvare le modifiche che hai effettuato.';

  @override
  String get testoDataAppuntamento => 'Data';

  @override
  String get testoOrarioAppuntamento => 'Orario';

  @override
  String get testoNomeAppuntamento => 'Nome';

  @override
  String get testoContatto => 'Contatto';

  @override
  String get testoDaCheSocial => 'Da che social';

  @override
  String get testoCheAgenda => 'Che agenda';

  @override
  String get testoSpecialita => 'Specialità';

  @override
  String get testoDataInvioDati => 'Data invio dati';

  @override
  String get testoCreaAppuntamento => 'Crea appuntamento';

  @override
  String get testoNomeCognome => 'nome';

  @override
  String get testonegozioAppuntamento => 'categoria';

  @override
  String get testoDataRegistroAppuntamento => 'Data registro';

  @override
  String get testoPrenotato => 'prenotato';

  @override
  String get testoLibero => 'libero';

  @override
  String get testoCreaAppunt => 'crea appunt.';

  @override
  String get bottonSalvaAppuntamento => 'Salva appuntamento';

  @override
  String get testoAppuntamentiPer => 'Appuntamenti per';

  @override
  String get testoCondividiLista => 'Condividi lista';

  @override
  String get testoNonCiSonoAppuntamenti => 'Non ci sono appuntamenti';

  @override
  String get testoData => 'Data';

  @override
  String get testoAppuntamento => 'Appuntamento';

  @override
  String get bottonCancellaAppuntamento => 'Cancella Appuntamento';

  @override
  String get testoPrenot => 'Prenot.';

  @override
  String get testoPrincipaleSheetOrariMultipli =>
      'Saranno autogenerati tutti gli orari in base all\' apertura e chiusua della tua giornata lavorativa, inoltre dovrai inserire nel calcolo la durata media di ogni appuntamento';

  @override
  String get daCheOra => 'Da che ora';

  @override
  String get finoCheOra => 'Fino che ora';

  @override
  String get inizioPausa => 'Inizio pausa';

  @override
  String get finePausa => 'Fine pausa';

  @override
  String get campoRichiesto => 'è richiesto';

  @override
  String get testoMinutiRichiesti => 'i minuti sono richiesti';

  @override
  String get testoIniziale => 'iniziale';

  @override
  String get testoFinale => 'finale';

  @override
  String get testoInizioPausa => 'inizio pausa';

  @override
  String get testoTerminePausa => 'termine pausa';

  @override
  String scegliOrario(String titolo) {
    return 'Scegli l\'orario $titolo';
  }

  @override
  String get testoAzioneConSuccesso =>
      'E\' stata eseguita l\'azione con successo';

  @override
  String get orariInseritiDateScelte =>
      'Gli orari sono stati inseriti per le date selezionate.';

  @override
  String get testoSelezionaLeDate => 'Seleziona le date';

  @override
  String get guidaUsoPersonaleTitolo =>
      '🙋 Per Uso Personale: \nPer qualsiasi tipo d\' incontro';

  @override
  String get guidaUsoPersonale =>
      'Non riesci a vederti con qualcuno per i troppi impegni di entrambi? Tu proponi le date e gli orari che hai a disposizione, e una volta che l\'altra persona sceglie, il bot salva l\'appuntamento. Esempi: Vuoi organizzare un caffè con un amico o con tuo figlio che non vive con te? Oppure sei un professore di scuola e vuoi agendare gli incontri con i genitori, o vuoi che i tuoi alunni scelgano quando farsi Interrogare?';

  @override
  String get guidaEventiTitolo =>
      ' 📢 Per Eventi, sagre, raduni pubblici, discoteche, associazioni e public relations';

  @override
  String get guidaEventi =>
      'Per PR, Promoter, organizzatori. Pubblicizza il tuo evento pubblico sui social media o con una locandina per strada, indicando il tuo contatto chat( es. Whatsapp, Facebook, Instagram ecc..), il bot risponderà automaticamente ai numeri sconosciuti e/o ai tuoi contatti in rubrica, e gestirà le richieste di partecipazione e ti fornirà una lista dei partecipanti con i loro dati, che tu potrai condividere con i tuoi collaboratori tramite un pulsante in app, mentre ogni partecipante riceverà un codice univoco. Il tuo Collaboratore dovrà avere installata la nostra app «Reserve bot» dove inserendo il codice o il nome del partecipante (nella sua interfaccia grafica) immediatamente gli appariranno i dati del partecipante, velocizzando la fase di entrata dell\'evento';

  @override
  String get guidaListaCategoriaTitolo => '❓Esempio categorie:\n';

  @override
  String get guidaListaCategoria =>
      '- Liberi professionisti \n- Barbieri \n- Centro massaggi \n- assistenza tecnica, idraulico, ecc... \n- Per colloquio di lavoro \n- eventi pubblici, discoteche \n- personal trainer \n- Lezioni private personali \n- Studio medico \n- Rappresentanti \n- Commercialista \n- ecc..';

  @override
  String get guidaMaggioriDettagliTitolo => '🔎 Maggiori dettagli.\n';

  @override
  String get guidaMaggioriDettagli =>
      '🤖 Il bot agenda automaticamente appuntamenti di qualsiasi tipo, estremamente utile anche per la tua vita privata. Inoltre i tuoi clienti e contatti, in un secondo momento potranno disdire il loro appuntamento precedentemente agendato, interagendo con il bot sulla tua chat. Soprattutto sarai tu a scegliere con quali contatti il bot dovrà dialogare, per esempio: solo con uno o alcuni contatti della rubrica,  oppure potrai anche impostare che il bot potrà dialogare in chat con tutti, anche i numeri telefonici sconosciuti non presenti nei contatti della tua rubrica (utile per eventi pubblici e discoteche). Quando agendi personalmente un appuntamento sull\'app con la funzionalità agenda manuale, Il tutto viene comunicato immediatamente al bot per evitare che ci siano appuntamenti duplicati, con la stessa data e orario.';

  @override
  String get selezionaLaCategoria => 'seleziona la categoria';

  @override
  String get cartaUsoPersonale => 'Uso personale';

  @override
  String get cartaProffessionisti => 'Professionisti';

  @override
  String get cartaEventi => 'Eventi pubblici';

  @override
  String get cartaNegozi => 'Negozi';

  @override
  String get testoGuidaAlleCategorie => 'Guida alle categorie';

  @override
  String get testoContinuaEsalva =>
      'Continua a modificare e alla fine tocca salva';

  @override
  String get testoContinuaEavanti =>
      'Continua a modificare e alla fine tocca avanti';

  @override
  String get testoContinuaSelezzionareDate =>
      'continua a selezionare le date, e alla fine tocca salva​​';

  @override
  String get testoSalvaRendereDefinitivaModifica =>
      'Tocca salva per rendere definitiva la modifica';

  @override
  String get guidaCarteTitoloInAltoHome => 'Automatizza la tua chat';

  @override
  String get guidaCarteUnoInAltoHome =>
      'Il bot che agenda i tuoi appuntamenti rispondendo al posto tuo ai messaggi che arrivano sulla tua chat';

  @override
  String get guidaCarteDueInAltoHome =>
      'in chat, il cliente o amico sceglie la data e l\'orario che tu hai impostato, e il bot salverà l\'appuntamento nell\'app.';

  @override
  String get guidaCarteTreInAltoHome =>
      'il bot risponde solo ai contatti che tu vorrai. Inoltre potrai tu stesso agendare, cancellare appuntamenti in app';

  @override
  String get guidaCarteQuattroInAltoHome =>
      'massima privacy per tutti i dati, infatti si salveranno solo sul tuo dispositivo!';

  @override
  String get guidaDataInizioFine =>
      'In questa schermata, tocca una data di inizio e poi una data di fine. In questo modo selezionerai un gruppo di date consecutive.';

  @override
  String get guidaBottoneSalva =>
      'In alto a destra tocca Salva, così tutte le date selezionate verranno aggiunte per il prossimo passo, a parte i giorni della settimana che hai scelto di escludere nel passo precedente';

  @override
  String get testoCreaOrari => 'Crea orari per questa data';

  @override
  String get guidaOrariPerData =>
      'In alto, scegli l\'orario per questa data e poi tocca il pulsente aggiungi, ripeti questa azione per creare la tua lista degli orari. E poi tocca il pulsante in basso a destra \'Avanti\'';

  @override
  String get testoInformazioniImportante => 'Informazioni importanti';

  @override
  String get guidaAggiungereAppuntamenti =>
      'Una volta terminata la fase di creazione di date e orari, questa schermata è molto importante, qui potrai agendare personalmente un\'appuntamento toccando su un\'orario, potrai visualizzare o eliminare tutti i dati degli appuntamenti, condividere gli appuntamenti con gli altri. ecc.';

  @override
  String get testoGuidaUso => 'Guida d\'uso';

  @override
  String get hoCapito => 'ho capito';

  @override
  String get citaCreataInApp => 'creata in app';

  @override
  String get contattiSelezionati => 'Contatti selezionati';

  @override
  String get erroreCaricamentoContatti => 'Errore nel caricamento contatti';

  @override
  String get selezionaContatti => 'Seleziona i contatti per il bot';

  @override
  String get socialWhatsAppSconisciuti => 'WhatsApp sconosciuti';

  @override
  String get testoPerCrearePocheDate => 'Se devi creare solo una data';

  @override
  String get guidaToccaNelCalendarioPerLeDate =>
      'Tocca in alto la data nel calendario, successivamente per creare gli orari, ritocca la stessa data nel calendario';

  @override
  String get testoCreareMolteDate => 'Se devi creare più di una data';

  @override
  String get guidaSocialUnoTitolo => 'Punto fondamentale.';

  @override
  String get guidaSocialUno =>
      'Devi selezionare almeno un Social per permettere al bot di stare in ascolto e rispondere ai messaggi che arrivano sulla tua chat. Successivamente se vorrai disabilitare la risposta automatica del bot, tocca il pulsante verde in alto a sinistra';

  @override
  String get guidaSocialDueTitolo => 'WhatsApp contatti';

  @override
  String get guidaSocialDue =>
      'Se selezioni \'WhatsApp contatti\', devi almeno indicare un contatto già presente sul tuo dispositivo.';

  @override
  String get guidaSocialTreTitolo => 'WhatsApp numeri sconosciuti';

  @override
  String get guidaSocialTre =>
      'Se selezioni \'WhatsApp numeri sconosciuti\', permetterai al bot di rispondere sul tuo WhatsApp solo ai numeri che non hai registrato sulla rubrica del tuo dispositivo, se vuoi che, oltre i numeri sconosciuti, il bot risponda anche ad alcuni o tutti i contatti presenti sul tuo dispositivo devi selezionarli toccando il pulsante \' WhatsApp contatti \'';

  @override
  String get guidaSocialQuattroTitolo => 'Puoi selezionare entrambi';

  @override
  String get guidaSocialQuattro =>
      'Quindi nota: puoi selezionare sia \'WhatsApp contatti\' che \'WhatsApp numeri sconosciuti\', in questo modo il bot potrà rispondere in WhatsApp sia agli sconosciuti che ai contatti che hai selezionato';

  @override
  String get guidaCreareMolteDate =>
      'Tocca il pulsante \'Crea molteplici date\', oppure continua a selezionare le date sul calendario e dopo tocca il pulsante \'Crea orari\' che ti faciliterà tutta la creazione dell\'agenda';

  @override
  String get guidaCancellaDataTitolo => 'Cancella le date';

  @override
  String get guidaCancellaData =>
      'per cancellare una data devi premere per due secondi la data nel calendario';

  @override
  String get inAttesaLista => 'In attesa della lista...';

  @override
  String get listaNonInviata =>
      'L\'organizzatore non ha ancora toccato il pulsante in app «condividi partecipanti» per inviarti la lista dei partecipanti dell\'evento sul tuo WhatsApp, Drive o Gmail.';

  @override
  String get cliccaSulMessaggio =>
      'Una volta che l\' organizzatore lo farà, clicca sul messaggio ricevuto sul tuo WhatsApp, Drive o Gmail e automaticamente si aprirà Reserve Bot con l\'elenco completo.';

  @override
  String get digitaCodiceNome =>
      'Quando arriverà la lista, nell\' interfeccia usuario che apparirà digita il codice o il nome del partecipante: visualizzerai i suoi dati e potrai spuntare l\'arrivo, velocizzando l\'ingresso all\'evento.';

  @override
  String get testoIlPasoApaso => 'Il nostro passo a passo';

  @override
  String get guidaDelPasoApaso =>
      'Solo la prima volta sarai guidato in un passo a passo, succesivamente in ogni schermata dovrai toccare l\'icona con questo simbolo : ❓ per rivedere la guida d\'uso';

  @override
  String get guidaOrariUnaApiuDate =>
      'In basso tocca una o più date per aggiungerci gli orari appena creati. Una volta terminata la selezione delle date tocca il pulsante salva. Ripeti questo procedimento fino a che tutte le date abbiano orari';

  @override
  String get testoCreaOrariLavoro => 'Crea molteplici orari';

  @override
  String get guidaAlteranativaMoltiOrari =>
      'Questa è un\'alternativa veloce per creare molteplici orari con pochi clic, tocca il pulsante \'Crea molteplici orari\'';

  @override
  String get strumentiInAiuto => 'Strumenti d\'aiuto';

  @override
  String get guidaFiltraDate =>
      'Se tocchi un giorno della settimana (es. lunedì) saranno selezionate tutte le date con quel giorno. Inoltre c\'è il pulsante per filtrare solo le date senza orari, e c\'è anche una casella per filtrare liberamente... Inoltre se vuoi rivedere questa quida tocca questo simbolo ❓';

  @override
  String get deselezionareTuttiConttat => 'Deselez. tutti';

  @override
  String get selezionareTuttiConttat => 'Selez. tutti';

  @override
  String get testoAltreDate => 'Altre chat';

  @override
  String get numeriNonPresentiWhatsapp => 'No agendati';

  @override
  String get numeriNonPresentiWhatsappDos => 'In WhatsApp';

  @override
  String get numeriNonInRubrica => 'Numeri non in rubrica';

  @override
  String get testoIlBotRispondera => 'Il bot risponderà';

  @override
  String get testoBottonContatti => 'Contatti';

  @override
  String get testoQuandoIlBotSaraAttivo =>
      'Il bot risponderà alla piattaforma di messaggistica';

  @override
  String get testoSelezionato => 'selezionato';

  @override
  String get testoContatti => 'contatti';

  @override
  String get testoNumSconosciuti => 'num. sconosciuti';

  @override
  String get nessunaEsssecuzioneEsseguita => 'Seleziona almeno un social';

  @override
  String get testoSalvandoModifiche => 'Salvando modifiche';

  @override
  String get testoCaricando => 'Caricando';

  @override
  String get testoMessagioStreamUno => 'Aprendo database';

  @override
  String get testoMessagioStreamDos => 'Aspetta due secondi';

  @override
  String get testoMessagioStreamTres => 'Finendo';

  @override
  String get eliminaDateVuote => 'elimina date vuote';

  @override
  String get aggiornaOra => 'Aggiorna ora';

  @override
  String get aggiornaOraTesto =>
      'È disponibile una nuova versione dell\'app per migliorare la tua esperienza. Vuoi eseguire l\' aggiornamento indispensabile?';

  @override
  String get aggiornaOraTitolo => 'Aggiornamento disponibile';

  @override
  String get perNome => 'per nome';

  @override
  String get perId => 'per id';

  @override
  String get ospitiMassimo => 'Ospiti aggiuntivi massimo :';

  @override
  String get organizzatoreOCollaboratore =>
      'Sei un PR, organizzatore o promoter dell\'evento? allora tocca il pulsante «Crea eventi». Se invece sei un collaboratore che accoglierà i partecipanti all\'ingresso, tocca il pulsante «Giorno dell\'evento».';

  @override
  String get organizzatore => 'Crea eventi';

  @override
  String get collaboratore => 'Giorno dell\'evento';

  @override
  String get senzaServiziDipendentiTitolo => 'Senza servizi e dipendenti';

  @override
  String get senzaServiziDipendentiTesto =>
      'Al momento questa categoria «Negozi» non ha ancora implementato la funzionalità per fissare gli appuntamenti in base ai servizi che offre il tuo negozio e attualmente tutti gli appuntamenti sono salvati nell\' agenda di una unica persona (titolare)';

  @override
  String get prossimamenteTitolo => 'Prossimamente';

  @override
  String get prossimamenteTesto =>
      'Nei prossimi aggiornamenti, questa categoria «Negozi» darà la possibilità ad ogni dipendente di avere la sua agenda di appuntamenti a seconda dei suoi turni lavorativi e dei servizi che esegue.';

  @override
  String get botAttivato =>
      'Il bot sarà attivato, andrà a rispondere alle notifiche (ai messaggi sulle tue chat) secondo le tue impostazioni solo ai numeri di cellulare o contatti che hai scelto';

  @override
  String get botDisattivato =>
      'Il bot sarà disattivato, non risponderà a nessuna notifica e a nessun messaggio sulle tue chat';

  @override
  String get batteriaNonOttimizzata =>
      'In alcuni modelli di cellulari «Reserve bot» potrebbe funzionare male o non funzionare del tutto e non rispondere alle notifiche (messaggi), soprattutto quando il tuo cellulare ha lo schermo spento (nero, modalità sospensione). Prova ad impostare la batteria non ottimizzata, il consumo della tua batteria sarà minimo perchè deve solo consetire a «Reserve bot» di attivarsi una frazione di secondo per rispondere al messaggio. Nella prossima schermata cerca per tutte le app (interagendo con l\'interfaccia usuario) «Reserve bot» e concedi il permesso.';

  @override
  String get noNotificaPersistente =>
      'Nella tendina delle notifiche non hai la nostra notifica persistente informativa, in molti modelli di cellulari «Reserve bot» potrebbe funzionare ad intermittenza (in maniera saltuaria, discontinua) o non funzionare del tutto e non rispondere ad alcune notifiche (messaggi) che ti arrivano. Nella prossima schermata «informazioni app» di «Reserve bot» tocca «Notifiche» e abilita «tutte le notifiche di Reserve bot» In Effetti invieremo solo una notifica informativa persistente e nessun\'altra.';

  @override
  String get tavoli => 'Tavoli';

  @override
  String get tavoliPrenotati => 'Tavoli prenotati';

  @override
  String get areaPrive => 'Area privé';

  @override
  String get comment_bot =>
      '--- *************** STRINGHE DEL BOT   ******************    ---';

  @override
  String get comment_bot_Eventi =>
      '--- ***************  BOT  EVENTI   ******************    ---';

  @override
  String get ciao => 'ciao';

  @override
  String get scriviMessaggio => 'Scrivi un messaggio';

  @override
  String get aggiungiPartecipanti => 'Aggiungi un partecipante';

  @override
  String get testoRitentaDigitareSolo => 'Ritenta a digitare.';

  @override
  String get testoHaiInserito => 'hai inserito';

  @override
  String get tavoliMassimiDisponibili => 'Tavoli massimi disponibili';

  @override
  String get testoQualleIngreso =>
      'Devi digitare il numero 1 oppure 2. Ritenta a digitare.';

  @override
  String get testoDisponibiliSolo => 'Disponibili';

  @override
  String get quantiTavoliPista =>
      'Quanti tavoli per l\'area standard vuoi prenotare?';

  @override
  String get qualleIngresoAccedere => 'Per quale ingresso vuoi accedere ?';

  @override
  String get costoSolo => 'costo';

  @override
  String get tavoliDisponibili => 'Tavoli (ingresso standard) disponibili';

  @override
  String get nienteEventi =>
      'Al momento non sono presenti eventi in calendario, ti invitamo a tornare prossimamente a contattarci con questa stessa modalità o a seguirci sui nostri canali social, dove saranno pubblicati nuovi eventi. Grazie';

  @override
  String get durataEvento => 'L\'evento avrà la durata di';

  @override
  String get giorni => 'giorni';

  @override
  String get perEvento => 'Per l\'evento';

  @override
  String get sceltoEvento => 'Hai scelto l\'evento';

  @override
  String get situatoIn => 'situato in';

  @override
  String get dataEventoe => 'la data dell\'evento è';

  @override
  String get dalleore => 'dalle ore';

  @override
  String get terminaInData => 'l\'evento termina in data';

  @override
  String get quantiOspitiEvento =>
      'All\'evento parteciperai da solo o verrai con altre persone ? Ci devi indicare quante persone verranno con te. Il numero massimo di accompagnati sono';

  @override
  String get partecipazioneSingola =>
      'Ti informiamo che questa prenotazione è a partecipazione singola, quindi non sono ammessi accompagnatori.';

  @override
  String get seItuoiConoscenti =>
      'Se i tuoi conoscenti vorranno essere presenti all\'evento dovranno loro stessi prenotare la partecipazione con la stessa modalità.';

  @override
  String get numeroIllimitatoPersone =>
      'Ti informiamo che per l\' evento potrai essere accompagnato/a da un numero illimitato di persone.';

  @override
  String get piudiUnEvento =>
      'Sono presenti in calendario più di un\' evento, digita il numero a sinistra dell\'evento.\nQuesti sono i nostri eventi :';

  @override
  String get evento => 'Evento';

  @override
  String get descrizioneAggiuntiva => 'informazione aggiuntiva';

  @override
  String get noDescrizione =>
      'non é stata aggiunta nessuna ulteriore informazione ';

  @override
  String get eventiConDescrizioni =>
      'Questi sono i nostri eventi con le descrizioni :';

  @override
  String get noPartecipazioni =>
      'Non ci risulta che parteciperai ad eventi con il tuo contatto';

  @override
  String get noAltrePartecipazioni =>
      'Non ci risulta che parteciperai ad altri eventi con il tuo contatto';

  @override
  String get altrePartecipazioni =>
      'Ci risulta che parteciperai ad altri eventi';

  @override
  String get controllaModificheEvento =>
      'In questa sezione troverai le modifiche apportate all\'evento nel corso dei giorni, ti consigliamo di controllare spesso questa sezione.';

  @override
  String get noModificheEvento =>
      'Al momento non ci sono modifiche per questo evento.';

  @override
  String get modificheSono => 'le modifiche per questo evento sono :';

  @override
  String get menuModificheEvento => '5. 👈 Modifiche all\'evento';

  @override
  String get quindi => 'quindi';

  @override
  String get inseritoNellaLista =>
      'sei stato/a inserito/a nella lista dei partecipanti all\'evento';

  @override
  String get potraiDisdire =>
      'Potrai visualizzare o disdire la tua partecipazione andando nel menù iniziale di questa chat, se vuoi, puoi farlo adesso scrivendo \'P\'. Nel menù iniziale in futuro potrai anche visualizzare eventuali modifiche occorse all\'evento all\' ultimo momento. Grazie';

  @override
  String get eventoGiaPresente =>
      '❎​​ ERRORE❗​  Ci risulta che il tuo contatto é già presente nella lista dei partecipanti per questo evento';

  @override
  String get limiteNomeCaratteri =>
      '😞​ ​Il nome non può essere più piccolo di 4 e più lungo di 20 caratteri. Ritenta di nuovo  ⚠️';

  @override
  String get personeMassimoConsentito =>
      'Il numero massimo di persone consentito che potranno venire con te sono';

  @override
  String get inseritoIlNumero => 'invece hai inserito il numero';

  @override
  String get ritentaADigitare => 'Riprova a digitare!';

  @override
  String get parteciperaiConAltre =>
      'Abbiamo inserito che all\'evento parteciperai insieme a ';

  @override
  String get personeSolo => 'persone';

  @override
  String get personaSolo => 'persona';

  @override
  String get tavoloSolo => 'tavolo';

  @override
  String get tavoliSolo => 'tavoli';

  @override
  String get digitaNumeroDa => 'Digita un numero da 0 a';

  @override
  String get haiSceltoPrive => 'Hai scelto l\'Area Privè, costo';

  @override
  String get informazioniSolo => 'informazioni';

  @override
  String get haiSceltoStandard =>
      'Hai scelto l\'ingresso standard, costo del biglietto';

  @override
  String get nonPrenotatoTavoli => 'non hai prenotato tavoli';

  @override
  String get abbiamoInserito => 'Abbiamo inserito che';

  @override
  String get haiPrenotato => 'hai prenotato';

  @override
  String get costoPerTavolo => 'il costo per ogni tavolo è di';

  @override
  String get informatoAccompagnato =>
      'e ci hai informato che sarai accompagnato da';

  @override
  String get nostroEvento => 'il nostro evento';

  @override
  String get adessoDigitaNome =>
      '​​Adesso, per concludere l\' agendamento della tua partecipazione al nostro evento digita il tuo nome';

  @override
  String get eventiDisponibili => 'Gli eventi disponibili sono';

  @override
  String get tuaPartecipazione => 'la tua partecipazione';

  @override
  String get tuePartecipazioni => 'Le tue partecipazioni';

  @override
  String get perCancellare => 'Per cancellare';

  @override
  String get scrivereIlNumero => 'devi scrivere il numero accanto all\' evento';

  @override
  String get parteciperaiEvento => 'parteciperai all\' evento';

  @override
  String get cancellarePartecipazione =>
      'per cancellare la tua partecipazione all\' evento';

  @override
  String get stataCancellataPartecipazione =>
      'è stata cancellata la tua partecipazione all\'evento';

  @override
  String get partecipazioniAiNostriEventi =>
      'Le partecipazioni ai nostri eventi con il tuo contatto sono';

  @override
  String get mostraCodiceUtente =>
      'IMPORTANTE❗​​ mostra questo codice all\' entrata dell\' evento';

  @override
  String get ore => 'ore';

  @override
  String get problemaNonPrevisto =>
      'C\'é stato un problema non previsto, sei uscito dalla chat con il bot. Se vuoi rientrare riscrivici in questa chat. Se il problema persiste cortesemente contattaci via email : autoreservebot@gmail.com, per descriverci il problema. Grazie';

  @override
  String get errore =>
      'Hai inserito un dato non valido 😔 rivedi le opzioni precedenti e riprova a digitare​ 👍​';

  @override
  String get primoMessaggioEventi =>
      'Per partecipare all\' evento in programma digita la seguente parola  ➡️      bot   👈';

  @override
  String get primoMessaggio =>
      'Per prenotare il tuo appuntamento digita la parola ➡️​   bot  👈';

  @override
  String get cheCategoria => 'Quale categoria scegli  : \n\n';

  @override
  String get primoMenu =>
      '\n1. 👈 Prenotare un appuntamento\n2. 👈Consultare le tue prenotazioni\n3. 👈Cancellare un tuo appuntamento \n\n';

  @override
  String get primoMenuEvento =>
      '\n1. 👈 Partecipa all\'evento\n2. 👈 Vedi la tua partecipazione \n3. 👈 Cancella la tua partecipazione\n';

  @override
  String get descrizioneEvento => '4. 👈 Descrizione dell\' evento';

  @override
  String get digitaScelta =>
      'Digita il numero a sinistra, accanto alla tua scelta:\n';

  @override
  String get dammiNome =>
      'Ti riconfermiamo che l\'appuntamento è stato correttamente agendato, pui visualizzare tutti i tuoi appuntamenti nel menù iniziale in : Consultare le tue Prenotazioni.\n Grazie per averci contattato.';

  @override
  String get menuIniziale => 'P. ⬅️ Menu iniziale\n';

  @override
  String get esciDallaChat => 'Z. ⬅️ Esci dalla chat ❌\n';

  @override
  String get esciDallaChatEvento => '\n\nZ. ​​​​⬅️ Esci dalla chat ❌\n';

  @override
  String get piuDate => '\nX. 👈 altre date libere.';

  @override
  String get tornaIndietro => 'A. ⬅️ Torna indietro\n';

  @override
  String get nessunaCita =>
      'Non ci sono prenotazioni o appuntamenti registrati con il tuo numero di telefono. \n\n';

  @override
  String agendamento(
    String specialita,
    String dataScelta,
    String orarioScelto,
    String nomeAppuntamento,
  ) {
    return '​✅​  ​Abbiamo agendato l\'appuntamento $specialita per $dataScelta alle ore $orarioScelto a nome di $nomeAppuntamento. Grazie per averci contattato.\n\n';
  }

  @override
  String get giaPrenotato =>
      'Ci dispiace, proprio in questo momento è stato prenotato da un\'altro utente l\'orario da te scelto, ti invitiamo a scegliere un\'altro orario, grazie.';

  @override
  String get digitaNumeroperDate =>
      'Per un appuntamento digita il numero accanto a una delle date, per la categoria : ';

  @override
  String digitiNumeroPerOrari(String dataScelta) {
    return 'Per agendare un appuntamento per $dataScelta, digita il numero accanto a uno degli orari :\n\n';
  }

  @override
  String get saluto =>
      'Sei uscito dalla chat. Grazie per aver contattato il servizio, a presto';

  @override
  String get digitaDa1A => 'Devi digitare un numero da 1 a ';

  @override
  String get senzaLettere => 'senza inserire lettere';

  @override
  String digitaPerFascieOrarie(String specialita, String dataScelta) {
    return 'Per agendare un appuntamento $specialita per $dataScelta, digita il numero accanto a una delle fasce orarie : \n\n';
  }

  @override
  String orariTuttiPrenotati(String dataScelta) {
    return 'Purtroppo per la data $dataScelta, non ci sono orari disponibili, sono stati già prenotati tutti gli orari.\n';
  }

  @override
  String digitaNomeCita(
    String specialita,
    String dataScelta,
    String orarioScelto,
  ) {
    return 'Per confermare la prenotazione devi indicare il nome della persona a cui è riferito l\'appuntamento $specialita per $dataScelta alle ore $orarioScelto. Quindi digita il nome, grazie \n\n';
  }

  @override
  String get dalle => 'dalle';

  @override
  String get alle => 'alle';

  @override
  String get aNomeDi => 'a nome di';

  @override
  String get per => 'per';

  @override
  String get alleOre => 'alle ore';

  @override
  String get perCancellareCita => 'per cancellare il tuo appuntamento';

  @override
  String get digita => 'digita';

  @override
  String get eStatoCancellatoCita =>
      'E\' stato cancellato l\'appuntamento : \n';

  @override
  String get linea => '​➖​​➖​​➖​​➖​​➖​​➖​​➖​';

  @override
  String get citasRimasti => 'Gli appuntamenti riferiti al tuo contatto sono :';

  @override
  String get noCitas =>
      '\nNon ci sono appuntamenti registrati con il tuo contatto\n';

  @override
  String get comment_pdfFile => '--- STRINGHE DELLA UI ---';

  @override
  String get fileName => 'Appuntamenti';

  @override
  String get tituloPdf => 'PRENOTAZIONI APPUNTAMENTI';

  @override
  String get subtituloPdf => 'Documento generato il: ';

  @override
  String get testoNomeHeaderPdf => 'Nome';

  @override
  String get testoDataHeaderPdf => 'Data';

  @override
  String get testoOraHeaderPdf => 'Ora';

  @override
  String get testoFinalPage => 'Conservare questo documento.';

  @override
  String get testoTerminiCondizioni => 'Termini e Condizioni';

  @override
  String get testoAcettareTermini =>
      'Per utilizzare l\'app Reserve Bot, devi leggere e accettare la Privacy policy e i Termini e condizioni.';

  @override
  String get testoBottonNascondiTesto => 'Nascondi il testo';

  @override
  String get testoBottonLeggiTutto => 'Leggi tutto';

  @override
  String get testoHoLettoEaccettoTermini =>
      'Ho letto e accetto la \'Privacy Policy\' e i termini e le condizioni';

  @override
  String get testoBottoneRiffiutaEsci => 'Rifiuta ed esci';

  @override
  String get testoBottoneAccetta => 'ACCETTA';
}
