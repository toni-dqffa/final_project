import 'package:flutter/material.dart';

/// Widget Pemuatan Gambar Universal dengan Loading Indicator & Fallback Gradien Menarik.
class AppImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? fallbackColor;
  final IconData fallbackIcon;
  final String? title;

  const AppImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackColor,
    this.fallbackIcon = Icons.coffee,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = fallbackColor ?? const Color(0xFF0B3B2C);

    if (url.isEmpty) {
      return _buildFallback(baseColor);
    }

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF0B3B2C)),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildFallback(baseColor);
      },
    );
  }

  Widget _buildFallback(Color baseColor) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [baseColor, baseColor.withValues(alpha: 0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(fallbackIcon, size: (height != null && height! < 70) ? 28 : 44, color: Colors.white70),
          if (title != null && (height == null || height! >= 90))
            Positioned(
              bottom: 8,
              left: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
