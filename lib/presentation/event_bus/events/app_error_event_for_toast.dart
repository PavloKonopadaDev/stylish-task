import 'package:stylish_task/presentation/event_bus/event_bus.dart';

class AppErrorEventForToast extends Event {
  const AppErrorEventForToast({
    this.message,
    this.tempMessage,
    this.isSuccess = false,
  });

  final String? message;
  final String? tempMessage;
  final bool isSuccess;
}
