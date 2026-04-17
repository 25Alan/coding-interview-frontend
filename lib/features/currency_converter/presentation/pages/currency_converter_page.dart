import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/converter_ui_colors.dart';
import '../../../../core/theme/palette_colors.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/ambient_orb_backdrop.dart';
import '../bloc/currency_converter_bloc.dart';
import '../models/converter_currencies.dart';
import '../widgets/currency_option_list_leading.dart';

/// Radio de las esquinas de las tarjetas Desde / Para.
const double _kSheetCornerRadius = 20;

/// Muesca semicircular para alojar el FAB entre tarjetas (radio del hueco).
const double _kSheetNotchRadius = 28;

const double _kSwapFabSize = 48;
const double _kSwapFabHalf = _kSwapFabSize / 2;
const double _kSwapFabSeamNudge = 8;

enum _SheetCutout {
  none,
  bottomCenterNotch,
  topCenterNotch,
}

/// Recorte: rectángulo redondeado menos un círculo en el centro del borde
/// inferior o superior (deja forma que “abraza” el botón circular).
class _CardEdgeNotchClipper extends CustomClipper<Path> {
  const _CardEdgeNotchClipper({
    required this.cornerRadius,
    required this.notchRadius,
    required this.notchOnBottom,
  });

  final double cornerRadius;
  final double notchRadius;
  final bool notchOnBottom;

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cr = cornerRadius;
    final maxR = math.max(4.0, cx - cr - 1);
    final nr = math.min(notchRadius, maxR).toDouble();

    final card = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, w, h),
          Radius.circular(cr),
        ),
      );
    final holeCenter = notchOnBottom ? Offset(cx, h) : Offset(cx, 0);
    final hole = Path()
      ..addOval(Rect.fromCircle(center: holeCenter, radius: nr));
    return Path.combine(PathOperation.difference, card, hole);
  }

  @override
  bool shouldReclip(covariant _CardEdgeNotchClipper oldClipper) =>
      oldClipper.cornerRadius != cornerRadius ||
      oldClipper.notchRadius != notchRadius ||
      oldClipper.notchOnBottom != notchOnBottom;
}

/// Apila Desde + Para con solapamiento y pinta el FAB **encima** de ambas cards.
class _SeamSwapStack extends StatefulWidget {
  const _SeamSwapStack({
    required this.fromCard,
    required this.paraCard,
    required this.swapFab,
  });

  final Widget fromCard;
  final Widget paraCard;
  final Widget swapFab;

  @override
  State<_SeamSwapStack> createState() => _SeamSwapStackState();
}

class _SeamSwapStackState extends State<_SeamSwapStack> {
  final GlobalKey _fromKey = GlobalKey();
  double? _fromHeight;

