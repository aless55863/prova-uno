

// LIVELLO INFRASTRUCTURE — DatasourceImpl (progetto WEB).
// Parla direttamente con il database: IndexedDB del browser, al posto di sqflite.
// Nessun pacchetto esterno: usa dart:js_interop, che fa parte di Dart.
//
//   Database IndexedDB "reservebot"
//   ├── Eventi              chiave: idUnivoco
//   └── PartecipantiEventi  chiave: idUtente   indice: idEvento
//
// Le tabelle si creano da sole alla prima apertura (onupgradeneeded): on_creates.dart non serve.
// Ogni riga è la stessa mappa che l'app salva in SQLite (toMap / fromMap dei modelli).
// IndexedDB non ha colonne fisse: una colonna nuova in futuro non richiede migrazioni.
//
// Ogni metodo contiene il try/catch:
//   letture   → in caso di errore restituiscono [] oppure null
//   scritture → true se riuscite, false se no

import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/foundation.dart';

import '../../../domain/datasource/sql_datasource.dart';

class DatasourceImpl extends DataSource {
  DatasourceImpl._internal();

  static final DatasourceImpl instance = DatasourceImpl._internal();

  static const _nomeDb = 'reservebot';
  static const _versione = 1; // aumentala solo se aggiungi una tabella o un indice

  Future<_IDBDatabase>? _db; // il database si apre una volta sola, al primo utilizzo

  // ───────────────────────── Lettura ─────────────────────────

  @override
  Future<List<Map<String, dynamic>>> leggiTabella({required String tableName}) async {
    try {
      final db = await _apri();
      final r = db.transaction(tableName.toJS, 'readonly').objectStore(tableName).getAll();
      return _comeLista(await _attendi(r));
    } catch (e) {
      debugPrint('DatasourceImpl.leggiTabella($tableName): $e');
      return [];
    }
  }

  @override
  Future<Map<String, dynamic>?> leggiRiga({required String tableName, required Object chiave}) async {
    try {
      final db = await _apri();
      final r = db.transaction(tableName.toJS, 'readonly').objectStore(tableName).leggi(chiave.jsify()!);
      final valore = await _attendi(r);
      return valore == null ? null : _comeMappa(valore.dartify());
    } catch (e) {
      debugPrint('DatasourceImpl.leggiRiga($tableName, $chiave): $e');
      return null;
    }
  }

  @override
  Future<List<Map<String, dynamic>>> leggiPerIndice({
    required String tableName,
    required String indice,
    required Object valore,
  }) async {
    try {
      final db = await _apri();
      final r = db
          .transaction(tableName.toJS, 'readonly')
          .objectStore(tableName)
          .index(indice)
          .getAll(valore.jsify()!);
      return _comeLista(await _attendi(r));
    } catch (e) {
      debugPrint('DatasourceImpl.leggiPerIndice($tableName, $indice): $e');
      return [];
    }
  }

  // ───────────────────────── Scrittura ─────────────────────────

  // La riga deve contenere la chiave (idUnivoco oppure idUtente).
  @override
  Future<bool> scriviTabella({required String tableName, required Map<String, dynamic> data}) async {
    try {
      final db = await _apri();
      final t = db.transaction(tableName.toJS, 'readwrite');
      t.objectStore(tableName).put(data.jsify()!);
      await _fineTransazione(t);
      return true;
    } catch (e) {
      debugPrint('DatasourceImpl.scriviTabella($tableName): $e');
      return false;
    }
  }

  // Restituisce false se la riga non esiste o se la scrittura fallisce.
  @override
  Future<bool> modificaTabella({
    required String tableName,
    required Object chiave,
    required Map<String, dynamic> data,
  }) async {
    try {
      final db = await _apri();
      final t = db.transaction(tableName.toJS, 'readwrite');
      final store = t.objectStore(tableName);
      final r = store.leggi(chiave.jsify()!);
      var trovata = false;
      // Lettura e scrittura nella stessa transazione, senza attese in mezzo:
      // due modifiche contemporanee non si sovrascrivono a vicenda.
      r.onsuccess = ((JSAny _) {
        final attuale = r.result;
        if (attuale == null) return;
        trovata = true;
        store.put({..._comeMappa(attuale.dartify()), ...data}.jsify()!);
      }).toJS;
      await _fineTransazione(t);
      return trovata;
    } catch (e) {
      debugPrint('DatasourceImpl.modificaTabella($tableName, $chiave): $e');
      return false;
    }
  }

  // Se la riga non esiste, restituisce comunque true.
  @override
  Future<bool> cancellaRiga({required String tableName, required Object chiave}) async {
    try {
      final db = await _apri();
      final t = db.transaction(tableName.toJS, 'readwrite');
      t.objectStore(tableName).cancella(chiave.jsify()!);
      await _fineTransazione(t);
      return true;
    } catch (e) {
      debugPrint('DatasourceImpl.cancellaRiga($tableName, $chiave): $e');
      return false;
    }
  }

