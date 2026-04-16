enum CryptoCurrencyOption {
  usdt(shortCode: 'USDT', displayName: 'USDT (Tether)', apiCurrencyId: 'USDT'),
  usdc(
    shortCode: 'USDC',
    displayName: 'USDC (USD Coin)',
    apiCurrencyId: 'USDC',
  );

  const CryptoCurrencyOption({
    required this.shortCode,
    required this.displayName,
    required this.apiCurrencyId,
  });

  final String shortCode;
  final String displayName;

  final String apiCurrencyId;
}

enum FiatCurrencyOption {
  ves(
    shortCode: 'VES',
    displayName: 'Bolívares',
    symbolLabel: 'Bs',
    apiCurrencyId: 'Bs',
  ),
  cop(
    shortCode: 'COP',
    displayName: 'Pesos Colombianos',
    symbolLabel: 'COL\$',
    apiCurrencyId: 'COL\$',
  ),
  ars(
    shortCode: 'ARS',
    displayName: 'Pesos Argentinos',
    symbolLabel: 'AR\$\$',
    apiCurrencyId: 'AR\$\$',
  ),
  pen(
    shortCode: 'PEN',
    displayName: 'Soles Peruanos',
    symbolLabel: 'S/',
    apiCurrencyId: 'S/',
  ),
  brl(
    shortCode: 'BRL',
    displayName: 'Real Brasileño',
    symbolLabel: 'R\$',
    apiCurrencyId: 'R\$',
  ),
  bob(
    shortCode: 'BOB',
    displayName: 'Boliviano',
    symbolLabel: 'R\$',
    apiCurrencyId: 'R\$',
  );

  const FiatCurrencyOption({
    required this.shortCode,
    required this.displayName,
    required this.symbolLabel,
    required this.apiCurrencyId,
  });

  final String shortCode;
  final String displayName;
  final String symbolLabel;

  final String apiCurrencyId;
}
