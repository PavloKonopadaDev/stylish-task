import 'dart:async';
import 'package:flutter/material.dart';

mixin StateMixin<T extends StatefulWidget> on State<T> {
  final List<StreamSubscription> _subscriptions = [];
  final List<ValueNotifier> _notifiers = [];
  bool disposed = false;

  void autoDispose(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  void notifierAutoDispose(ValueNotifier notifier) {
    _notifiers.add(notifier);
  }

  @override
  void setState(VoidCallback fn) {
    if (disposed) return;
    super.setState(fn);
  }

  @override
  void dispose() {
    disposed = true;

    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();

    for (final notifier in _notifiers) {
      notifier.dispose();
    }
    _notifiers.clear();

    super.dispose();
  }
}