  void _measureFromHeight() {
    final ctx = _fromKey.currentContext;
    if (ctx == null || !mounted) return;
    final ro = ctx.findRenderObject();
    if (ro is! RenderBox || !ro.hasSize) return;
    final h = ro.size.height;
    if (_fromHeight == null || (_fromHeight! - h).abs() > 0.5) {
      setState(() => _fromHeight = h);
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureFromHeight());

    final fromH = _fromHeight ?? 120;
    final fabTop = fromH - _kSwapFabSize + _kSwapFabSeamNudge;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeyedSubtree(
              key: _fromKey,
              child: widget.fromCard,
            ),
            Transform.translate(
              offset: const Offset(0, -_kSwapFabHalf),
              child: widget.paraCard,
            ),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          top: fabTop,
          child: Center(child: widget.swapFab),
        ),
      ],
    );
  }
}

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  /// Tiempo orientativo de una orden real en la app (no la llamada a la API).
  static const _estimatedOrderTime = '~ 2 min';

  final _amountController = TextEditingController(text: '1.00');

  CryptoCurrencyOption _crypto = CryptoCurrencyOption.usdt;
  FiatCurrencyOption _fiat = FiatCurrencyOption.ves;

  bool _cryptoOnLeft = true;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String get _quoteCurrencyCode =>
      _cryptoOnLeft ? _fiat.shortCode : _crypto.shortCode;

  void _swapSides() {
    HapticFeedback.lightImpact();
    context.read<CurrencyConverterBloc>().add(
      const CurrencyConverterEvent.reset(),
    );
    setState(() {
      _cryptoOnLeft = !_cryptoOnLeft;
    });
  }

  double? _parsedAmount() {
    final raw = _amountController.text.trim().replaceAll(',', '.');
    return double.tryParse(raw);
  }

  void _submitConversion() {
    final amount = _parsedAmount();
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Introduce un monto válido')),
      );
      return;
    }

    if (_cryptoOnLeft) {
      context.read<CurrencyConverterBloc>().add(
        CurrencyConverterEvent.fetchRecommendation(
          type: 0,
          cryptoCurrencyId: _crypto.apiCurrencyId,
          fiatCurrencyId: _fiat.apiCurrencyId,
          amount: amount,
          amountCurrencyId: _crypto.apiCurrencyId,
        ),
      );
    } else {
      context.read<CurrencyConverterBloc>().add(
        CurrencyConverterEvent.fetchRecommendation(
          type: 1,
          cryptoCurrencyId: _crypto.apiCurrencyId,
          fiatCurrencyId: _fiat.apiCurrencyId,
          amount: amount,
          amountCurrencyId: _fiat.apiCurrencyId,
        ),
      );
    }
  }

  Future<void> _pickCrypto() async {
    final bloc = context.read<CurrencyConverterBloc>();
    final picked = await _showOptionSheet<CryptoCurrencyOption>(
      context: context,
      title: 'Criptomoneda',
      options: CryptoCurrencyOption.values,
      selected: _crypto,
      labelBuilder: (c) => c.displayName,
      leadingBuilder: (c) => CurrencyOptionListLeading(
        assetPath: c.listIconAsset,
        fallbackCode: c.shortCode,
      ),
    );
    if (picked != null) {
      setState(() => _crypto = picked);
      bloc.add(const CurrencyConverterEvent.reset());
    }
  }

  Future<void> _pickFiat() async {
    final bloc = context.read<CurrencyConverterBloc>();
    final picked = await _showOptionSheet<FiatCurrencyOption>(
      context: context,
      title: 'Moneda fiat',
      options: FiatCurrencyOption.values,
      selected: _fiat,
      labelBuilder: (f) => f.displayName,
      leadingBuilder: (f) => CurrencyOptionListLeading(
        assetPath: f.listIconAsset,
        fallbackCode: f.shortCode,
      ),
    );
    if (picked != null) {
      setState(() => _fiat = picked);
      bloc.add(const CurrencyConverterEvent.reset());
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.converterColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocListener<CurrencyConverterBloc, CurrencyConverterState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (failure) => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message))),
          loaded: (_) => HapticFeedback.selectionClick(),
        );
      },
      child: Scaffold(
        body: Stack(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: isDark ? ui.pageBackground : null,
                gradient: isDark
                    ? null
                    : const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          LagoonPalette.lightCyan,
                          Color(0xFFB8F2FF),
                          LagoonPalette.electricAqua,
                          LagoonPalette.lightCyan,
                        ],
                        stops: [0.0, 0.32, 0.58, 1.0],
                      ),
              ),
              child: const SizedBox.expand(),
            ),
            const AmbientOrbBackdrop(),
            SafeArea(
              child: Stack(
                children: [
                  Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: _ConverterCard(
                          theme: Theme.of(context),
                          cryptoOnLeft: _cryptoOnLeft,
                          crypto: _crypto,
                          fiat: _fiat,
                          amountController: _amountController,
                          onPickLeft: _cryptoOnLeft ? _pickCrypto : _pickFiat,
                          onPickRight: _cryptoOnLeft ? _pickFiat : _pickCrypto,
                          onSwap: _swapSides,
                          onConvert: _submitConversion,
                          quoteCurrencyCode: _quoteCurrencyCode,
                          estimatedOrderTime: _estimatedOrderTime,
                        ),
                      ),
                    ),
                  ),
                  const _ThemeModeSwitch(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeModeSwitch extends StatelessWidget {
  const _ThemeModeSwitch();

  static const _sunOnThumb = LagoonPalette.dimGrey;
  static const _moonOnThumb = LagoonPalette.lightCyan;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ui = context.converterColors;
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 10, 16, 0),
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, mode) {
            final isDark = mode == ThemeMode.dark;
            final trackActive = scheme.primary.withValues(alpha: 0.42);
            final trackIdle = ui.switchInactiveTrack;
            final thumbLight = const Color(0xFFF7FDFF);
            final thumbDark = scheme.primary;

            return Material(
              color: ui.card.withValues(alpha: 0.92),
              elevation: 2,
              shadowColor: ui.cardShadow,
              borderRadius: BorderRadius.circular(28),
              child: Semantics(
                toggled: isDark,
                label: isDark ? 'Tema oscuro' : 'Tema claro',
                child: InkWell(
                  borderRadius: BorderRadius.circular(28),
                  onTap: () => context.read<ThemeCubit>().toggle(),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      width: 54,
                      height: 32,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: isDark ? trackActive : trackIdle,
                        border: Border.all(
                          color: isDark
                              ? scheme.primary.withValues(alpha: 0.65)
                              : ui.iconMuted.withValues(alpha: 0.35),
                        ),
                      ),
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        alignment: isDark
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark ? thumbDark : thumbLight,
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x33000000),
                                blurRadius: 3,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 180),
                              switchInCurve: Curves.easeOut,
                              switchOutCurve: Curves.easeIn,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(scale: anim, child: child),
                              child: Icon(
                                isDark
                                    ? Icons.dark_mode_rounded
                                    : Icons.wb_sunny_rounded,
                                key: ValueKey<bool>(isDark),
                                size: 18,
                                color: isDark ? _moonOnThumb : _sunOnThumb,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ConverterCard extends StatelessWidget {
  const _ConverterCard({
    required this.theme,
    required this.cryptoOnLeft,
    required this.crypto,
    required this.fiat,
    required this.amountController,
    required this.onPickLeft,
    required this.onPickRight,
    required this.onSwap,
    required this.onConvert,
    required this.quoteCurrencyCode,
    required this.estimatedOrderTime,
  });

  final ThemeData theme;
  final bool cryptoOnLeft;
  final CryptoCurrencyOption crypto;
  final FiatCurrencyOption fiat;
  final TextEditingController amountController;
  final VoidCallback onPickLeft;
  final VoidCallback onPickRight;
  final VoidCallback onSwap;
  final VoidCallback onConvert;
  final String quoteCurrencyCode;
  final String estimatedOrderTime;

  @override
  Widget build(BuildContext context) {
    final ui = context.converterColors;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final leftTitle = cryptoOnLeft ? crypto.shortCode : fiat.shortCode;
    final rightTitle = cryptoOnLeft ? fiat.shortCode : crypto.shortCode;
    final leftDisplayName =
        cryptoOnLeft ? crypto.displayName : fiat.displayName;
    final rightDisplayName =
        cryptoOnLeft ? fiat.displayName : crypto.displayName;
    final leftIconAsset =
        cryptoOnLeft ? crypto.listIconAsset : fiat.listIconAsset;
    final rightIconAsset =
        cryptoOnLeft ? fiat.listIconAsset : crypto.listIconAsset;

    final swapFab = Tooltip(
      message:
          'Invertir qué moneda envías y cuál recibes; la cotización anterior se descarta.',
      child: Semantics(
        button: true,
        label: 'Intercambiar posición de las monedas',
        child: Material(
          color: isDark ? scheme.surface : const Color(0xFFFFFFFF),
          elevation: 8,
          shadowColor: ui.cardShadow,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onSwap,
            child: SizedBox(
              width: _kSwapFabSize,
              height: _kSwapFabSize,
              child: Icon(
                Icons.currency_exchange_rounded,
                color: scheme.primary,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );

    return Material(
      elevation: 16,
      shadowColor: ui.cardShadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      color: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      child: ColoredBox(
        color: ui.card,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SeamSwapStack(
                fromCard: _StackedCurrencySheet(
                  theme: theme,
                  scheme: scheme,
                  ui: ui,
                  isDark: isDark,
                  edgeLabel: 'Desde',
                  iconAsset: leftIconAsset,
                  fallbackCode: leftTitle,
                  code: leftTitle,
                  displayName: leftDisplayName,
                  onTapCurrency: onPickLeft,
                  sheetCutout: _SheetCutout.bottomCenterNotch,
                  sheetNotchRadius: _kSheetNotchRadius,
                  child: TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9.,]'),
                      ),
                    ],
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: '0.00',
                      hintStyle: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: scheme.primary.withValues(
                          alpha: isDark ? 0.35 : 0.4,
                        ),
                      ),
                    ),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: scheme.primary,
                      height: 1.05,
                    ),
                  ),
                ),
                paraCard: BlocBuilder<CurrencyConverterBloc,
                    CurrencyConverterState>(
                  builder: (context, state) {
                    final loading = state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    );
                    final quotedLine = state.maybeWhen(
                      loaded: (r) =>
                          '${r.outputAmount.toStringAsFixed(2)} $quoteCurrencyCode',
                      orElse: () => null,
                    );
                    final hasQuote = quotedLine != null;
                    return _StackedCurrencySheet(
                      theme: theme,
                      scheme: scheme,
                      ui: ui,
                      isDark: isDark,
                      edgeLabel: 'Para',
                      iconAsset: rightIconAsset,
                      fallbackCode: rightTitle,
                      code: rightTitle,
                      displayName: rightDisplayName,
                      onTapCurrency: onPickRight,
                      amountOnTop: true,
                      sheetCutout: _SheetCutout.topCenterNotch,
                      sheetNotchRadius: _kSheetNotchRadius,
                      child: loading
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 6,
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: SizedBox(
                                  width: 28,
                                  height: 28,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: scheme.primary,
                                  ),
                                ),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (hasQuote) ...[
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.south_west_rounded,
                                        size: 18,
                                        color: ui.ring,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'Total convertido (aprox.)',
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: ui.labelMuted,
                                            fontWeight: FontWeight.w700,
                                            height: 1.25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                ],
                                Text.rich(
                                  TextSpan(
                                    style: theme.textTheme.headlineMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: scheme.primary,
                                      height: 1.05,
                                    ),
                                    children: quotedLine != null
                                        ? [
                                            TextSpan(
                                              text: '≈ ',
                                              style: theme.textTheme
                                                  .headlineSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w800,
                                                color: scheme.primary
                                                    .withValues(alpha: 0.72),
                                              ),
                                            ),
                                            TextSpan(text: quotedLine),
                                          ]
                                        : [
                                            const TextSpan(text: '—'),
                                          ],
                                  ),
                                ),
                              ],
                            ),
                    );
                  },
                ),
                swapFab: swapFab,
              ),
              const SizedBox(height: 20),
              BlocBuilder<CurrencyConverterBloc, CurrencyConverterState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (r) => _QuoteSummaryPanel(
                      rateText:
                          '≈ ${r.exchangeRate.toStringAsFixed(2)} $quoteCurrencyCode',
                      timeText: estimatedOrderTime,
                    ),
                    orElse: () => _QuoteSummaryPanel(
                      rateText: '—',
                      timeText: estimatedOrderTime,
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
              BlocBuilder<CurrencyConverterBloc, CurrencyConverterState>(
                builder: (context, state) {
                  final loading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );
                  return SizedBox(
                    height: 54,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: loading ? null : onConvert,
                      style: FilledButton.styleFrom(
                        elevation: loading ? 0 : 2,
                        backgroundColor: ui.button,
                        foregroundColor: ui.onButton,
                        disabledBackgroundColor: ui.buttonDisabled,
                        shape: const StadiumBorder(),
                      ),
                      child: loading
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: ui.onButton,
                              ),
                            )
                          : Text(
                              'Convertir',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                                color: ui.onButton,
                              ),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tarjeta del par apilado (referencia: selector arriba/abajo + monto destacado).
class _StackedCurrencySheet extends StatelessWidget {
  const _StackedCurrencySheet({
    required this.theme,
    required this.scheme,
    required this.ui,
    required this.isDark,
    required this.edgeLabel,
    required this.iconAsset,
    required this.fallbackCode,
    required this.code,
    required this.displayName,
    required this.onTapCurrency,
    required this.child,
    this.amountOnTop = false,
    this.sheetCutout = _SheetCutout.none,
    this.sheetNotchRadius = _kSheetNotchRadius,
  });

  final ThemeData theme;
  final ColorScheme scheme;
  final ConverterUiColors ui;
  final bool isDark;
  final String edgeLabel;
  final String? iconAsset;
  final String fallbackCode;
  final String code;
  final String displayName;
  final VoidCallback onTapCurrency;
  final Widget child;
  final bool amountOnTop;
  final _SheetCutout sheetCutout;
  final double sheetNotchRadius;

  @override
  Widget build(BuildContext context) {
    final panelBg = isDark ? scheme.surfaceContainerHigh : const Color(0xFFFFFFFF);
    final subtleBorder = scheme.outlineVariant.withValues(alpha: 0.38);
    final selector = _CurrencySelectorStrip(
      theme: theme,
      ui: ui,
      iconAsset: iconAsset,
      fallbackCode: fallbackCode,
      code: code,
      displayName: displayName,
      onTap: onTapCurrency,
    );
    Widget panel = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_kSheetCornerRadius),
        border: Border.all(color: subtleBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              edgeLabel.toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                color: ui.labelMuted,
                letterSpacing: 0.85,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            if (amountOnTop) ...[
              child,
              const SizedBox(height: 12),
              selector,
            ] else ...[
              selector,
              const SizedBox(height: 10),
              child,
            ],
          ],
        ),
      ),
    );

    if (sheetCutout != _SheetCutout.none) {
      panel = ClipPath(
        clipper: _CardEdgeNotchClipper(
          cornerRadius: _kSheetCornerRadius,
          notchRadius: sheetNotchRadius,
          notchOnBottom: sheetCutout == _SheetCutout.bottomCenterNotch,
        ),
        child: panel,
      );
    }

    return Material(
      elevation: 3,
      shadowColor: ui.cardShadow.withValues(alpha: 0.5),
      color: panelBg,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_kSheetCornerRadius),
      ),
      child: panel,
    );
  }
}

