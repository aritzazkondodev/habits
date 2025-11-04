import 'package:habits/domain/datasources/local_storage_datasource.dart';
import 'package:habits/domain/repositories/local_storage_repository.dart';

class LocalStorageRepositoryImplementation extends LocalStorageRepository {
  final LocalStorageDatasource datasource;

  LocalStorageRepositoryImplementation(this.datasource);
}
