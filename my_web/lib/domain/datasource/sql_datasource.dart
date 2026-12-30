




// LIVELLO DOMAIN — astrazione dei metodi del DataSource.
// Progetto WEB: il database è IndexedDB del browser (vedi DatasourceImpl).
//
// Tabelle e chiavi:
//   Eventi              chiave: idUnivoco
//   PartecipantiEventi  chiave: idUtente   indice: idEvento

abstract class DataSource {
  // Tutte le righe di una tabella.
  Future<List<Map<String, dynamic>>> leggiTabella({required String tableName});

  // Una riga cercata per chiave; null se non esiste.
  Future<Map<String, dynamic>?> leggiRiga({required String tableName, required Object chiave});

  // Le righe che hanno [valore] nell'indice [indice].
  Future<List<Map<String, dynamic>>> leggiPerIndice({
    required String tableName,
    required String indice,
    required Object valore,
  });

  // Inserisce la riga; se la chiave esiste già, la sostituisce per intero.
  Future<bool> scriviTabella({required String tableName, required Map<String, dynamic> data});

  // Cambia solo i campi in [data] della riga con chiave [chiave].
  Future<bool> modificaTabella({
    required String tableName,
    required Object chiave,
    required Map<String, dynamic> data,
  });

  // Cancella la riga con chiave [chiave].
  Future<bool> cancellaRiga({
    required String tableName,
     required Object chiave
     });
}


