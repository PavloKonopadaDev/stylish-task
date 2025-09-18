import 'dart:async';

class EventBus {
  factory EventBus() => _instance;

  EventBus._();

  final _streamController = StreamController<Event>.broadcast();

  StreamController<Event> get streamController => _streamController;

  static final _instance = EventBus._();

  Stream<T> on<T extends Event>() {
    if (T == dynamic) {
      return streamController.stream as Stream<T>;
    }
    return streamController.stream.where((event) => event is T).cast<T>();
  }

  void fire(Event event) {
    streamController.add(event);
  }

  void destroy() => _streamController.close();
}

abstract class Event {
  const Event();
}
