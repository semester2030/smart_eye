import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';

part 'network_event.dart';
part 'network_state.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final Connectivity connectivity;
  StreamSubscription? connectivityStreamSubscription;

  NetworkBloc({required this.connectivity}) : super(const NetworkInitial()) {
    on<NetworkObserveEvent>(_observe);
    on<NetworkNotifyEvent>(_notifyStatus);
  }

  void _observe(NetworkObserveEvent event, Emitter<NetworkState> emit) {
    connectivityStreamSubscription = connectivity.onConnectivityChanged.listen(
      (connectivityResult) {
        add(NetworkNotifyEvent(connectivityResult));
      },
    );
  }

  void _notifyStatus(NetworkNotifyEvent event, Emitter<NetworkState> emit) {
    if (event.result == ConnectivityResult.none) {
      emit(const NetworkDisconnected());
    } else {
      emit(const NetworkConnected());
    }
  }

  @override
  Future<void> close() {
    connectivityStreamSubscription?.cancel();
    return super.close();
  }
} 