


// LIVELLO INFRASTRUCTURE — RepositoryImpl (progetto WEB).
// Centralino tra i Cubit e DatasourceImpl: i Cubit chiamano questi metodi,
// che passano la richiesta a DatasourceImpl tramite la proprietà _database.

import 'package:reserve_bot_web/infrastructure/implementation/datasource_impl/sql_datasource_impl.dart';

import '../../../domain/datasource/sql_datasource.dart';
import '../../../domain/repository/sql_metodos_repository.dart';

class RepositoryImpl extends Repository {
  RepositoryImpl._internal(this._database);

  static final RepositoryImpl instance = RepositoryImpl._internal(DatasourceImpl.instance);

  final DataSource _database;

  @override
  Future<List<Map<String, dynamic>>> leggiTabella({required String tableName}) =>
      _database.leggiTabella(tableName: tableName);

  @override
  Future<Map<String, dynamic>?> leggiRiga({required String tableName, required Object chiave}) =>
      _database.leggiRiga(tableName: tableName, chiave: chiave);

  @override
  Future<List<Map<String, dynamic>>> leggiPerIndice({
    required String tableName,
    required String indice,
    required Object valore,
  }) =>
      _database.leggiPerIndice(tableName: tableName, indice: indice, valore: valore);

  @override
  Future<bool> scriviTabella({required String tableName, required Map<String, dynamic> data}) =>
      _database.scriviTabella(tableName: tableName, data: data);

  @override
  Future<bool> modificaTabella({
    required String tableName,
    required Object chiave,
    required Map<String, dynamic> data,
  }) =>
      _database.modificaTabella(tableName: tableName, chiave: chiave, data: data);

  @override
  Future<bool> cancellaRiga({required String tableName, required Object chiave}) =>
      _database.cancellaRiga(tableName: tableName, chiave: chiave);
}



