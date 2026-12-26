import 'package:kute/services/polymarket/search_aliases.dart'
    show polySearchFold;

/// A destination only. Amounts, recipients and approvals belong to the
/// existing wallet forms and are never inferred from a command.
enum WalletIntent { send, receive, activity, search }

final _request = RegExp(
  r'^(?:(?:please|por favor),? )?(?:i want to |quero |gostaria de )?',
);
final _activity = RegExp(
  r'^(?:show (?:me )?|view |open |see |ver |abrir |mostrar |mostra |abre )?'
  r'(?:the |a |o |as |os )?(?:my |minha |minhas |meu |meus )?'
  r'(?:activity|history|transactions|transaction history|recent transactions|'
  r'atividade|historico|historico de transacoes|transacoes|movimentos|extrato)$',
);
const _unit =
    r'(?:euros?|dollars?|dolar(?:es)?|usd|eur|brl|bitcoin|btc|sats?|usdt|usdc)';
const _amount = r'[€$£]? ?\d+(?:[.,]\d+)? ?';
const _money =
    '(?: $_amount(?:' r'[€$£]' '|$_unit)?| money| dinheiro| $_unit)?';
final _send = RegExp(
  r'^(?:send|pay|transfer|enviar|envia|mandar|manda|pagar|transferir)'
  '$_money'
  r'(?: (?:to|para|ao|a) [^?]+)?$',
);
final _receive = RegExp('^(?:receive|receber|recebe)$_money' r'$');

/// Match whole English and Portuguese commands. Questions, tickers and
/// unrecognised phrases stay searchable with their original text intact.
WalletIntent resolveWalletIntent(String query) {
  final text = polySearchFold(query)
      .replaceFirst(_request, '')
      .replaceFirst(RegExp(r'[.!]$'), '');
  if (_activity.hasMatch(text)) return WalletIntent.activity;
  if (_receive.hasMatch(text)) return WalletIntent.receive;
  if (_send.hasMatch(text)) return WalletIntent.send;
  return WalletIntent.search;
}
