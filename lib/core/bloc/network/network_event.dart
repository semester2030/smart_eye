part of 'network_bloc.dart';

abstract class NetworkEvent extends Equatable {
  const NetworkEvent();

  @override
  List<Object?> get props => [];
}

class NetworkObserveEvent extends NetworkEvent {
  const NetworkObserveEvent();
}

class NetworkNotifyEvent extends NetworkEvent {
  final ConnectivityResult result;

  const NetworkNotifyEvent(this.result);

  @override
  List<Object?> get props => [result];
} 