
import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

// الزر الأساسي في التطبيق
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.height,
    required this.width,
    required this.onPressed,
    this.icon,
    this._backgroundColor = AppColors.purpleColor,
    this._disabledBackgroundColor = AppColors.disabledPurple,
    this._disabledForegroundColor = Colors.white,
    this._foregroundColor = Colors.white,
    this.borderSide = BorderSide.none,
    this.pulse = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double width;
  final double height;
  final bool pulse;
  final BorderSide? borderSide;

  final Color _foregroundColor;
  final Color _backgroundColor;
  final Color _disabledBackgroundColor;
  final Color _disabledForegroundColor;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  bool get _shouldPulse => widget.pulse && widget.onPressed != null;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    if (_shouldPulse) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant AppButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (_shouldPulse && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!_shouldPulse && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: FilledButton(
          onPressed: widget.onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: widget._backgroundColor,
            disabledBackgroundColor: widget._disabledBackgroundColor,
            disabledForegroundColor: widget._disabledForegroundColor,
            side: widget.borderSide,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 20),
                const SizedBox(width: 8),
              ],
              TextsView(
                text: widget.label,
                fontSize: 15,
                fontColor: widget._foregroundColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
