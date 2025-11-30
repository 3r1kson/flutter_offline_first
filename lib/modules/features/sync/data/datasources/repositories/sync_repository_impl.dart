import 'package:dartz/dartz.dart';
import 'package:flutter_offline_first/modules/features/sync/data/datasources/sync_datasource.dart';
import 'package:flutter_offline_first/modules/features/sync/domain/usecases/repositories/sync_repository.dart';

class SyncRepositoryImpl implements SyncRepository {
  final SyncDataSource dataSource;

  SyncRepositoryImpl(this.dataSource);

  @override
  Future<Either<Exception, void>> syncData() async {
    try {
      await dataSource.syncData();
      return const Right(null);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
