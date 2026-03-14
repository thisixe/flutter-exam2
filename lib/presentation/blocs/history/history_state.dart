import 'package:equatable/equatable.dart';
import '../../../domain/entities/medication.dart';

abstract class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<Medication> medications;
  final List<Medication> filtered;
  final String filterType;

  const HistoryLoaded({
    required this.medications,
    required this.filtered,
    this.filterType = 'all',
  });

  @override
  List<Object?> get props => [medications, filtered, filterType];
}

class HistoryEmpty extends HistoryState {}

class HistoryError extends HistoryState {
  final String message;
  const HistoryError(this.message);

  @override
  List<Object?> get props => [message];
}