  // ───────────────────────── Interni ─────────────────────────

  Future<_IDBDatabase> _apri() async {
    try {
      return await (_db ??= _apriDatabase());
    } catch (_) {
      _db = null; // apertura fallita: il prossimo tentativo riprova da capo
      rethrow;
    }
  }

  Future<_IDBDatabase> _apriDatabase() {
    final completato = Completer<_IDBDatabase>();
    final r = _indexedDB.open(_nomeDb, _versione);

    // Prima apertura (o versione nuova): crea le tabelle e l'indice.
    r.onupgradeneeded = ((JSAny _) {
      final db = r.result! as _IDBDatabase;
      if (!db.objectStoreNames.contains('Eventi')) {
        db.createObjectStore('Eventi', _OpzioniStore(keyPath: 'idUnivoco'));
      }
      if (!db.objectStoreNames.contains('PartecipantiEventi')) {
        db
            .createObjectStore('PartecipantiEventi', _OpzioniStore(keyPath: 'idUtente'))
            .createIndex('idEvento', 'idEvento');
      }
    }).toJS;

    r.onsuccess = ((JSAny _) => completato.complete(r.result! as _IDBDatabase)).toJS;
    r.onerror = ((JSAny _) => completato.completeError(StateError('apertura non riuscita: ${r.error}'))).toJS;
    return completato.future;
  }

  // Aspetta il risultato di una richiesta di lettura.
  Future<JSAny?> _attendi(_IDBRequest r) {
    final completato = Completer<JSAny?>();
    r.onsuccess = ((JSAny _) => completato.complete(r.result)).toJS;
    r.onerror = ((JSAny _) => completato.completeError(StateError('${r.error}'))).toJS;
    return completato.future;
  }

  // Aspetta che una scrittura sia salvata davvero.
  Future<void> _fineTransazione(_IDBTransaction t) {
    final completato = Completer<void>();
    t.oncomplete = ((JSAny _) => completato.complete()).toJS;
    t.onerror = ((JSAny _) {
      if (!completato.isCompleted) completato.completeError(StateError('${t.error}'));
    }).toJS;
    t.onabort = ((JSAny _) {
      if (!completato.isCompleted) completato.completeError(StateError('transazione annullata'));
    }).toJS;
    return completato.future;
  }

  List<Map<String, dynamic>> _comeLista(JSAny? valore) {
    final lista = valore.dartify();
    if (lista is! List) return [];
    return lista.map(_comeMappa).toList();
  }

  // Il browser conserva i numeri senza distinguere tra int e double:
  // un numero senza decimali torna int, così i fromMap dei modelli (as int?) funzionano.
  Map<String, dynamic> _comeMappa(Object? valore) {
    final mappa = valore as Map;
    return mappa.map((chiave, v) => MapEntry(
          chiave as String,
          (v is double && v == v.roundToDouble()) ? v.toInt() : v,
        ));
  }
}

// ───────────────────────── Collegamenti a IndexedDB del browser ─────────────────────────

@JS('indexedDB')
external _IDBFactory get _indexedDB;

extension type _IDBFactory._(JSObject _) implements JSObject {
  external _IDBOpenDBRequest open(String nome, int versione);
}

extension type _IDBRequest._(JSObject _) implements JSObject {
  external JSAny? get result;
  external JSAny? get error;
  external set onsuccess(JSFunction? funzione);
  external set onerror(JSFunction? funzione);
}

extension type _IDBOpenDBRequest._(JSObject _) implements _IDBRequest {
  external set onupgradeneeded(JSFunction? funzione);
}

extension type _IDBDatabase._(JSObject _) implements JSObject {
  external _DOMStringList get objectStoreNames;
  external _IDBObjectStore createObjectStore(String nome, _OpzioniStore opzioni);
  external _IDBTransaction transaction(JSAny nomi, String modo);
}

extension type _DOMStringList._(JSObject _) implements JSObject {
  external bool contains(String nome);
}

extension type _OpzioniStore._(JSObject _) implements JSObject {
  external factory _OpzioniStore({String keyPath});
}

extension type _IDBTransaction._(JSObject _) implements JSObject {
  external _IDBObjectStore objectStore(String nome);
  external JSAny? get error;
  external set oncomplete(JSFunction? funzione);
  external set onerror(JSFunction? funzione);
  external set onabort(JSFunction? funzione);
}

extension type _IDBObjectStore._(JSObject _) implements JSObject {
  external _IDBRequest put(JSAny riga);
  @JS('get')
  external _IDBRequest leggi(JSAny chiave);
  external _IDBRequest getAll();
  @JS('delete')
  external _IDBRequest cancella(JSAny chiave);
  external _IDBIndex index(String nome);
  external _IDBIndex createIndex(String nome, String keyPath);
}

extension type _IDBIndex._(JSObject _) implements JSObject {
  external _IDBRequest getAll(JSAny valore);
}


