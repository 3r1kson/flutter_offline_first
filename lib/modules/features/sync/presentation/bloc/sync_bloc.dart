import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/sync_data.dart';
import 'sync_event.dart';
import 'sync_state.dart';

class SyncBloc extends Bloc<SyncEvent, SyncState> {
  final SyncDataUseCase syncDataUseCase;

  SyncBloc({required this.syncDataUseCase}) : super(const SyncInitial()) {
    on<StartSyncEvent>(_onStartSync);
    on<CheckSyncStatusEvent>(_onCheckSyncStatus);
  }

  Future<void> _onStartSync(StartSyncEvent event, Emitter<SyncState> emit) async {
    emit(const SyncInProgress());
    final result = await syncDataUseCase();
    result.fold(
      (exception) => emit(SyncError(exception.toString())),
      (_) => emit(const SyncSuccess('Sync completed successfully')),
    );
  }

  Future<void> _onCheckSyncStatus(
    CheckSyncStatusEvent event,
    Emitter<SyncState> emit,
  ) async {
    emit(const SyncIdle());
  }
}
