

// LIVELLO DOMAIN — astrazione dei metodi del Repository.
// I Cubit chiamano questi metodi; RepositoryImpl li passa a DatasourceImpl.
// Progetto WEB: stessi metodi del DataSource (IndexedDB).

abstract class Repository {
  Future<List<Map<String, dynamic>>> leggiTabella({required String tableName});

  Future<Map<String, dynamic>?> leggiRiga({required String tableName, required Object chiave});

  Future<List<Map<String, dynamic>>> leggiPerIndice({
    required String tableName,
    required String indice,
    required Object valore,
  });

  Future<bool> scriviTabella({required String tableName, required Map<String, dynamic> data});

  Future<bool> modificaTabella({
    required String tableName,
    required Object chiave,
    required Map<String, dynamic> data,
  });

  Future<bool> cancellaRiga({required String tableName, required Object chiave});
}