/*

import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:reserve_bot_web/enum_tutti.dart';
import '../../../domain/datasource/sql_datasource.dart';
import 'on_creates.dart';




Future<void> _aggiungiColonna(Database db, String tabella, String colonna, String tipo) async {
  final info = await db.rawQuery('PRAGMA table_info($tabella)');
  final esiste = info.any((r) => r['name'] == colonna);
  if (!esiste) {
    await db.execute('ALTER TABLE $tabella ADD COLUMN $colonna $tipo');
  }
}




//*********************************************************************** */
// Lista delle migrazioni aggiornata con la v4
final _migration = [
  
];





class DatasourceImpl extends DataSource {
  DatasourceImpl._internal();

  static DatasourceImpl? _instance; 

  static Database? _db;

  static Database get _database => _db!;

  static DatasourceImpl get instance {
    
    
    if (_instance == null) {
     
      throw Exception('Base de datos no inicializada');
    }
   
    return _instance!;
  }

  static Future<Database> initDB() async {
    
    var databasesPath = await getDatabasesPath(); 

    String path = join(databasesPath, 'agenda.db');

    final database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        
        try {
          final batch = db.batch();
          oncreates(batch);

         await batch.commit();

        } catch (e) {
          debugPrint('errore nella costruzione delle tabelle in onCreate:  $e'); 
           rethrow; // senza questo la versione sale comunque a 6
        }
        
      },

   onUpgrade: (db, oldVersion, newVersion) async {
    print('⚙️ SQLite: Esecuzione ON_UPGRADE (Da V$oldVersion a V$newVersion)');
  try {
   if(_migration.isNotEmpty){
  for (int i = oldVersion - 1; i < newVersion - 1; i++) {
     await _migration[i](db);

  }
  }
    } catch (e) {
          debugPrint('Errore per la creazione tabelle in onUpgrade:  $e'); 
           rethrow; // senza questo la versione sale comunque a 6
        }
}
  

    );
    _db = database;
    _instance = DatasourceImpl._internal(); 
   
    return database;
  }


  
 
//******************************************************************* */
   
   
@override
Future<void> salvaDatiDb({
  required String tableName,
  required List<Map<String, dynamic>> dataList,
  ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace
}) async {
  final db = _db; 
  if (db == null) return;

  await db.transaction((txn) async {
    
   if(tableName != "PartecipantiEventi"){
       await txn.delete(tableName);
    }
   

    final batch = txn.batch();
    
    for (var row in dataList) {
      batch.insert(
        tableName,
        row,
        conflictAlgorithm: conflictAlgorithm
        );
    }

    await batch.commit(noResult: true);
  });
}

  //************************************************ */
  @override
  Future<void> deleteDatiAndSocialDb({required String tableNegozio, required CartaEventi eventi})async{
    

    print("tabbella = $tableNegozio       eventi = $eventi");
    final db = _db;
  if (db == null) return;

  await db.transaction((txn) async {

     if(eventi == CartaEventi.siEventi){
        await txn.delete('Eventi');
        await txn.delete('PartecipantiEventi');
     }else{
 
     }
   
  });
  }


  //***************************************************** */
   @override
  Future<List<Map<String, Object?>>> queryDatasource(
      {required String tableName,
      bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset, 
      
      
      
      }) async {
        
        List<Map<String, Object?>> data = [];
        try {      
         data = await _database.query(
        tableName,
        distinct: distinct,
        columns: columns,
        where: where,
        whereArgs: whereArgs,
        groupBy: groupBy,
        having: having,
        orderBy: orderBy,
        limit: limit,
        offset: offset,
      );        
           
        } catch (e) {
          log('$e');          
        }
     return data;
  }


//******************************************************** */
  @override
  Future<int> insertDatasource(
      {required String tableName,
      required Map<String, dynamic> newRecord,
      ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace}) async {
  int torna = 0; 
      try{
     torna = await _database.insert(
      tableName, 
      newRecord,
      conflictAlgorithm: conflictAlgorithm,
      );
      } catch (e){
        log('$e'); 
      }
   return torna;
  }

//************************************************************* */
 
  @override
  Future<int> updateDatasource(
      {required String tableName,
      required Map<String, dynamic> newRecord,
      String? where ,
      List? whereArgs,
      ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace}) async {
    int torna = 0;
      try {
       

         torna = await _database.update(
        tableName, 
        newRecord,  
        where: where, 
        whereArgs: whereArgs,
        conflictAlgorithm: conflictAlgorithm);
      } catch (e){
        log('$e');
      }
   return torna;
  }

  

 //******************************************************************** */

@override
  Future<int> deleteDatasource({
    required String tableName,
     String? where,
     List? whereArgs
      })async{
        int torna = 0;
        try{
      if(where != null){
 torna = await _database.delete(
        tableName,
         where: where,
         whereArgs: whereArgs,         
        );
   
       }else{
   torna = await _database.delete(tableName);
       }
        }catch (e){
          log('e');
        }
     
     return torna;
  }
  


  

}
*/
     


  