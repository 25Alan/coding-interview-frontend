import 'package:flutter/material.dart';

/// Icono a la izquierda en listas de selección (bottom sheet).
class CurrencyOptionListLeading extends StatelessWidget {
  const CurrencyOptionListLeading({
    super.key,
    required this.assetPath,
    required this.fallbackCode,
  });

  final String? assetPath;
  final String fallbackCode;

  static const double _size = 36;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (assetPath != null) {
      return SizedBox(
        width: _size,
        height: _size,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            assetPath!,
            fit: BoxFit.cover,
            errorBuilder: (_, error, stackTrace) =>
                _FallbackBadge(code: fallbackCode, scheme: scheme),
          ),
        ),
      );
    }
    return _FallbackBadge(code: fallbackCode, scheme: scheme);
  }
}

class _FallbackBadge extends StatelessWidget {
  const _FallbackBadge({
    required this.code,
    required this.scheme,
  });

  final String code;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final label = code.length >= 2 ? code.substring(0, 2) : code;
    return SizedBox(
      width: 36,
      height: 36,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.primaryContainer.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: scheme.onPrimaryContainer,
                  letterSpacing: -0.5,
                ),
          ),
        ),
      ),
    );
  }
}
