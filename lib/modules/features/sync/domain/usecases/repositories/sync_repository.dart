import 'package:dartz/dartz.dart';

abstract class SyncRepository {
  Future<Either<Exception, void>> syncData();
}
