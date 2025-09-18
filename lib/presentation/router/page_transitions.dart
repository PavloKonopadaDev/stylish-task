import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PageTransitions {
  static Page<T> noTransitionPage<T extends Object?>({
    required Widget child,
    required String name,
    LocalKey? key,
  }) {
    return NoTransitionPage<T>(key: key ?? ValueKey(name), child: child);
  }

  static Page<T> slideRightPage<T extends Object?>({
    required Widget child,
    required String name,
    Duration? duration,
    LocalKey? key,
  }) {
    return CustomTransitionPage<T>(
      key: key ?? ValueKey(name),
      child: child,
      name: name,
      transitionDuration: duration ?? const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        final offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }

  static Page<T> slideUpPage<T extends Object?>({
    required Widget child,
    required String name,
    Object? extra,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    return CustomTransitionPage<T>(
      child: child,
      name: name,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: duration,
    );
  }

  static Page<T> slideLeftPage<T extends Object?>({
    required Widget child,
    required String name,
    Duration? duration,
    LocalKey? key,
  }) {
    return CustomTransitionPage<T>(
      key: key ?? ValueKey(name),
      child: child,
      name: name,
      transitionDuration: duration ?? const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(-1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        final offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }
}
