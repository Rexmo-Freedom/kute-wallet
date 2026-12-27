import 'package:kute/l10n/l10n.dart';
import 'package:kute/services/polymarket/search_aliases.dart'
    show polySearchFold;

enum WalletAsset { bitcoin, dollars }

enum WalletTask {
  pay,
  receive,
  convert,
  investments,
  available,
  activity,
  balance,
  chart,
  scan,
  goals
}

extension WalletTaskLabel on WalletTask {
  String label(AppLocalizations t) => switch (this) {
        WalletTask.pay => t.walletTasks.pay,
        WalletTask.receive => t.walletTasks.receive,
        WalletTask.convert => t.walletTasks.convert,
        WalletTask.investments => t.walletTasks.investments,
        WalletTask.available => t.available,
        WalletTask.activity => t.walletTasks.payment,
        WalletTask.balance => t.balance,
        WalletTask.chart => t.charts,
        WalletTask.scan => t.scan,
        WalletTask.goals => t.balanceGoalsHeading,
      };
}

/// A selection describes which view to display. Even an exact match is only
/// a preview. An explicit tap is required to open a money flow.
class WalletRequest {
  const WalletRequest(this.task, {this.asset, this.dollars});
  final WalletTask task;

  /// For conversions this is the source, never the destination.
  final WalletAsset? asset;
  final double? dollars;
}

typedef WalletMatches = ({
  WalletRequest? request,
  List<WalletTask> suggestions
});

/// Match the entire input before using an asset or amount. Never discard an
/// unrecognized recipient, instruction or currency to make an input fit.
class WalletVocabulary {
  static String _fold(String text) => polySearchFold(text.replaceAll('’', "'"));

  WalletVocabulary(AppLocalizations t) {
    _prefix = _fold(t.walletTasks.hint.replaceAll(RegExp(r'[.…?？]'), ''));
    void add(WalletTask task, List<String> aliases, [WalletAsset? asset]) {
      for (final name in [if (asset == null) task.label(t), ...aliases]) {
        _phrases[_fold(name)] = WalletRequest(task, asset: asset);
      }
    }

    const btc = WalletAsset.bitcoin;
    const usd = WalletAsset.dollars;
    add(WalletTask.pay, [
      t.send,
      t.pay,
      'pay',
      'pay someone',
      'send',
      'send money',
      'pagar',
      'enviar'
    ]);
    add(WalletTask.receive, [
      t.receive,
      'get paid',
      'receive',
      'receive money',
      'receber',
      'receber dinheiro'
    ]);
    add(WalletTask.convert, [
      t.walletConvert,
      t.moveTransfer,
      'convert',
      'swap',
      'move money',
      'convert money',
      'converter',
      'trocar'
    ]);
    add(WalletTask.investments, [
      t.betInvested,
      t.walletPortfolioAction,
      'portfolio',
      'positions',
      'investments',
      'invested',
      'my investments',
      'show my positions',
      "what's invested",
      'what is invested',
      'how much is invested',
      'my positions',
      'quanto tenho investido',
      'investido',
      'investimentos',
      'posições'
    ]);
    add(WalletTask.available, [
      'available',
      'available dollars',
      'how much can i spend',
      "what's available",
      'what can i spend',
      'how much is available',
      'how much do i have available',
      'quanto tenho disponível',
      'quanto dinheiro tenho disponível',
      'disponível',
      'quanto posso gastar'
    ]);
    add(WalletTask.activity, [
      t.activity,
      t.transactions,
      'activity',
      'history',
      'recent activity',
      'show my recent activity',
      'show me my recent activity',
      'atividade recente',
      'mostra a minha atividade recente',
      'mostra-me a minha atividade recente',
      'transactions',
      'payments',
      'last payment',
      'check a payment',
      'histórico',
      'atividade',
      'pagamentos'
    ]);
    add(WalletTask.balance, [
      'balance',
      'balances',
      'check a balance',
      'check my balance',
      'check balance',
      'my balance',
      'show my balance',
      'how much do i have',
      'where is my money',
      "where's my money",
      'onde está o meu dinheiro',
      'onde está meu dinheiro',
      'saldo',
      'saldos',
      'quanto tenho'
    ]);
    add(WalletTask.chart, [t.charts, 'chart', 'charts', 'graph', 'gráfico']);
    add(WalletTask.scan, [t.scan, 'scan', 'scan qr', 'qr']);
    add(WalletTask.goals, [t.balanceGoalsTab, 'goals', 'metas']);
    for (final asset in WalletAsset.values) {
      final names = asset == btc
          ? [t.bitcoin, 'bitcoin', 'btc', 'sats']
          : [t.usdAccountTab, 'dollars', 'usd', 'dólares'];
      // Natural questions are complete, read-only phrases. Keep these
      // aliases separate from any request that can open a money flow.
      final unit = asset == btc ? 'bitcoin' : 'dollar';
      final ptUnit = asset == btc ? 'bitcoin' : 'dólares';
      add(
          WalletTask.balance,
          [
            if (asset == btc) ...[
              'how much bitcoin do i have',
              'how much btc do i have',
              'quanto bitcoin tenho',
              'quantos bitcoins tenho',
            ] else ...[
              'how many dollars do i have',
              'quantos dólares tenho',
            ],
            'show my $unit balance',
            'show me my $unit balance',
            'quanto tenho em $ptUnit',
            'saldo em $ptUnit',
            'qual é o meu saldo em $ptUnit',
            'mostra o meu saldo em $ptUnit',
            'mostra-me o meu saldo em $ptUnit',
          ],
          asset);
      add(
          WalletTask.chart,
          [
            'show me my $unit chart',
            'show my $unit chart',
            'mostra o gráfico de $ptUnit',
            'mostra-me o gráfico de $ptUnit',
            'mostra-me o meu gráfico de $ptUnit',
          ],
          asset);
      final send = t.send,
          receive = t.receive,
          activity = t.activity,
          charts = t.charts;
      for (final name in names) {
        add(
            WalletTask.balance,
            [name, 'show my $name', 'my $name', '$name balance', 'saldo $name'],
            asset);
        add(
            WalletTask.pay,
            ['$send $name', 'pay with $name', 'send $name', 'enviar $name'],
            asset);
        add(WalletTask.receive,
            ['$receive $name', 'receive $name', 'receber $name'], asset);
        add(
            WalletTask.activity,
            [
              '$name $activity',
              '$activity $name',
              '$name history',
              '$name activity',
              'show $name activity',
              'histórico de $name'
            ],
            asset);
        add(
            WalletTask.chart,
            [
              '$name $charts',
              '$name chart',
              'show $name chart',
              'gráfico de $name'
            ],
            asset);
        add(WalletTask.convert,
            ['convert $name', 'swap $name', 'converter $name'], asset);
        add(
            WalletTask.convert,
            ['convert to $name', 'move to $name', 'converter para $name'],
            asset == btc ? usd : btc);
      }
    }
    add(WalletTask.receive, [t.usdReceiveTitle], usd);
    add(WalletTask.receive, [t.receiveBitcoin], btc);
    add(WalletTask.convert, [t.moveToBitcoin], usd);
    add(WalletTask.convert, [t.sendMoveToYourDollars], btc);
  }

