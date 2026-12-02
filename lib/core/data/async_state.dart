/// A small, dependency-free representation of an asynchronous value.
///
/// Screens use this instead of a handful of unrelated booleans so that
/// loading, success, empty and failure states are explicit and exhaustive.
/// It works equally well with in-memory mock repositories and with a real
/// network repository added later; no UI code needs to change then.
final class AsyncState<T> {
  const AsyncState._({
    required this.status,
    this.data,
    this.error,
    this.stackTrace,
  });

  factory AsyncState.idle() => const AsyncState._(status: AsyncStatus.idle);

  factory AsyncState.loading({T? data}) =>
      AsyncState._(status: AsyncStatus.loading, data: data);

  factory AsyncState.success(T data) =>
      AsyncState._(status: AsyncStatus.success, data: data);

  factory AsyncState.failure(Object error, {T? data, StackTrace? stackTrace}) =>
      AsyncState._(
        status: AsyncStatus.failure,
        data: data,
        error: error,
        stackTrace: stackTrace,
      );

  final AsyncStatus status;
  final T? data;
  final Object? error;
  final StackTrace? stackTrace;

  bool get isIdle => status == AsyncStatus.idle;
  bool get isLoading => status == AsyncStatus.loading;
  bool get hasData => status == AsyncStatus.success;
  bool get hasError => status == AsyncStatus.failure;

  /// Exhaustive fold. Callers must handle every state explicitly.
  R when<R>({
    required R Function() idle,
    required R Function(T? data) loading,
    required R Function(T data) success,
    required R Function(Object error, T? data) failure,
  }) {
    switch (status) {
      case AsyncStatus.idle:
        return idle();
      case AsyncStatus.loading:
        return loading(data);
      case AsyncStatus.success:
        return success(data as T);
      case AsyncStatus.failure:
        return failure(error!, data);
    }
  }

  /// Non-exhaustive fold for callers that only care about some states.
  R? maybeWhen<R>({
    R Function()? idle,
    R Function(T? data)? loading,
    R Function(T data)? success,
    R Function(Object error, T? data)? failure,
    required R orElse,
  }) {
    switch (status) {
      case AsyncStatus.idle:
        return idle?.call() ?? orElse;
      case AsyncStatus.loading:
        return loading?.call(data) ?? orElse;
      case AsyncStatus.success:
        return success?.call(data as T) ?? orElse;
      case AsyncStatus.failure:
        return failure?.call(error!, data) ?? orElse;
    }
  }

  /// Transforms successful data while preserving every other state.
  AsyncState<R> map<R>(R Function(T data) transform) => when(
    idle: AsyncState<R>.idle,
    loading: (_) => AsyncState<R>.loading(),
    success: (value) => AsyncState<R>.success(transform(value)),
    failure: (error, _) => AsyncState<R>.failure(error),
  );

  @override
  bool operator ==(Object other) =>
      other is AsyncState<T> &&
      other.status == status &&
      other.data == data &&
      other.error == error;

  @override
  int get hashCode => Object.hash(status, data, error);
}

enum AsyncStatus { idle, loading, success, failure }
