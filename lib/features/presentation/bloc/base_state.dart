abstract class BaseState<K> {
  const BaseState();
}

class APILoadingState<K> extends BaseState<K> {}

class ConnectionFailureState<K> extends BaseState<K> {
  final String error;
  const ConnectionFailureState({required this.error});
}

class ServerFailureState<K> extends BaseState<K> {
  final String error;
  const ServerFailureState({required this.error});
}