  final _phrases = <String, WalletRequest>{};
  late final String _prefix;
  static final _pair = RegExp(
      r'^(?:(?:convert|move|swap|trocar|converter) )?(bitcoin|btc|usd|dollars|dolares) (?:to|into|para|em|→) (bitcoin|btc|usd|dollars|dolares)$');
  // Just USD, without grouping separators. Reject a third decimal rather
  // than round it. Never guess whether a bare number is sats, BTC or fiat.
  static final _amount = RegExp(
      r'^(?:convert|move|swap|converter|trocar|mover) (?:\$\s*([0-9]{1,9}(?:[.,][0-9]{1,2})?)|([0-9]{1,9}(?:[.,][0-9]{1,2})?) (?:usd|dollars|dolares)) (?:to|into|para|em) (bitcoin|btc)$');

  WalletMatches match(String input) {
    var q = _fold(input).replaceFirst(RegExp(r'\?$'), '').trim();
    for (final prefix in {_prefix, 'i want to', 'quero'}) {
      if (prefix.isNotEmpty && q.startsWith('$prefix ')) {
        q = q.substring(prefix.length).trim();
        break;
      }
    }
    WalletMatches exact(WalletRequest task) =>
        (request: task, suggestions: const []);
    const none = (request: null, suggestions: <WalletTask>[]);
    if (q.isEmpty) return none;
    final phrase = _phrases[q];
    if (phrase != null) return exact(phrase);
    final pair = _pair.firstMatch(q);
    if (pair != null) {
      WalletAsset asset(String? word) => word == 'bitcoin' || word == 'btc'
          ? WalletAsset.bitcoin
          : WalletAsset.dollars;
      if (asset(pair[1]) == asset(pair[2])) return none;
      return exact(WalletRequest(WalletTask.convert, asset: asset(pair[1])));
    }
    final amount = _amount.firstMatch(q);
    if (amount != null) {
      final value =
          double.parse((amount[1] ?? amount[2]!).replaceFirst(',', '.'));
      if (value > 0) {
        return exact(WalletRequest(WalletTask.convert,
            asset: WalletAsset.dollars, dollars: value));
      }
    }
    return (
      request: null,
      suggestions: _phrases.entries
          .where((e) => e.key.startsWith(q))
          .map((e) => e.value.task)
          .toSet()
          .toList()
    );
  }
}
