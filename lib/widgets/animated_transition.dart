import 'package:flutter/material.dart';

/// Page transition that matches the recorded style: combined slide + fade + subtle scale.
class RecordedPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  RecordedPageRoute({required this.page})
      : super(
            pageBuilder: (context, animation, secondaryAnimation) => page,
            transitionDuration: const Duration(milliseconds: 700),
            reverseTransitionDuration: const Duration(milliseconds: 600),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              final curved = CurvedAnimation(
                  parent: animation, curve: Curves.easeOutCubic);
              return FadeTransition(
                opacity: curved,
                child: SlideTransition(
                  position: Tween<Offset>(
                          begin: const Offset(0.12, 0.0), end: Offset.zero)
                      .animate(CurvedAnimation(
                          parent: animation, curve: Curves.easeOut)),
                  child: ScaleTransition(
                    scale:
                        Tween<double>(begin: 0.996, end: 1.0).animate(curved),
                    child: child,
                  ),
                ),
              );
            });
}