class _CurrencySelectorStrip extends StatelessWidget {
  const _CurrencySelectorStrip({
    required this.theme,
    required this.ui,
    required this.iconAsset,
    required this.fallbackCode,
    required this.code,
    required this.displayName,
    required this.onTap,
  });

  final ThemeData theme;
  final ConverterUiColors ui;
  final String? iconAsset;
  final String fallbackCode;
  final String code;
  final String displayName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = theme.colorScheme;
    return Semantics(
      button: true,
      label: 'Elegir moneda $displayName',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                _MiniCurrencyIcon(
                  assetPath: iconAsset,
                  fallbackCode: fallbackCode,
                  scheme: scheme,
                ),
                const SizedBox(width: 10),
                Text(
                  code,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: ui.titleText,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    displayName,
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: ui.bodyText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 22,
                  color: ui.iconMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniCurrencyIcon extends StatelessWidget {
  const _MiniCurrencyIcon({
    required this.assetPath,
    required this.fallbackCode,
    required this.scheme,
  });

  final String? assetPath;
  final String fallbackCode;
  final ColorScheme scheme;

  static const double _size = 28;

  @override
  Widget build(BuildContext context) {
    if (assetPath != null) {
      return SizedBox(
        width: _size,
        height: _size,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            assetPath!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                _FallbackCodeBadge(code: fallbackCode, scheme: scheme),
          ),
        ),
      );
    }
    return _FallbackCodeBadge(code: fallbackCode, scheme: scheme);
  }
}

class _FallbackCodeBadge extends StatelessWidget {
  const _FallbackCodeBadge({
    required this.code,
    required this.scheme,
  });

