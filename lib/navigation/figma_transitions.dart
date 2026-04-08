import 'package:flutter/material.dart';

/// Chuyển cảnh gần với prototype Figma: splash fade, màn trong stack trượt phải.
abstract final class FigmaTransitions {
  static const Duration _slideMs = Duration(milliseconds: 340);
  static const Duration _fadeMs = Duration(milliseconds: 520);

  static Route<T> fadeThrough<T extends Object?>(Widget page) {
    return PageRouteBuilder<T>(
      transitionDuration: _fadeMs,
      reverseTransitionDuration: _fadeMs,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic),
          child: child,
        );
      },
    );
  }

  static Route<T> slideFromRight<T extends Object?>(Widget page) {
    return PageRouteBuilder<T>(
      transitionDuration: _slideMs,
      reverseTransitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        final slide = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(curved);
        return FadeTransition(
          opacity: Tween<double>(begin: 0, end: 1).animate(curved),
          child: SlideTransition(position: slide, child: child),
        );
      },
    );
  }
}

extension FigmaNavigation on BuildContext {
  Future<T?> pushFigma<T extends Object?>(Widget page) {
    return Navigator.of(this).push<T>(FigmaTransitions.slideFromRight<T>(page));
  }

  void pushReplacementFigma<T extends Object?>(Widget page) {
    Navigator.of(this).pushReplacement<void, void>(FigmaTransitions.slideFromRight<T>(page));
  }
}
