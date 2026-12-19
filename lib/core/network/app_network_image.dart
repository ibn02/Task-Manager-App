import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class AppNetworkImage extends StatefulWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 12,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;

  @override
  State<AppNetworkImage> createState() => _AppNetworkImageState();
}

class _AppNetworkImageState extends State<AppNetworkImage> {
  int _attempt = 0; // تغيير الرقم يعيد المحاولة (Retry)

  @override
  Widget build(BuildContext context) {
    // نحدد حجم الـ decode بحجم العرض الفعلي، فنوفّر ذاكرة
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheWidth = widget.width != null
        ? (widget.width! * dpr).round()
        : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: CachedNetworkImage(
        key: ValueKey(_attempt),
        imageUrl: widget.url,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        memCacheWidth: cacheWidth,
        fadeInDuration: const Duration(milliseconds: 300),

        // أثناء التحميل
        progressIndicatorBuilder: (context, url, progress) {
          return _Frame(
            width: widget.width,
            height: widget.height,
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                value: progress.progress, // null = دوران مفتوح
                strokeWidth: 2.5,
                color: AppColors.purpleColor,
              ),
            ),
          );
        },

        // عند الفشل
        errorWidget: (context, url, error) {
          return _Frame(
            width: widget.width,
            height: widget.height,
            onTap: () => setState(() => _attempt++),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.broken_image_outlined,
                  color: AppColors.hintColor,
                  size: 28,
                ),
                SizedBox(height: 4),
                Text(
                  'Tap to retry',
                  style: TextStyle(fontSize: 11, color: AppColors.hintColor),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// الإطار المشترك بين حالة التحميل وحالة الخطأ
class _Frame extends StatelessWidget {
  const _Frame({required this.child, this.width, this.height, this.onTap});

  final Widget child;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        color: AppColors.softPurple,
        child: child,
      ),
    );
  }
}