  final String code;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final label = code.length >= 2 ? code.substring(0, 2) : code;
    return SizedBox(
      width: _MiniCurrencyIcon._size,
      height: _MiniCurrencyIcon._size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.primaryContainer.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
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

class _QuoteSummaryPanel extends StatelessWidget {
  const _QuoteSummaryPanel({
    required this.rateText,
    required this.timeText,
  });

  final String rateText;
  final String timeText;

  @override
  Widget build(BuildContext context) {
    final ui = context.converterColors;
    final scheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: ui.labelMuted,
          fontWeight: FontWeight.w600,
        );
    final valueStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: ui.bodyText,
          fontWeight: FontWeight.w700,
        );
    final hintStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: ui.labelMuted,
        );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          children: [
            _SummaryMetricRow(
              label: 'Tasa referencial',
              value: rateText,
              labelStyle: labelStyle,
              valueStyle: valueStyle,
            ),
            Divider(
              height: 20,
              color: scheme.outlineVariant.withValues(alpha: 0.35),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tiempo típico de orden', style: labelStyle),
                      const SizedBox(height: 2),
                      Text(
                        'La cotización es casi inmediata',
                        style: hintStyle,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(timeText, style: valueStyle, textAlign: TextAlign.right),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetricRow extends StatelessWidget {
  const _SummaryMetricRow({
    required this.label,
    required this.value,
    required this.labelStyle,
    required this.valueStyle,
  });

  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: labelStyle)),
        Flexible(
          child: Text(value, textAlign: TextAlign.right, style: valueStyle),
        ),
      ],
    );
  }
}

Future<T?> _showOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<T> options,
  required T selected,
  required String Function(T) labelBuilder,
  required Widget Function(T opt) leadingBuilder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    showDragHandle: true,
    builder: (ctx) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Text(
                title,
                style: Theme.of(
                  ctx,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            ...options.map((opt) {
              final isSel = opt == selected;
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                leading: leadingBuilder(opt),
                title: Text(labelBuilder(opt)),
                trailing: isSel
                    ? Icon(
                        Icons.check,
                        color: Theme.of(ctx).colorScheme.primary,
                      )
                    : null,
                onTap: () => Navigator.pop(ctx, opt),
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}
