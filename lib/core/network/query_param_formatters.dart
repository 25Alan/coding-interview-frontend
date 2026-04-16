String formatAmountQueryParam(double amount) {
  if (!amount.isFinite || amount.isNaN) {
    return '0';
  }
  if (amount == 0) {
    return '0';
  }
  if (amount == amount.truncateToDouble()) {
    return amount.toInt().toString();
  }

  var text = amount.toString();
  if (text.contains('e') || text.contains('E')) {
    text = amount.toStringAsFixed(10);
  }
  while (text.contains('.') && text.endsWith('0')) {
    text = text.substring(0, text.length - 1);
  }
  if (text.endsWith('.')) {
    text = text.substring(0, text.length - 1);
  }
  return text;
}
