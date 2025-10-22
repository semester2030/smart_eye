import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/report_entity.dart';
import '../../domain/usecases/generate_report_usecase.dart';

// Events
abstract class ReportEvent extends Equatable {
  const ReportEvent();

  @override
  List<Object> get props => [];
}

class GenerateReport extends ReportEvent {
  final String type;
  final DateTime startDate;
  final DateTime endDate;

  const GenerateReport({
    required this.type,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [type, startDate, endDate];
}

// States
abstract class ReportState extends Equatable {
  const ReportState();

  @override
  List<Object> get props => [];
}

class ReportInitial extends ReportState {}

class ReportLoading extends ReportState {}

class ReportGenerated extends ReportState {
  final ReportEntity report;

  const ReportGenerated(this.report);

  @override
  List<Object> get props => [report];
}

class ReportError extends ReportState {
  final String message;

  const ReportError(this.message);

  @override
  List<Object> get props => [message];
}

// Bloc
class ReportBloc extends Bloc<ReportEvent, ReportState> {
  final GenerateReportUseCase generateReportUseCase;

  ReportBloc({required this.generateReportUseCase}) : super(ReportInitial()) {
    on<GenerateReport>(_onGenerateReport);
  }

  Future<void> _onGenerateReport(
    GenerateReport event,
    Emitter<ReportState> emit,
  ) async {
    emit(ReportLoading());
    try {
      final result = await generateReportUseCase(
        GenerateReportParams(
          type: event.type,
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      );
      result.fold(
        (failure) => emit(ReportError(failure.message)),
        (report) => emit(ReportGenerated(report)),
      );
    } catch (e) {
      emit(const ReportError('حدث خطأ أثناء إنشاء التقرير'));
    }
  }
} 