import 'package:dartz/dartz.dart';
import 'package:flutter_offline_first/modules/features/sync/domain/usecases/repositories/sync_repository.dart';

class SyncDataUseCase {
  final SyncRepository repository;

  SyncDataUseCase(this.repository);

  Future<Either<Exception, void>> call() {
    return repository.syncData();
  }
}
