import 'package:flutter/widgets.dart';

/// Minimal contract every data source implements.
///
/// Screens depend on this interface, never on a concrete network client or on
/// a `static const` list. A future HTTP-backed implementation can be dropped
/// into [RepositoryScope] without touching a single widget.
abstract interface class Repository<T> {
  Future<List<T>> readAll();
  Future<T?> read(String id);
  Future<void> save(T item);
  Future<void> remove(String id);
}

/// Convenience contract for the immutable models used by Guras EMS.
abstract interface class Identified {
  String get id;
}

/// Deterministic, in-memory repository for the bundled demonstration data.
///
/// It deliberately mimics asynchronous I/O (including latency) so loading and
/// error UI paths are exercised before a backend exists.
final class InMemoryRepository<T extends Identified> implements Repository<T> {
  InMemoryRepository(Iterable<T> items, {this.latency = Duration.zero})
    : _items = {for (final item in items) item.id: item};

  final Map<String, T> _items;
  final Duration latency;

  @override
  Future<List<T>> readAll() async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    return List<T>.unmodifiable(_items.values);
  }

  @override
  Future<T?> read(String id) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    return _items[id];
  }

  @override
  Future<void> save(T item) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    _items[item.id] = item;
  }

  @override
  Future<void> remove(String id) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    _items.remove(id);
  }
}

/// A repository that always fails. Useful for exercising error states and for
/// modules whose school service is not connected yet.
final class UnavailableRepository<T> implements Repository<T> {
  const UnavailableRepository(this.message);

  final String message;

  @override
  Future<List<T>> readAll() => Future<List<T>>.error(StateError(message));
  @override
  Future<T?> read(String id) => Future<T?>.error(StateError(message));
  @override
  Future<void> save(T item) => Future<void>.error(StateError(message));
  @override
  Future<void> remove(String id) => Future<void>.error(StateError(message));
}

/// Makes a repository available to a subtree without global mutable state.
final class RepositoryScope extends InheritedWidget {
  const RepositoryScope({
    super.key,
    required this.repository,
    required super.child,
  });

  final Repository repository;

  static Repository<T>? maybeOf<T>(BuildContext context) {
    final widget = context
        .dependOnInheritedWidgetOfExactType<RepositoryScope>();
    return widget?.repository as Repository<T>?;
  }

  static Repository<T> of<T>(BuildContext context) {
    final repository = maybeOf<T>(context);
    assert(repository != null, 'No Repository<$T> provided above this widget.');
    return repository!;
  }

  @override
  bool updateShouldNotify(RepositoryScope oldWidget) =>
      oldWidget.repository != repository;
}
