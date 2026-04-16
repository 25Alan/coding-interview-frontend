import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/currency_converter_bloc.dart';
import '../models/converter_currencies.dart';
import '../theme/converter_screen_colors.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  static const _estimatedMinutes = '≈ 10 Min';

  final _amountController = TextEditingController(text: '5.00');

  CryptoCurrencyOption _crypto = CryptoCurrencyOption.usdt;
  FiatCurrencyOption _fiat = FiatCurrencyOption.ves;

  bool _cryptoOnLeft = true;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String get _amountPrefixCode =>
      _cryptoOnLeft ? _crypto.shortCode : _fiat.shortCode;

  String get _quoteCurrencyCode =>
      _cryptoOnLeft ? _fiat.shortCode : _crypto.shortCode;

  void _swapSides() {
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
    final picked = await _showOptionSheet<CryptoCurrencyOption>(
      context: context,
      title: 'Criptomoneda',
      options: CryptoCurrencyOption.values,
      selected: _crypto,
      labelBuilder: (c) => c.displayName,
    );
    if (picked != null) setState(() => _crypto = picked);
  }

  Future<void> _pickFiat() async {
    final picked = await _showOptionSheet<FiatCurrencyOption>(
      context: context,
      title: 'Moneda fiat',
      options: FiatCurrencyOption.values,
      selected: _fiat,
      labelBuilder: (f) => f.displayName,
    );
    if (picked != null) setState(() => _fiat = picked);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CurrencyConverterBloc, CurrencyConverterState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (failure) => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message))),
        );
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              color: ConverterScreenColors.background,
            ),
            Positioned(
              right: -80,
              top: -60,
              child: IgnorePointer(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ConverterScreenColors.accentOrange,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Center(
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
                      amountPrefixCode: _amountPrefixCode,
                      amountController: _amountController,
                      onPickLeft: _cryptoOnLeft ? _pickCrypto : _pickFiat,
                      onPickRight: _cryptoOnLeft ? _pickFiat : _pickCrypto,
                      leftLabel: 'TENGO',
                      rightLabel: 'QUIERO',
                      onSwap: _swapSides,
                      onConvert: _submitConversion,
                      quoteCurrencyCode: _quoteCurrencyCode,
                      estimatedMinutes: _estimatedMinutes,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
    required this.amountPrefixCode,
    required this.amountController,
    required this.onPickLeft,
    required this.onPickRight,
    required this.leftLabel,
    required this.rightLabel,
    required this.onSwap,
    required this.onConvert,
    required this.quoteCurrencyCode,
    required this.estimatedMinutes,
  });

  final ThemeData theme;
  final bool cryptoOnLeft;
  final CryptoCurrencyOption crypto;
  final FiatCurrencyOption fiat;
  final String amountPrefixCode;
  final TextEditingController amountController;
  final VoidCallback onPickLeft;
  final VoidCallback onPickRight;
  final String leftLabel;
  final String rightLabel;
  final VoidCallback onSwap;
  final VoidCallback onConvert;
  final String quoteCurrencyCode;
  final String estimatedMinutes;

  @override
  Widget build(BuildContext context) {
    final leftTitle = cryptoOnLeft ? crypto.shortCode : fiat.shortCode;
    final rightTitle = cryptoOnLeft ? fiat.shortCode : crypto.shortCode;

    return Material(
      color: Colors.white,
      elevation: 8,
      shadowColor: ConverterScreenColors.cardShadow,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: ConverterScreenColors.accentOrange,
                      width: 1.5,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 4,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _CurrencySideTile(
                          header: leftLabel,
                          title: leftTitle,
                          onTap: onPickLeft,
                        ),
                      ),
                      const SizedBox(width: 44),
                      Expanded(
                        child: _CurrencySideTile(
                          header: rightLabel,
                          title: rightTitle,
                          onTap: onPickRight,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  child: Material(
                    color: ConverterScreenColors.accentOrange,
                    shape: const CircleBorder(),
                    elevation: 4,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onSwap,
                      child: const SizedBox(
                        width: 48,
                        height: 48,
                        child: Icon(
                          Icons.swap_horiz_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: ConverterScreenColors.accentOrange,
                  width: 1.5,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  Text(
                    '$amountPrefixCode ',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: ConverterScreenColors.inputPrefixGold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            BlocBuilder<CurrencyConverterBloc, CurrencyConverterState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loaded: (r) => _SummaryBlock(
                    rateText:
                        '≈ ${r.exchangeRate.toStringAsFixed(2)} $quoteCurrencyCode',
                    receiveText:
                        '≈ ${r.outputAmount.toStringAsFixed(2)} $quoteCurrencyCode',
                    timeText: estimatedMinutes,
                  ),
                  orElse: () => _SummaryBlock(
                    rateText: '—',
                    receiveText: '—',
                    timeText: estimatedMinutes,
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            BlocBuilder<CurrencyConverterBloc, CurrencyConverterState>(
              builder: (context, state) {
                final loading = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );
                return SizedBox(
                  height: 52,
                  child: FilledButton(
                    onPressed: loading ? null : onConvert,
                    style: FilledButton.styleFrom(
                      backgroundColor: ConverterScreenColors.accentOrangeDeep,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.orange.shade200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Cambiar',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrencySideTile extends StatelessWidget {
  const _CurrencySideTile({
    required this.header,
    required this.title,
    required this.onTap,
  });

  final String header;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                header,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: ConverterScreenColors.labelGrey,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.grey.shade600,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryBlock extends StatelessWidget {
  const _SummaryBlock({
    required this.rateText,
    required this.receiveText,
    required this.timeText,
  });

  final String rateText;
  final String receiveText;
  final String timeText;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: ConverterScreenColors.labelGrey);
    final valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Colors.black87,
      fontWeight: FontWeight.w600,
    );
    return Column(
      children: [
        _SummaryRow(
          label: 'Tasa estimada',
          value: rateText,
          labelStyle: labelStyle,
          valueStyle: valueStyle,
        ),
        const SizedBox(height: 12),
        _SummaryRow(
          label: 'Recibirás',
          value: receiveText,
          labelStyle: labelStyle,
          valueStyle: valueStyle,
        ),
        const SizedBox(height: 12),
        _SummaryRow(
          label: 'Tiempo estimado',
          value: timeText,
          labelStyle: labelStyle,
          valueStyle: valueStyle,
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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
        const SizedBox(width: 8),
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
