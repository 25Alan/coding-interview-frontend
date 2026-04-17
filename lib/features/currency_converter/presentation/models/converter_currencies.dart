enum CryptoCurrencyOption {
  /// Ver `assets/cripto_currencies/` — el API usa el nombre del archivo sin `.png`.
  usdt(
    shortCode: 'USDT',
    displayName: 'USDT (Tether)',
    apiCurrencyId: 'TATUM-TRON-USDT',
    listIconAsset: 'assets/icons/usdt.png',
  ),
  usdc(
    shortCode: 'USDC',
    displayName: 'USDC (USD Coin)',
    /// Sin asset en el repo: cuando exista `…USDC.png`, usar ese stem como id.
    apiCurrencyId: 'USDC',
    listIconAsset: 'assets/icons/usdc.png',
  );

  const CryptoCurrencyOption({
    required this.shortCode,
    required this.displayName,
    required this.apiCurrencyId,
    required this.listIconAsset,
  });

  final String shortCode;
  final String displayName;
  final String apiCurrencyId;

  /// Icono en listas (`assets/icons/`, nombre de la cripto).
  final String listIconAsset;
}

enum FiatCurrencyOption {
  ves(
    shortCode: 'VES',
    displayName: 'Bolívares',
    symbolLabel: 'Bs',
    apiCurrencyId: 'VES',
    listIconAsset: 'assets/icons/venezuela.png',
  ),
  cop(
    shortCode: 'COP',
    displayName: 'Pesos Colombianos',
    symbolLabel: 'COL\$',
    apiCurrencyId: 'COP',
    listIconAsset: 'assets/icons/colombia.png',
  ),
  ars(
    shortCode: 'ARS',
    displayName: 'Pesos Argentinos',
    symbolLabel: 'AR\$\$',
    apiCurrencyId: 'ARS',
    listIconAsset: 'assets/icons/argentina.png',
  ),
  pen(
    shortCode: 'PEN',
    displayName: 'Soles Peruanos',
    symbolLabel: 'S/',
    apiCurrencyId: 'PEN',
    listIconAsset: 'assets/icons/peru.png',
  ),
  brl(
    shortCode: 'BRL',
    displayName: 'Real Brasileño',
    symbolLabel: 'R\$',
    apiCurrencyId: 'BRL',
    listIconAsset: 'assets/icons/brasil.png',
  ),
  bob(
    shortCode: 'BOB',
    displayName: 'Boliviano',
    symbolLabel: 'Bs',
    apiCurrencyId: 'BOB',
    listIconAsset: 'assets/icons/bolivia.png',
  );

  const FiatCurrencyOption({
    required this.shortCode,
    required this.displayName,
    required this.symbolLabel,
    required this.apiCurrencyId,
    this.listIconAsset,
  });

  final String shortCode;
  final String displayName;
  final String symbolLabel;
  final String apiCurrencyId;

  /// Bandera / icono en listas (`assets/icons/`, nombre del país en minúsculas).
  final String? listIconAsset;
}
