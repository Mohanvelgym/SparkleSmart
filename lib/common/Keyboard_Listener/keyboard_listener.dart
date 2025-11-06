import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final keyboardVisibilityProvider = StateProvider<bool>((ref) => false);

class KeyboardVisibilityListener extends ConsumerStatefulWidget {
  final Widget child;

  const KeyboardVisibilityListener({super.key, required this.child});

  @override
  ConsumerState<KeyboardVisibilityListener> createState() =>
      _KeyboardVisibilityListenerState();
}

class _KeyboardVisibilityListenerState
    extends ConsumerState<KeyboardVisibilityListener> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Check initial keyboard visibility in case the widget starts with the keyboard open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isVisible = View.of(context).viewInsets.bottom > 0;
      ref.read(keyboardVisibilityProvider.notifier).state = isVisible;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final bottomInset = View.of(context).viewInsets.bottom;
    final isVisible = bottomInset > 0.0;
    ref.read(keyboardVisibilityProvider.notifier).state = isVisible;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
