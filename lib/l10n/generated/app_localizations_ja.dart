// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return '$amountは投資にあります。注文画面は通常の1x注文に戻りました。';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return '$amountはInvestmentsにあります。注文画面は通常の1x注文に戻りました。';
  }

  @override
  String get slipAdvancedOrderOnItsWay => '詳細設定からの注文はまだ処理中です。完了後に新しい注文ができます。';

  @override
  String get hlNoOrderMoneyInInvesting => '注文は出されていません。資金は投資残高にあります。';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'この注文は縮小専用ではないため、この市場のポジションがレバレッジまたは共有残高を使用している間は移動できません。キャンセルして縮小専用の注文を出してください。';

  @override
  String get slipLiqDependsOnShared => 'この残高を共有する他のポジション次第です';

  @override
  String get slipLiqNoteTiers => '大きなポジションはより早く清算されます（プラットフォームの証拠金段階）。';

  @override
  String get hlExpoReductionNoBracket =>
      'このポジションを縮小する注文は縮小専用で送信されるため、利確や損切りを付けられません。注文するにはそれらを外してください。';

  @override
  String get hlLeverageNotAvailable => '現在レバレッジはご利用いただけません。';

  @override
  String get hlExpoAboveOffer =>
      'このポジションはここで提供されている以上のレバレッジを使用しているため、縮小または決済のみ可能です。';

  @override
  String get hlExpoCloseFirst =>
      'このポジションはレバレッジまたは共有残高を使用しています。反対側を開く前に決済してください。';

  @override
  String get hlLeverageSettingGone =>
      'この注文の計算対象だったポジションまたは注文はなくなりました。もう一度注文を確認してください。';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'この市場のポジションは$settingを使用しています。追加は詳細設定から行います。';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'この市場の未約定注文は$settingを使用しています。ここでの新規注文は詳細設定から行います。';
  }

  @override
  String get slipLiqNotEstimated => '推定なし';

  @override
  String get hlExpoCrossPosition => 'このポジションは共有残高を使用しているため、ここでは縮小または決済のみ可能です。';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'この市場のレバレッジは最大$max×です。';
  }

  @override
  String get hlCrossMarginUnavailable => 'この注文では共有残高を利用できません。';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'この市場のポジションは$settingを使用しています。ここでの注文も同じ設定を使う必要があります。';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'この市場の未約定注文は$settingを使用しています。ここでの注文も同じ設定を使う必要があります。';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'この市場のレバレッジを確認できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get hlLeverageSettingChecking => 'この市場のレバレッジを確認しています。';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return '$leverage×では、不利な方向に約$pct%動くと全額を失います。';
  }

  @override
  String get hlLeverageSharedLine =>
      '共有残高では、このポジションの損失がこの金額だけでなく、投資にある残りの資金にも及ぶ可能性があります。';

  @override
  String get hlLeverageLockedPosition => 'この市場の保有ポジションで設定されています。';

  @override
  String get hlLeverageLockedOrders => 'この市場の未約定注文で設定されています。';

  @override
  String get hlExpoLeveragedPosition =>
      'このポジションはレバレッジを使用しているため、ここでは縮小または決済のみ可能です。';

  @override
  String get webBiometricOfferBody => '次回からPINを入力せずにKuteを開けます。PINも引き続き使えます。';

  @override
  String get webBiometricOfferFailed =>
      'このブラウザではオンにできませんでした。PINで引き続きKuteを開けます。';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return '$methodでKuteを開く';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'PINの代わりに、ウォレットと同じ$methodを使います。新しいパスキーは作成されません。';
  }

  @override
  String get webBiometricBrowserPasskeyTitle => 'このブラウザ用にパスキーを保存しますか？';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'オンにすると、このブラウザ用のパスキーがパスワードマネージャーに保存されます。Kuteを開けるのはこのブラウザだけで、PINも引き続き使えます。';

  @override
  String get hlExpoNothingToReduce => 'この注文で縮小できるポジションがありません。';

  @override
  String get hlRejectNoAccount => '取引に使える資金がまだありません。この注文を出す前に資金を追加してください。';

  @override
  String get hlExpoPositionUnknown =>
      'この市場でのポジションを確認できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get hlProtectStopBelowPrice =>
      'ストップロスは現在の価格より下に設定してください。そうしないとすぐにポジションが決済されます。';

  @override
  String get hlProtectStopAbovePrice =>
      'ストップロスは現在の価格より上に設定してください。そうしないとすぐにポジションが決済されます。';

  @override
  String get hlProtectTakeAbovePrice =>
      'テイクプロフィットは現在の価格より上に設定してください。そうしないとすぐにポジションが決済されます。';

  @override
  String get hlProtectTakeBelowPrice =>
      'テイクプロフィットは現在の価格より下に設定してください。そうしないとすぐにポジションが決済されます。';

  @override
  String get hlProtectLimitAtOrBelowTrigger => '指値はトリガー価格以下に設定してください。';

  @override
  String get hlProtectLimitAtOrAboveTrigger => '指値はトリガー価格以上に設定してください。';

  @override
  String get hlProtectStopPastLiquidation =>
      'このストップは清算価格を超えています。発動する前にポジションが清算されます。';

  @override
  String get hlProtectLimitFillsNow =>
      'この価格は市場価格を超えています。すぐに約定し、高いテイカー手数料がかかります。';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return '全額決済すると、このポジションのストップ注文とテイクプロフィット注文($count件)も取り消されます。';
  }

  @override
  String get hlProtectOrdersCancelledRow => '取り消した保護注文';

  @override
  String get hlProtectOrdersNotCancelledRow => '未取消の保護注文';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'ストップ注文とテイクプロフィット注文を取り消せませんでした。新しいポジションを決済しないよう、注文画面で取り消してください。';

  @override
  String get hlProtectReplaceCancelFailed =>
      '新しいストップロスは発注されましたが、古いものを取り消せませんでした。注文画面で取り消してください。';

  @override
  String hlProtectExistingStop(String price) {
    return 'このポジションには$priceのストップロスがすでにあります。置き換える場合、古い注文は新しい注文の発注後に取り消されます。';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'このポジションにはストップロスがすでに$count件あります。置き換える場合、古い注文は新しい注文の発注後に取り消されます。';
  }

  @override
  String get hlProtectReplaceStop => '置き換える';

  @override
  String get hlProtectAddStop => 'もう1つ追加';

  @override
  String get hlProtectCancelAllTitle => 'すべての注文を取り消しますか？';

  @override
  String hlProtectCancelAllCount(int count) {
    return '未約定の注文がすべて取り消されます($count件)。';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return '未約定の注文がすべて取り消されます($count件、うちポジションを保護する注文$stops件)。';
  }

  @override
  String get hlProtectCancelAllPredictionsToo => 'Predictionsの注文も取り消されます。';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '残り$left / $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent%約定';
  }

  @override
  String get hlProtectTrailPending =>
      'このマーケットでの直近のトレーリングストップはまだ確認されていません。未約定の注文を確認してください。2つ目の注文は送信されていません。';

  @override
  String hlProtectStopAt(String price) {
    return 'ストップ $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'この注文を取り消しますか？';

  @override
  String get totalBalance => '総残高';

  @override
  String get or => 'または';

  @override
  String get recoverAccount => 'アカウントを復元';

  @override
  String get recoverPickWalletOne => 'このウォレットを復元しますか？';

  @override
  String get recoverPickWalletMany => '復元するウォレットを選択';

  @override
  String get setPin => 'PINを設定';

  @override
  String get unlock => 'ロック解除';

  @override
  String get exchange => '両替';

  @override
  String get pay => '支払う';

  @override
  String get home => 'ホーム';

  @override
  String get analytics => '分析';

  @override
  String get currency => '通貨';

  @override
  String get language => '言語';

  @override
  String get bitcoinUnit => 'ビットコインの単位';

  @override
  String get deleteWallet => 'ウォレットを削除';

  @override
  String get receiving => '受取中';

  @override
  String get sending => '送金中';

  @override
  String get portuguese => 'ポルトガル語';

  @override
  String get english => '英語';

  @override
  String get assets => '資産';

  @override
  String get comingSoon => '近日公開';

  @override
  String get swap => 'スワップ';

  @override
  String get receive => '受け取る';

  @override
  String get fastest => '最速';

  @override
  String get paste => '貼り付け';

  @override
  String get flash => 'ライト';

  @override
  String get sent => '送金済み';

  @override
  String get received => '受取済み';

  @override
  String get fee => '手数料';

  @override
  String get allTransactions => 'すべての取引';

  @override
  String get confirm => '確認';

  @override
  String get cancel => 'キャンセル';

  @override
  String get yes => 'はい';

  @override
  String get outgoing => '送金';

  @override
  String get incoming => '受取';

  @override
  String get multiple => '複数';

  @override
  String get amount => '金額';

  @override
  String get type => '種類';

  @override
  String get invoice => 'インボイス';

  @override
  String get pleaseAuthenticateToOpenTheApp => 'アプリを開くには認証してください';

  @override
  String get invalidAddress => '無効なアドレス';

  @override
  String get transactionSent => '送金しました';

  @override
  String get transactionReceived => '受け取りました';

  @override
  String get unconfirmed => '未承認';

  @override
  String get confirmed => '承認済み';

  @override
  String get unknown => '不明';

  @override
  String get burn => 'バーン';

  @override
  String get settings => '設定';

  @override
  String get swaps => '交換';

  @override
  String get orderId => '注文ID';

  @override
  String get receivedAt => '受取日時';

  @override
  String get sendTransaction => 'トランザクションを送信';

  @override
  String get status => 'ステータス';

  @override
  String get confirmations => '承認数';

  @override
  String get needed => '必要';

  @override
  String get processing => '処理中';

  @override
  String get done => '完了';

  @override
  String get error => 'エラー';

  @override
  String get details => '詳細';

  @override
  String get days => '日';

  @override
  String get weeks => '週';

  @override
  String get amountIsTooSmall => '金額が少なすぎます';

  @override
  String get deleted => '削除済み';

  @override
  String get delete => '削除';

  @override
  String get claimed => '受取済み';

  @override
  String get claim => '受け取る';

  @override
  String get currentBalance => '現在の残高';

  @override
  String get addressCopiedToClipboard => 'アドレスをクリップボードにコピーしました';

  @override
  String get refund => '返金';

  @override
  String get custom => 'カスタム';

  @override
  String get spending => '支払い用';

  @override
  String get income => '収入';

  @override
  String get words => '語';

  @override
  String get word => '単語';

  @override
  String get backupWallet => 'ウォレットをバックアップ';

  @override
  String get verify => '確認';

  @override
  String get incorrectSelectionsPleaseTryAgain => '選択が正しくありません。もう一度お試しください。';

  @override
  String get balance => '残高';

  @override
  String get today => ' 今日';

  @override
  String get skip => 'スキップ';

  @override
  String get send => '送金';

  @override
  String get change => '変動';

  @override
  String get services => 'サービス';

  @override
  String get wallets => 'ウォレット';

  @override
  String get security => 'セキュリティ';

  @override
  String get logout => 'ログアウト';

  @override
  String get networkFee => 'ネットワーク手数料';

  @override
  String get failed => '失敗';

  @override
  String get retry => '再試行';

  @override
  String get createWallet => 'ウォレットを作成';

  @override
  String get dashboards => 'ダッシュボード';

  @override
  String get charts => 'チャート';

  @override
  String get history => '履歴';

  @override
  String get transactionDetails => '取引の詳細';

  @override
  String get date => '日付';

  @override
  String get pending => '保留中';

  @override
  String get origin => '送金元';

  @override
  String get name => '名前';

  @override
  String get completed => '完了';

  @override
  String get instant => '即時';

  @override
  String get openSupportChat => 'サポートチャットを開く';

  @override
  String get paymentId => '支払いID';

  @override
  String get welcome => 'ようこそ、';

  @override
  String get dailyLimit => '1日の上限';

  @override
  String get recover => '復元';

  @override
  String get affiliate => 'アフィリエイト';

  @override
  String get share => '共有';

  @override
  String get copy => 'コピー';

  @override
  String get silver => 'シルバー';

  @override
  String get gold => 'ゴールド';

  @override
  String get registered => '登録済み：';

  @override
  String get submit => '送信';

  @override
  String get affiliateCode => 'アフィリエイトコード';

  @override
  String get close => '閉じる';

  @override
  String get insufficientFunds => '資金が不足しています';

  @override
  String get waiting => '待機中';

  @override
  String get amounts => '金額';

  @override
  String get fees => '手数料';

  @override
  String get awaitingPayment => '支払い待ち';

  @override
  String get about => '概要';

  @override
  String get paymentReceived => '支払いを受け取りました';

  @override
  String get totalFees => '手数料合計';

  @override
  String get confirmPin => 'PINを確認';

  @override
  String get pinsDoNotMatch => 'PINが一致しません';

  @override
  String get attemptsRemaining => '回の試行が残っています';

  @override
  String get support => 'サポート';

  @override
  String get price => '価格：';

  @override
  String get register => '登録';

  @override
  String get bitcoin => 'ビットコイン';

  @override
  String get username => 'ユーザー名';

  @override
  String get payments => '件の支払い';

  @override
  String get migrate => '移行';

  @override
  String get invalidInput => '無効な入力';

  @override
  String get warning => '警告';

  @override
  String get information => '情報';

  @override
  String get fromAsset => '交換元の資産';

  @override
  String get toAsset => '交換先の資産';

  @override
  String get providerFee => 'プロバイダー手数料';

  @override
  String get networkFee2 => 'ネットワーク手数料';

  @override
  String get minAmount => '最小金額';

  @override
  String get price2 => '価格';

  @override
  String get feeRate => '手数料率';

  @override
  String get loading => '読み込み中...';

  @override
  String get buy => '購入';

  @override
  String get sell => '売却';

  @override
  String get deposit => '入金';

  @override
  String get serviceFee => 'サービス手数料';

  @override
  String get store => 'ストア';

  @override
  String get paymentStatus => '支払いステータス';

  @override
  String get paid => '支払い済み';

  @override
  String get asset => '資産';

  @override
  String get recipient => '受取人';

  @override
  String get confirmation => '確認';

  @override
  String get transactionId => 'トランザクションID';

  @override
  String get copied => 'コピーしました';

  @override
  String get blocks => 'ブロック';

  @override
  String get purchase => '購入';

  @override
  String get purchaseBitcoin => 'ビットコインを購入';

  @override
  String get next => '次へ';

  @override
  String get accounts => 'アカウント';

  @override
  String get searchAction => '検索';

  @override
  String get all => 'すべて';

  @override
  String get confirmTransaction => '取引を確認';

  @override
  String get syncing => '同期中';

  @override
  String get online => 'オンライン';

  @override
  String get offline => 'オフライン';

  @override
  String get transactions => '取引';

  @override
  String get optional => '（任意）';

  @override
  String get recipientAddress => '受取人のアドレス';

  @override
  String get variation => '変動';

  @override
  String get chatWithSupport => 'サポートとチャット';

  @override
  String get id => 'ID';

  @override
  String get from => '送金元';

  @override
  String get to => '送金先';

  @override
  String get paymentMethod => '支払い方法';

  @override
  String get provider => 'プロバイダー';

  @override
  String get sync => '同期';

  @override
  String get min => '最小';

  @override
  String get max => '最大';

  @override
  String get amountUseMaximum => '最大額を使う';

  @override
  String get serviceFee2 => 'サービス手数料';

  @override
  String get backupCompleted => 'バックアップ完了';

  @override
  String get waitingForDeposit => '入金待ち';

  @override
  String get refundInProgress => '返金処理中';

  @override
  String get shift => 'シフト';

  @override
  String get expiresAt => '有効期限';

  @override
  String get coin => 'コイン';

  @override
  String get network => 'ネットワーク';

  @override
  String get address => 'アドレス';

  @override
  String get memo => 'メモ';

  @override
  String get networkFeeUsd => 'ネットワーク手数料（USD）';

  @override
  String get save => '保存';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get expired => '期限切れ';

  @override
  String get receiveAddress => '受取アドレス';

  @override
  String get mandatory => '（必須）';

  @override
  String get refreshing => '更新中';

  @override
  String get release => 'リリース';

  @override
  String get insufficientBalance => '残高が不足しています';

  @override
  String get welcomeBack => 'おかえりなさい';

  @override
  String get forgotPin2 => 'PINをお忘れですか？';

  @override
  String get biometricUnlock => '生体認証でロック解除';

  @override
  String get createAPin => 'PINを作成';

  @override
  String get confirmYourPin => 'PINを確認';

  @override
  String get depositAddress => '入金アドレス';

  @override
  String get rate => 'レート';

  @override
  String get marketData => 'マーケットデータ';

  @override
  String get swapInitiated => '交換を開始しました';

  @override
  String get reverse => '反転';

  @override
  String get refunded => '返金済み';

  @override
  String get comment => 'コメント';

  @override
  String get pleaseEnterAValidAmount => '有効な金額を入力してください';

  @override
  String get usernameUpdatedSuccessfully => 'ユーザー名を更新しました';

  @override
  String get editUsername => 'ユーザー名を編集';

  @override
  String get editLightningAddress => 'Lightningアドレスを編集';

  @override
  String get pleaseEnterAUsername => 'ユーザー名を入力してください。';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get usernameAlreadyExists => 'このユーザー名は既に使用されています';

  @override
  String get anErrorOccurredPleaseTryAgain => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get paymentPending => '支払い保留中';

  @override
  String get expires => '有効期限';

  @override
  String get description => '説明';

  @override
  String get onChainTxid => 'オンチェーンTXID';

  @override
  String get paymentHash => 'ペイメントハッシュ';

  @override
  String get sendTx => '送信';

  @override
  String get verifyBackup => 'バックアップを確認';

  @override
  String get slow => '低速';

  @override
  String get fast => '高速';

  @override
  String get edit => '編集';

  @override
  String get transactionIdCopied => 'トランザクションIDをコピーしました';

  @override
  String get quoting => '見積もり中';

  @override
  String get valuation => '評価額';

  @override
  String get allocation => '配分';

  @override
  String get checking => '確認中...';

  @override
  String get comingSoon2 => '近日公開';

  @override
  String get sendTo => '送金先';

  @override
  String get quoteExpired => '見積もりの有効期限が切れました';

  @override
  String get account => 'アカウント';

  @override
  String get actionRequired => '対応が必要です';

  @override
  String get activeWallet => '使用中のウォレット';

  @override
  String get activity => 'アクティビティ';

  @override
  String get addressCopied => 'アドレスをコピーしました';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'アドレスが一致しません。Jadeに表示されたアドレスが一致しません。';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'アドレスが一致しません。Ledgerに表示されたアドレスが一致しません。';

  @override
  String get addressVerifiedOnJade => 'Jadeでアドレスを確認しました';

  @override
  String get addressVerifiedOnLedger => 'Ledgerでアドレスを確認しました';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'デバイスがトランザクションに署名したら、表示される署名済みQRコードをスキャンしてください。';

  @override
  String get appPin => 'アプリのPIN';

  @override
  String get appearance => '外観';

  @override
  String get available => '利用可能';

  @override
  String get avg => '平均';

  @override
  String get btc => 'BTC';

  @override
  String get back => '戻る';

  @override
  String get bitcoinAddress => 'ビットコインアドレス';

  @override
  String get bitcoinNetwork => 'ビットコインネットワーク';

  @override
  String get bitcoinLightningSpark => 'ビットコイン、Lightning、Spark';

  @override
  String get blockHeight => 'ブロック高';

  @override
  String get buys => '購入';

  @override
  String get changeUnlockCode => 'ロック解除コードを変更';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'レポートに含めるウォレットを選択してください。';

  @override
  String get claimDeposit => '入金を受け取る';

  @override
  String get clear => 'クリア';

  @override
  String get confirmClaim => '受け取りを確認';

  @override
  String get connectSign => '接続して署名';

  @override
  String get continueLabel => '続ける';

  @override
  String get createdAt => '作成日時';

  @override
  String get creatingWallet => 'ウォレットを作成中...';

  @override
  String get currentWallet => '現在のウォレット';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get deselectAll => 'すべて選択解除';

  @override
  String get destinationNetwork => '送金先ネットワーク';

  @override
  String get displayCurrency => '表示通貨';

  @override
  String get electrumNode => 'ビットコインサーバー';

  @override
  String get encrypted => '暗号化済み';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'ノードが稼働していることを確認してください。正しくないノードでは誤った残高が表示される場合があります。';

  @override
  String get enterAmount => '金額を入力してください。';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return '$assetCodeアドレスを入力';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'JadeデバイスでPINを入力してください...';

  @override
  String get errorLoadingUtxos => 'コインを読み込めませんでした';

  @override
  String get errorLoadingData => 'データの読み込みエラー';

  @override
  String get errorLoadingPriceData => '価格データの読み込みエラー';

  @override
  String get export => 'エクスポート';

  @override
  String get exportPeriod => '期間';

  @override
  String get exportPeriodAllTime => '全期間';

  @override
  String get exportPeriodThisYear => '今年';

  @override
  String get exportPeriodLastYear => '昨年';

  @override
  String get exportPeriodLast90Days => '過去90日間';

  @override
  String get exportOrientationOnly =>
      'このレポートは個人的な参考用です。税務書類ではなく、不完全または不正確な場合があります。';

  @override
  String get exportActivitySubtitle => 'ウォレット、投資、予測のアクティビティをPDFレポートまたはCSVで出力';

  @override
  String get exportTransactionsSheetTitle => '取引をエクスポート';

  @override
  String get exported => 'エクスポート済み';

  @override
  String get failedToGetAddress => 'アドレスを取得できませんでした';

  @override
  String get failedToLoadUtxos => 'コインを読み込めませんでした';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      '速いほど手数料が高く、遅いほど安くなりますが時間がかかります。';

  @override
  String get feeRate2 => '手数料率';

  @override
  String get hlMarketInvestCta => '投資する';

  @override
  String get financials => '財務';

  @override
  String get createAccount => 'アカウントを作成';

  @override
  String get startTaglineLead => '変化は';

  @override
  String get startTaglineAccent => 'あなたから。';

  @override
  String get goBack => '戻る';

  @override
  String get gotIt => 'OK';

  @override
  String get howItWorks2 => '仕組み';

  @override
  String get importSignedFile => '署名済みファイルをインポート';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'SDカードから署名済みファイルをインポートしてください。';

  @override
  String get incorrectPin => 'PINが正しくありません';

  @override
  String get inputsOutputs => 'インプット / アウトプット';

  @override
  String get insufficientBalanceForFees => '手数料分の残高が不足しています';

  @override
  String get invalidAddressOrAmount => 'アドレスまたは金額が無効です';

  @override
  String get liquidity => '流動性';

  @override
  String get lastUpdated => '最終更新';

  @override
  String get lastAttemptWalletWillBeErased => '最後の試行です。失敗するとウォレットが消去されます。';

  @override
  String get lightMode => 'ライトモード';

  @override
  String get lightningBitcoin => 'Lightningビットコイン';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      '署名デバイスでファイルを読み込み、トランザクションを承認してください。';

  @override
  String get mustBe6Digits => '6桁で入力してください';

  @override
  String get netFlow => '純流入';

  @override
  String get networkSpeed => 'ネットワーク速度';

  @override
  String get feeEstimateUnavailable =>
      '手数料の見積もりを取得できません。再試行するか、手数料をカスタム設定してください。';

  @override
  String get feeRatesStale => '現在、リアルタイムの手数料率を取得できません。直近の推定値を表示しています。';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => '詳細設定';

  @override
  String customFeeActive(String rate) {
    return 'カスタム手数料：$rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のコインを選択中',
      one: '1枚のコインを選択中',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => '送金額';

  @override
  String get coinSelectionEstimatedFee => '推定手数料';

  @override
  String get coinSelectionEnough => '支払いとネットワーク手数料をまかなえます。';

  @override
  String get coinSelectionNotEnough => 'まだ足りません。さらにコインを選択してください。';

  @override
  String get coinSelectionAutomaticHint => '自動選択ではコインが自動的に選ばれます。';

  @override
  String get coinSelectionDrainHint => '選択したコインはすべて全額送金されます。';

  @override
  String get noUtxosAvailable => '利用できるコインがありません';

  @override
  String get noActiveWalletFound => '使用中のウォレットが見つかりません。';

  @override
  String get noPriceDataForThisRange => 'この期間の価格データはありません';

  @override
  String get noResults => '結果がありません';

  @override
  String get noTransactionSelected => '取引が選択されていません';

  @override
  String get noTransactionsToExport => 'エクスポートする取引がありません';

  @override
  String get noWalletSelected => 'ウォレットが選択されていません';

  @override
  String get nodeId => 'ノードID';

  @override
  String get notAvailable => '利用不可';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      '使用できるのは小文字の英字、数字、「._-」のみです。';

  @override
  String get out => '出金';

  @override
  String get overview => '概要';

  @override
  String get pasteSignedTransactionHere => '署名済みトランザクションをここに貼り付け...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      '署名済みトランザクションを下に貼り付けて送信してください。';

  @override
  String get pleaseEnterAWalletName => 'ウォレット名を入力してください';

  @override
  String get pleaseEnterAnAddress => 'アドレスを入力してください。';

  @override
  String get pleaseSetUpYourPinFirst => '先にPINを設定してください';

  @override
  String get popular => '人気';

  @override
  String get preferences => '環境設定';

  @override
  String get preimage => 'プリイメージ';

  @override
  String get private => '非公開';

  @override
  String get receiveBitcoin => 'ビットコインを受け取る';

  @override
  String get refunding => '返金中';

  @override
  String get refundingDeposit => '入金を返金中';

  @override
  String get rename => '名前を変更';

  @override
  String get renameWallet => 'ウォレット名を変更';

  @override
  String get requirements => '要件：';

  @override
  String get scan => 'スキャン';

  @override
  String get scanSignedQr => '署名済みQRをスキャン';

  @override
  String get seeAll => 'すべて表示';

  @override
  String get selectAll => 'すべて選択';

  @override
  String get selectADateRange => '期間を選択してください。';

  @override
  String get selectTheCorrectWordForEachPosition2 => '各位置の正しい単語を選択してください';

  @override
  String get sells => '売却';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      '署名済みトランザクションが元の内容と一致しません。安全のためブロードキャストを中止しました。';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'このQRコードを署名デバイスに見せ、すべてのフレームをスキャンさせてください。';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      '外部ツールまたはデバイスでトランザクションに署名してください。';

  @override
  String get sparkTransfer => 'Spark送金';

  @override
  String get split => '分割';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      '下をタップして接続してください。必要に応じてBitcoinアプリを開くよう求められます。';

  @override
  String get technicalDetails => '技術的な詳細';

  @override
  String get timestamp => 'タイムスタンプ';

  @override
  String get total => '合計';

  @override
  String get totalFee => '手数料合計';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount 利用可能';
  }

  @override
  String get trackAddress => 'アドレスを追跡';

  @override
  String get trading => '投資';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Jadeの電源を入れ、Bluetoothを有効にしてください。';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => '未受取の入金';

  @override
  String get verifyYourBackup => 'バックアップを確認';

  @override
  String get verifyOnJade => 'Jadeで確認';

  @override
  String get verifyOnLedger => 'Ledgerで確認';

  @override
  String get verifying => '確認中...';

  @override
  String get viewInMempool => 'Mempoolで表示';

  @override
  String get viewOnSparkScan => 'Spark Scanで表示';

  @override
  String get volume => '出来高';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'ウォレットを作成しました';

  @override
  String get walletName => 'ウォレット名';

  @override
  String get watchOnly => '閲覧専用';

  @override
  String get withdraw => '出金';

  @override
  String get youReceive => '受取額';

  @override
  String get youSend => '送金額';

  @override
  String get k10Min => '約10分';

  @override
  String get k30Min => '約30分';

  @override
  String get k60Min => '約60分';

  @override
  String get predictions => '予測';

  @override
  String get enterPinToContinue => '続けるにはPINを入力してください';

  @override
  String get verifyYourIdentity => '本人確認';

  @override
  String get restoreSecretsTitle => 'この端末でウォレットを復元';

  @override
  String get restoreSecretsBody =>
      '安全のため、ウォレットの鍵は以前の端末に残り、データと一緒には移行されません。ここで使い続けるには、各ウォレットを復元してください。';

  @override
  String get restoreNeedsRecovery => '復元が必要';

  @override
  String get restoreWalletRestored => '復元済み';

  @override
  String get restoreEnterPhrase => 'リカバリーフレーズを入力';

  @override
  String restorePhraseMatch(String walletName) {
    return 'これらの単語は$walletNameと一致します。';
  }

  @override
  String get restorePhraseMismatch => 'これらの単語は別のウォレットのものです。確認してもう一度お試しください。';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletNameには保存された確認情報がありません。これらの単語にはビットコインネットワーク上で$amountが保管されています。このウォレットに使用しますか？';
  }

  @override
  String get restoreBalanceUnknown => '不明な金額';

  @override
  String get restoreAddAsNewWallet => '新しいウォレットとして追加';

  @override
  String get restoreUseLegacyCopy => '保存済みのリカバリーコピーを使用';

  @override
  String restoreUsePasskey(String account) {
    return '$accountを使用';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kuteは$accountでこのウォレットを復元できませんでした。もう一度お試しください。';
  }

  @override
  String get restoreUsePhraseInstead => '代わりに12単語を使用';

  @override
  String get restoreStartFresh => '最初からやり直す';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'この端末からすべてのウォレットを削除するには「$word」と入力してください。';
  }

  @override
  String get restoreStartFreshWord => '削除';

  @override
  String get restoreWalletsAction => 'ウォレットを復元';

  @override
  String get seedUnavailableBanner => 'このウォレットはこの端末で復元する必要があります。';

  @override
  String get seedUnavailableAction => '復元';

  @override
  String get storageUnavailableTitle => '現在、Kuteは端末のセキュアストレージにアクセスできません。';

  @override
  String get storageUnavailableBody => 'ウォレットは安全です。しばらくしてからもう一度お試しください。';

  @override
  String get storageUnavailableRetry => '再試行';

  @override
  String get pinSheetLocked => 'PINの誤入力が多すぎます。Kuteは一時的にロックされています。';

  @override
  String get changePinBlocked =>
      '読み取れないウォレットがあるため、KuteはPINを変更できません。後でもう一度お試しください。';

  @override
  String get backupDoneDeviceBound =>
      '新しい端末でこのウォレットを復元するには12単語が必要です。端末のバックアップやデータ移行ではウォレットの鍵は引き継がれません。';

  @override
  String get walletsShowQr => 'QRコードを表示';

  @override
  String get seedHiddenWhileRecording => '画面収録中はリカバリーフレーズが非表示になります。';

  @override
  String get seedScreenshotWarning =>
      'リカバリーフレーズのスクリーンショットが撮影されました。ウォレットを安全に保つため、写真から削除してください。';

  @override
  String lockedForTime(String time) {
    return '$timeロック中';
  }

  @override
  String get customFee => 'カスタム手数料';

  @override
  String get setLabel => '設定';

  @override
  String get standard => '標準';

  @override
  String get sendRouteDetails => 'ルートの詳細';

  @override
  String get sendRouteDetailsSubtitle => '誰が資金を移動し、どこに届くか';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$network上の$asset';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn => 'このアドレスはどのネットワークのものですか？';

  @override
  String get sendTapToChoose => 'タップして選択';

  @override
  String get sendThisWalletCanOnlySendBitcoin => 'このウォレットはビットコインのみ送金できます。';

  @override
  String get sendWhereTo => '送金先は？';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'ネットワーク手数料（$speed）';
  }

  @override
  String get scanOnlyFromSpendingWallet => 'このコードは支払い用ウォレットからのみ支払えます。';

  @override
  String get scanAddressOnAnotherNetwork =>
      'このアドレスは別のネットワークのものです。次の画面でネットワークを選択してください。';

  @override
  String get hwUnsignedTransactionCopied => '未署名トランザクションをコピーしました';

  @override
  String get hwApproveOnLedger => 'Ledgerで承認してください';

  @override
  String get hwApproveOnJade => 'Jadeで承認してください';

  @override
  String get hwOtherWaysToSign => 'その他の署名方法';

  @override
  String get hwExportUnsignedTransactionStep =>
      '未署名トランザクションのファイルをSDカードまたはデバイスのストレージに保存してください。';

  @override
  String get hwSaveUnsignedTransaction => '未署名トランザクションを保存';

  @override
  String get hwCopyUnsignedTransactionStep =>
      '未署名トランザクションをコピーし、署名ツールに貼り付けてください。';

  @override
  String get hwCopyUnsignedTransaction => '未署名トランザクションをコピー';

  @override
  String get hwNerdFormat => '形式';

  @override
  String get hwNerdSize => 'サイズ';

  @override
  String hwNerdBytes(String count) {
    return '$countバイト';
  }

  @override
  String get hwNerdFingerprint => 'ウォレットのフィンガープリント';

  @override
  String get hwNerdUnsignedTransaction => '未署名トランザクション';

  @override
  String get qrHavingTroubleScanning => 'スキャンがうまくいきませんか？';

  @override
  String get qrCouldNotBuild => 'このトランザクションのQRコードを作成できませんでした。';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'このトランザクションは1つのQRコードには大きすぎます。アニメーションに切り替えると、署名デバイスが全$countフレームを自動でスキャンします。';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'このトランザクションは1つのQRコードには大きすぎます。代わりにアニメーションを使用してください。';

  @override
  String get sendApproveOnYourDeviceNext => '次にデバイスで承認します';

  @override
  String get sendPreparingTransaction => 'トランザクションを準備中…';

  @override
  String get sendDetectedLightningPayment => 'Lightning支払い';

  @override
  String get sendDetectedLightningAddress => 'Lightningアドレス';

  @override
  String get sendVerifiedByBranta => 'Brantaで確認済み';

  @override
  String get sendBrantaTampered =>
      'Brantaによると、このアドレスはすり替えられています。送金する前に受取人に確認してください。';

  @override
  String get sendDetectedBitcoinAddress => 'ビットコインアドレス';

  @override
  String get sendDetectedSpendingWalletAddress => '支払い用ウォレットのアドレス';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum形式のアドレス';

  @override
  String get sendDetectedSolanaAddress => 'Solanaアドレス';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$walletが他のウォレットと一緒に表示されるようになりました。';
  }

  @override
  String get sendCouldNotSend => '送金できませんでした。ウォレットから資金は移動していません。';

  @override
  String get sendCouldNotComplete => 'この送金を完了できませんでした。再試行する前にアクティビティを確認してください。';

  @override
  String get sendCouldNotEstimateFee => '手数料を見積もれませんでした。もう一度お試しください。';

  @override
  String get sendCouldNotPrepare =>
      'この支払いを準備できませんでした。金額とアドレスを確認して、もう一度お試しください。';

  @override
  String get scanCouldNotRead => 'コードを読み取れませんでした。もう一度お試しください。';

  @override
  String get scanSecretRefused =>
      'このコードはアドレスではなく、リカバリーフレーズまたは秘密鍵のようです。他人に見せないでください。';

  @override
  String get walletImportCouldNotImport => 'このウォレットをインポートできませんでした。もう一度お試しください。';

  @override
  String get receiveWithdrawalCouldNotClaim => 'この出金を受け取れませんでした。もう一度お試しください。';

  @override
  String get hwCouldNotReadSignedFile =>
      'ファイルを読み取れませんでした。署名済みトランザクションのファイルを選択して、もう一度お試しください。';

  @override
  String get hwCouldNotSignWithJade => 'Jadeで署名できませんでした。デバイスを確認して、もう一度お試しください。';

  @override
  String get jadeErrorWrongDevice =>
      'このJadeはこのウォレットとペアリングされたデバイスではありません。署名は行われていません。ペアリング済みのJadeを接続するか、ウォレットのマスターフィンガープリントを更新してこのJadeを再ペアリングしてください。';

  @override
  String get medium => '中速';

  @override
  String get claimFeeWarning => '手数料が入金額の半分を超えています';

  @override
  String get claimFeeExceedsDeposit => '手数料が入金額を超えています';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'ロング';

  @override
  String get shortLabel => 'ショート';

  @override
  String get upLabel => '上昇';

  @override
  String get downLabel => '下落';

  @override
  String get backUpBannerTitle => 'ウォレットをバックアップ';

  @override
  String get backUpBannerSubtitle => '端末を紛失した場合に備えて';

  @override
  String get backUpBannerAction => 'バックアップ';

  @override
  String get cancelOrder => '注文をキャンセル';

  @override
  String get requestRefund => '返金をリクエスト';

  @override
  String get unspent => '未使用';

  @override
  String get scanQrCode => 'QRコードをスキャン';

  @override
  String get importFile => 'ファイルをインポート';

  @override
  String get confirmImport => 'インポートを確認';

  @override
  String get openBitcoinApp => 'Bitcoinアプリを開く';

  @override
  String get addWallet => 'アカウントを追加';

  @override
  String get recoveryPhrase => 'リカバリーフレーズ';

  @override
  String get qrError => 'QRエラー';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => '方法';

  @override
  String get payout => '払い戻し額';

  @override
  String get maxSlippage => '最大スリッページ';

  @override
  String get tapToRetry => 'タップして再試行';

  @override
  String get resolved => '確定済み';

  @override
  String get bid => '買い';

  @override
  String get ask => '売り';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'エラー：$err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Ledgerは接続されていますが、Bitcoinアプリがまだ開かれていません。\\n\\nLedgerデバイスでBitcoinアプリを開いてから、「再試行」をタップしてください。';

  @override
  String get selectWalletType => 'ウォレットの種類を選択';

  @override
  String get chooseDeviceForXpub => 'このxpubを生成したデバイスを選択してください';

  @override
  String connectViaBluetooth(String device) {
    return 'Bluetoothで$deviceに接続';
  }

  @override
  String get scanBitcoinAddressQr => 'ビットコインアドレスのQRコードをスキャン';

  @override
  String get findBitcoinAddressToTrack => '追跡したいビットコインアドレスを用意してください。';

  @override
  String get tapToScanQrCode => '下をタップしてQRコードをスキャンしてください。';

  @override
  String get pasteBitcoinAddressFromClipboard => 'クリップボードからビットコインアドレスを貼り付け';

  @override
  String get searchPredictions => '予測を検索...';

  @override
  String get labelOptional => 'ラベル（任意）';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Jadeを接続';

  @override
  String get connectLedger => 'Ledgerを接続';

  @override
  String get target => '目標';

  @override
  String get attention => '注意';

  @override
  String get sdCard => 'SDカード';

  @override
  String get utxoDust => 'ダスト';

  @override
  String get coinMapAgeTitle => '経過期間';

  @override
  String get coinMapAgeDay => '1日未満';

  @override
  String get coinMapAgeMonth => '1か月未満';

  @override
  String get coinMapAgeYear => '1年未満';

  @override
  String get coinMapAgeOlder => '1年以上';

  @override
  String coinMapDustLegend(String sats) {
    return '$sats sats未満のダスト';
  }

  @override
  String get coinMapDustCoins => 'ダストコイン';

  @override
  String get coinMapSmallCoins => '少額のコイン';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count時間';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count日';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$countか月';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count年';
  }

  @override
  String get pinsDoNotMatchRetry => '一致しませんでした。もう一度入力してください。';

  @override
  String get referrerFriendInvitedYou => '友達から招待されました';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'あと$count人の友達を招待すると$rate%になります';
  }

  @override
  String get restoreReconnectDeviceRow => 'デバイスを再接続';

  @override
  String get restoreAddAddressAgainRow => 'アドレスを再追加';

  @override
  String get restoreImportWalletAgainRow => 'ウォレットを再インポート';

  @override
  String removeWalletTitle(String name) {
    return 'この端末から$nameを削除しますか？';
  }

  @override
  String get removeWalletHardwareBody => 'ビットコインはデバイス上に残ります。いつでも再追加できます。';

  @override
  String get removeWalletViewOnlyBody =>
      'Kuteにこのウォレットが表示されなくなります。資金の使用や移動は行われません。';

  @override
  String get removeWalletTrackedBody => 'Kuteはこのアドレスの追跡を停止します。資金の使用や移動は行われません。';

  @override
  String get removeWalletHotBody =>
      '復元するにはリカバリーフレーズが必要です。必ず書き留めてあることを確認してください。';

  @override
  String get removeWalletPasskeyBody => '作成時に使用したアカウントで後から再追加できます。';

  @override
  String get removeWalletAction => '削除';

  @override
  String get forgotPinTitle => 'PINをお忘れですか？';

  @override
  String get forgotPinBody => 'パスキーまたは12単語で再追加できます。';

  @override
  String get forgotPinAction => '削除してやり直す';

  @override
  String get walletTypeHardware => 'ハードウェアウォレット';

  @override
  String get walletTypeViewOnly => '閲覧専用';

  @override
  String get walletTypeTracked => '追跡中のアドレス';

  @override
  String get walletTypeBitcoin => 'ビットコインウォレット';

  @override
  String get walletTypeKute => 'Kuteウォレット';

  @override
  String get walletPublicKey => 'ウォレットの公開鍵';

  @override
  String get walletPublicKeyShowFull => '鍵全体を表示';

  @override
  String get sparkRecoveryNote =>
      'Sparkは、Kuteが残高を保管するビットコイン上の高速なレイヤーです。管理できるのはあなただけです。通常のビットコインウォレットでは、この単語から残高は表示されません。Kute、Wallet of Satoshi、BreezのGlowなど、Sparkに対応したウォレットで復元してください。';

  @override
  String get walletsNeverShareWordsPlain =>
      'これらの単語は絶対に共有しないでください。知っている人は誰でもこのウォレットの資産をすべて持ち出せます。';

  @override
  String get viewOnlyWalletTitle => '閲覧専用ウォレット';

  @override
  String get seedWordsViewOnlyNote =>
      'このウォレットは閲覧専用です。鍵がこの端末にないため、表示できるリカバリーフレーズはありません。';

  @override
  String get exportCollectingActivity => 'アクティビティを収集中';

  @override
  String get exportBuildingReport => 'レポートを作成中';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'サポート情報と技術的なオプション';

  @override
  String get settingsServerDefault => 'デフォルト';

  @override
  String get settingsServerCustom => 'カスタム';

  @override
  String get settingsServerCustomSubtitle => '独自のサーバー';

  @override
  String get settingsMoreServers => 'その他のサーバー';

  @override
  String get settingsServerAddress => 'サーバーアドレス';

  @override
  String get settingsServerAddressExample => '例：electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'electrum.example.com:50002 のようなサーバーアドレス、またはhttpsアドレスを入力してください。';

  @override
  String get importScanQrDescription => 'デバイスに表示されたQRコードをスキャン';

  @override
  String get importFileDescription => 'デバイスからエクスポートしたファイルを読み込む';

  @override
  String get importPasteDescription => 'ここに鍵を貼り付け';

  @override
  String get importPasteHint => 'デバイスの公開鍵を貼り付け';

  @override
  String get importKeyLooksGood => '問題ありません';

  @override
  String get importCustomPath => 'カスタム';

  @override
  String get importWhereIsQr => 'QRコードはどこにありますか？';

  @override
  String get scannerKeepInFrame => 'コードを枠内に収めてください';

  @override
  String get trackAddressPasteHint => 'ビットコインアドレスを貼り付け';

  @override
  String get trackAddressWatchOnlyNote => 'このアドレスは閲覧できますが、送金はできません。';

  @override
  String get trackAddressHeroTitle => 'ビットコインアドレスを追跡';

  @override
  String get trackAddressHeroSubtitle => 'Kuteで残高とアクティビティを確認できます。';

  @override
  String get settingsBackupAndRecovery => 'バックアップと復元';

  @override
  String get settingsBackupAndRecoverySubtitle => 'リカバリーフレーズを表示';

  @override
  String get recoveryPhraseCopied => 'リカバリーフレーズをコピーしました。クリップボードは60秒後に消去されます。';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return '$walletNameのリカバリーフレーズを表示できませんでした。もう一度お試しください。';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'リカバリーフレーズを読み込めませんでした。もう一度お試しください。';

  @override
  String get enterPinToViewRecoveryPhrase => 'リカバリーフレーズを表示するにはPINを入力してください';

  @override
  String get recoveryPhraseInvalid =>
      'これらの単語は有効なリカバリーフレーズではありません。各単語を確認してもう一度お試しください。';

  @override
  String get recoverWithRecoveryPhrase => 'ウォレットを復元するにはリカバリーフレーズを入力してください。';

  @override
  String get recoveryPhraseSectionLabel => 'リカバリーフレーズ';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'ウォレットが見つかりませんでした。もう一度試すか、12個の単語でログインしてください。';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'このウォレットを開けませんでした。もう一度試すか、12個の単語でログインしてください。';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'ウォレットが見つかりませんでした。代わりに12個の単語でログインしてください。';

  @override
  String passkeyChoiceTitle(String method) {
    return '$methodでロック解除';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'ウォレットを設定';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kuteは$methodでウォレットを保護します。書き留める必要はありません。';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return '$methodを使用';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'ログイン情報は$accountに保存されます。そのアカウントがあれば、新しい端末でも再びアクセスできます。';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Appleアカウント';

  @override
  String get passkeyChoiceGoogleAccount => 'Googleアカウント';

  @override
  String get passkeyChoiceCancelled => '設定をキャンセルしました。何も作成されていません。';

  @override
  String get passkeyBackupSyncing => 'バックアップを同期しています…';

  @override
  String get passkeyFinishBackupTitle => 'このウォレットの保存を完了';

  @override
  String get passkeyFinishBackupSubtitle => '保存されるのは名前だけで、鍵は共有されません';

  @override
  String get passkeyFinishBackupBody =>
      'パスキーで確認すると、このウォレットの名前が保存され、新しい端末で見つけられるようになります。鍵が共有されることはありません。';

  @override
  String get passkeyFinishBackupFailed =>
      'このウォレットの名前を保存できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get passkeyCreateNewTitle => 'パスキーが見つかりません';

  @override
  String passkeyCreateNewBody(String method) {
    return '何も作成されませんでした。代わりに$methodでこのウォレット用の新しいパスキーを作成しますか？';
  }

  @override
  String get passkeyCreateNewAction => '新しいパスキーを作成';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$methodを設定できませんでした。代わりにリカバリーワードでウォレットを作成しました。';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => '指紋認証';

  @override
  String get biometricFaceUnlock => '顔認証';

  @override
  String get confirmationAddressTracked => 'アドレスを追加しました';

  @override
  String get errorCopyCreateWallet => 'ウォレットを作成できませんでした。もう一度お試しください。';

  @override
  String get errorCopySetPin => 'PINを保存できませんでした。もう一度お試しください。';

  @override
  String get errorCopyUnlock => 'Kuteのロックを解除できませんでした。もう一度お試しください。';

  @override
  String get errorCopyRecoverWallet => 'このウォレットを復元できませんでした。単語を確認してもう一度お試しください。';

  @override
  String get errorCopyImportWallet => 'このウォレットを追加できませんでした。もう一度お試しください。';

  @override
  String get errorCopyTrackAddress => 'このアドレスを追加できませんでした。もう一度お試しください。';

  @override
  String get errorCopyReadFile => 'ファイルを読み取れませんでした。もう一度お試しください。';

  @override
  String get errorCopyExport => 'レポートを作成できませんでした。もう一度お試しください。';

  @override
  String get errorCopyChangePin => 'PINを更新できませんでした。もう一度お試しください。';

  @override
  String get restoreWriteFailedPlain =>
      'Kuteはこの端末にウォレットを保存できませんでした。何も削除されていません。もう一度お試しください。';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'このルートは一時的に利用できません。後でもう一度お試しください。';

  @override
  String get pleaseSetUpPINFirst => '先にPINを設定してください';

  @override
  String connectingToDevice(String device) {
    return '$deviceに接続中...';
  }

  @override
  String get failedToRetrieveWalletData => 'ウォレットデータを取得できませんでした。';

  @override
  String get enterPINOnJadeDevice => 'JadeデバイスでPINを入力してください...';

  @override
  String get orderCancelled => '注文をキャンセルしました';

  @override
  String get cannotSellTokenUnavailable => '売却できません：トークンIDを取得できません';

  @override
  String soldShares(String shares, String outcome) {
    return '$outcomeを$sharesシェア売却しました';
  }

  @override
  String get loadingAccount => 'アカウントを読み込み中...';

  @override
  String get outcomeNotAvailable => 'この結果はまだ取引できません。';

  @override
  String orderPlaced(String shares, String outcome) {
    return '注文しました：$outcome $sharesシェア';
  }

  @override
  String get tradingUnavailableRegion =>
      'お使いのインターネット接続の地域では取引が制限されています。実際の所在地と異なる場合は、VPNの設定を確認してください。';

  @override
  String get ohlcOpen => '始値：';

  @override
  String get ohlcHigh => '高値：';

  @override
  String get ohlcLow => '安値：';

  @override
  String get ohlcClose => '終値：';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'あなたについて少し教えてください';

  @override
  String get betaSurveySubtitle => 'あなたに合ったKuteにするために役立てます。回答は任意です。';

  @override
  String get betaSurveyGender => '性別';

  @override
  String get betaSurveyMale => '男性';

  @override
  String get betaSurveyFemale => '女性';

  @override
  String get betaSurveyAge => '年齢層';

  @override
  String get betaSurveyContinue => '続ける';

  @override
  String get betaSurveySkip => 'このステップをスキップ';

  @override
  String cashAppMinPerOrder(String amount) {
    return '1回の注文の最小額は$amountです。';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return '1回の注文の最大額は$amountです。';
  }

  @override
  String get cashAppWaitingPayment => 'お支払いを待っています';

  @override
  String get cashAppScanInvoice => 'または、任意のLightningウォレットでインボイスをスキャンしてください。';

  @override
  String get cashAppCopyInvoice => 'インボイスをコピー';

  @override
  String get cashAppInvoiceCopied => 'インボイスをコピーしました';

  @override
  String get cashAppWaitingForApp => 'Cash Appを待っています';

  @override
  String get cashAppOpenAgain => 'Cash Appをもう一度開く';

  @override
  String get cashAppRefundNote => 'すでに支払い済みの場合、その金額は返金されます。';

  @override
  String get cashAppPaymentWindowEnded => '支払い期限が終了しました';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      '支払い期限が終了しました。最終ステータスを確認しています。';

  @override
  String get cashAppCheckStatus => 'ステータスを確認';

  @override
  String get cashAppCreateNewPurchase => '新しい購入を作成';

  @override
  String get cashAppPreviousPurchaseTracked =>
      '前回の購入はアクティビティに残ります。すでに送金された支払いも引き続き追跡されます。';

  @override
  String get cashAppCancelPurchase => '購入をキャンセル';

  @override
  String get cashAppCancelPurchaseTitle => 'この購入をキャンセルしますか？';

  @override
  String get cashAppCancelPurchaseBody =>
      'インボイスはアクティビティから削除され、今後この購入への支払いは想定されません。Cash Appで支払いを送金していない場合のみキャンセルしてください。すでに送金された支払いは引き続き届きます。';

  @override
  String get cashAppKeepPurchase => 'キャンセルしない';

  @override
  String get cashAppPurchaseCancelled => '購入をキャンセルしました';

  @override
  String get cashAppInvoice => 'Cash Appインボイス';

  @override
  String get cashAppBitcoinPurchased => 'ビットコインを購入しました';

  @override
  String get cashAppDollarsPurchased => 'ドルを購入しました';

  @override
  String coldWalletAddressUnavailable(String name) {
    return '$nameの受取アドレスを取得できませんでした。もう一度お試しください。';
  }

  @override
  String get openCashApp => 'Cash Appを開く';

  @override
  String get purchaseProcessing => '購入を処理中...';

  @override
  String get purchaseFailed => '購入に失敗しました';

  @override
  String get tryAgain => '再試行';

  @override
  String get shareLink => '共有';

  @override
  String get deletePayLink => '削除';

  @override
  String get receiveInto => '受取先';

  @override
  String get receiveScanOrShareSubtitle => 'このコードをスキャンまたは共有して支払いを受け取りましょう。';

  @override
  String get receiveSyncingWalletCaption => 'ウォレットを同期中です。まもなくアドレスが表示されます。';

  @override
  String get receiveBeneficiary => '受取人';

  @override
  String get receiveFailedToGetRate => 'レートを取得できませんでした';

  @override
  String get receiveNetworkErrorTapToRetry => 'ネットワークエラー。タップして再試行してください。';

  @override
  String get receiveUsdcWalletNotReady =>
      '予測アカウントはまだ準備中です。しばらくしてからもう一度お試しください。';

  @override
  String get receiveConnectionFailed => '接続に失敗しました。';

  @override
  String get receiveAuthenticationFailed => '認証に失敗しました。';

  @override
  String get receiveFailedToVerifyAddressOnJade => 'Jadeでアドレスを確認できませんでした。';

  @override
  String get receivePickANewHandle => '支払いを受け取るための新しいハンドルを選んでください。';

  @override
  String get receiveQrFormatUnified => '統合';

  @override
  String get receiveQrFormatBitcoinOnly => 'ビットコインのみ';

  @override
  String get receiveQrFormatLightningOnly => 'Lightningのみ';

  @override
  String get receiveQrCodeLabel => 'QRコード';

  @override
  String get receiveCopyAndPaste => 'コピー＆ペースト';

  @override
  String get receiveSigningCancelledOrFailed => '署名がキャンセルされたか、失敗しました。';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'これらの詳細がデバイスの表示と一致することを確認してください。';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return '$amount $unitのビットコインを$addressに送金';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'QR PINをお使いの場合は、先にここでJadeのロックを解除してください';

  @override
  String get receiveConnecting => '接続中...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      '確定する前に、Jadeの画面でアドレスと金額を確認してください。';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      '確定する前に、Ledgerの画面でアドレスと金額を確認してください。';

  @override
  String get receiveWithdrawalNoBalance => 'この出金リクエストには利用可能な残高がありません。';

  @override
  String get receiveLightningWithdrawal => 'Lightning出金';

  @override
  String get receiveWithdrawalLinkAlreadyUsed => 'この出金リンクはすでに使用されています。';

  @override
  String get receiveWithdrawalLinkExpired => 'この出金リンクは有効期限が切れています。';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      '出金サービスに接続できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get receiveNoQrCodeFoundInImage => '画像にQRコードが見つかりませんでした。';

  @override
  String get receiveCameraUnavailable => 'カメラを使用できません';

  @override
  String get receiveProcessing => '処理中...';

  @override
  String get receiveGallery => 'ギャラリー';

  @override
  String get walletsSpendingAccountSection => '支払い用アカウント';

  @override
  String get walletsHardwareWalletsSection => 'ハードウェアウォレット';

  @override
  String get walletsWatchAnAddressSection => 'アドレスを追跡';

  @override
  String get walletsBank => '銀行';

  @override
  String get walletsBankConnectionsComingSoon => '銀行連携。近日公開。';

  @override
  String get walletsExchange => '取引所';

  @override
  String get walletsExchangeImportComingSoon => '取引所からのインポート。近日公開。';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect。近日公開。';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect。近日公開。';

  @override
  String get walletsSoon => '近日';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return '$deviceに接続できませんでした。';
  }

  @override
  String get walletsConnectionFailed => '接続に失敗しました';

  @override
  String get walletsAuthenticationFailed => '認証に失敗しました';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Jadeのロックを解除し、Options > Wallet > Export Xpub に進んでください。';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'QR PINをお使いの場合は、先にここでJadeのロックを解除してください';

  @override
  String get walletsJadeQrAppearScan =>
      'Jadeの画面にQRコードが表示されます。下をタップしてスキャンしてください。';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return '$deviceでExport Xpubに進み、QRコードを表示してください。';
  }

  @override
  String get walletsTapToScanQrFromDevice => '下をタップして、デバイスのQRコードをスキャンしてください。';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Jadeの電源を入れ、Bluetoothが有効になっていることを確認してください。';

  @override
  String get walletsTapConnectEnterPinJade =>
      '下をタップして接続してください。Jadeで求められたらPINを入力してください。';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'パソコンとスマートフォンでLedger Liveを完全に終了してください。';

  @override
  String get walletsTurnOnUnlockLedger => 'Ledgerデバイスの電源を入れ、ロックを解除してください。';

  @override
  String get walletsAdvanced => '詳細設定';

  @override
  String get walletsAddressType => 'アドレスの種類';

  @override
  String get walletsAddressTypeHelper =>
      '最近のウォレットの多くはNative SegWitを使用しています。デバイスで指示された場合のみ変更してください。';

  @override
  String get walletsDerivationPath => '導出パス';

  @override
  String get walletsUsingCustomPathWarning =>
      'カスタムパスを使用しています。ハードウェアウォレットと一致していることを確認してください。';

  @override
  String get walletsConnect => '接続';

  @override
  String get walletsImportXpubExplainer =>
      'デバイスを接続して公開鍵をインポートします。鍵はデバイスに保管されたまま、Kuteで残高の表示と資金の受け取りができます。';

  @override
  String get walletsInvalidKeyHint => '有効な公開鍵ではないようです';

  @override
  String get walletsInvalidAddressHint => '有効なビットコインアドレスではないようです';

  @override
  String get walletsOtherWaysToImport => 'その他のインポート方法';

  @override
  String get walletsFixTurnOnJadeUnlockPin => 'Jadeの電源を入れ、PINでロックを解除してください。';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      '両方のデバイスでBluetoothがオンになっていることを確認してください。';

  @override
  String get walletsFixKeepJadeClose => 'Jadeをスマートフォンの近くに置いてください。';

  @override
  String get walletsFixCloseLedgerLive => 'パソコンとスマートフォンでLedger Liveを終了してください。';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Ledgerのロックを解除し、Bitcoinアプリを開いてください。';

  @override
  String get walletsTryAgain => '再試行';

  @override
  String get walletsSupportedModels => '対応モデル';

  @override
  String walletsExportWalletToFile(String device) {
    return '$deviceでウォレットをファイル（SDカードまたはストレージ）にエクスポートしてください。';
  }

  @override
  String get walletsTapToImportFile => '下をタップしてファイルをインポートしてください。';

  @override
  String get walletsTrackedAddress => '追跡中のアドレス';

  @override
  String get walletsNoRecoveryPhraseStored => 'このウォレットにはリカバリーフレーズが保存されていません。';

  @override
  String get walletsNoAddressStored => 'このウォレットにはアドレスが保存されていません。';

  @override
  String get walletsSafeToShareViewOnly =>
      '共有しても安全です。これを知っている人はこのウォレットの残高と履歴を閲覧できますが、資金を使うことはできません。';

  @override
  String get walletsNoXpubStored => 'このウォレットにはxpubが保存されていません。';

  @override
  String get walletsXpubSafeToShare => '閲覧専用アプリと共有しても安全です。資金を使う権限は付与されません。';

  @override
  String get accountName => 'アカウント名';

  @override
  String get walletsCheckingYourDevice => 'デバイスを確認中…';

  @override
  String get walletsNotAvailableOnDevice => 'このデバイスでは利用できません。';

  @override
  String get walletsNoRecoveryPhraseToManage => '管理するリカバリーフレーズはありません。';

  @override
  String get walletsWriteDown12WordsInstead => '代わりに12単語のリカバリーフレーズを書き留めます。';

  @override
  String get walletsShown12WordsWarning =>
      '12単語のリカバリーフレーズが表示されます。これを知っている人は誰でもウォレットにアクセスできます。安全な場所に書き留めてください。';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'コードを共有すると、招待した友達からKuteが得る収益の最大$rateを受け取れます。';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'コードを共有すると、招待した友達からKuteが得る収益の一部を受け取れます。';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Kuteを使っています。私のリンクから登録すると、Kuteの手数料が$discount割引になります：$link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Kuteを使っています。私のリンクから登録してください：$link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Kuteを使っています。私のコード $code で登録してください。';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Kuteを使っています。私のコード $code で登録すると、Kuteの手数料が$discount割引になります。';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return '友達の招待を確認すると、Kuteの手数料が$discount割引になります。';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount => '友達の招待を確認してください。';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return '友達から招待された場合は、コードを入力するとKuteの手数料が$discount割引になります。';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      '友達から招待された場合は、そのコードを入力してください。';

  @override
  String get accountInviteFriendsEarnShare =>
      '友達を招待して、その友達からKuteが得る収益の一部を受け取りましょう。';

  @override
  String get accountCouldntLoadEarnData => '報酬データを読み込めませんでした';

  @override
  String get accountTryAgain => '再試行';

  @override
  String get accountCopyLink => 'リンクをコピー';

  @override
  String get accountLinkCopied => 'リンクをコピーしました';

  @override
  String get accountCodeCopied => 'コードをコピーしました';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Kuteを使っています。私のリンクから登録すると、Kuteの手数料が$discount割引になります：$link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Kuteを使っています。私のコード $code で登録すると、Kuteの手数料が$discount割引になります。';
  }

  @override
  String get accountPendingPayout => '支払い予定額';

  @override
  String get accountPaidToDate => 'これまでの支払額';

  @override
  String get accountEarnings => '収益';

  @override
  String get accountNotEnoughDataYet => 'まだ十分なデータがありません';

  @override
  String accountDaysAbbrev(int days) {
    return '$days日';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '友達$count人で$rate';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return '友達は、あなたの紹介が有効な間、Kuteの手数料が$discount割引になります。';
  }

  @override
  String referralHeroTitle(String rate) {
    return '友達の手数料の$rateを獲得';
  }

  @override
  String referralHeroLine(String discount) {
    return '友達はKuteの手数料が$discount割引';
  }

  @override
  String get referralShareInvite => '招待をシェア';

  @override
  String get referralFriendsJoined => '参加した友達';

  @override
  String get referralYourRate => 'あなたの報酬率';

  @override
  String get referralTopRate => '最高の報酬率です';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '友達$count人',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'リンクをシェア';

  @override
  String get referralStepShareLine => 'リンクかコードを友達に送ります。';

  @override
  String get referralStepJoin => '友達が参加して取引';

  @override
  String referralStepEarn(String rate) {
    return '友達の手数料の$rateを受け取れます';
  }

  @override
  String get accountPayments => '支払い';

  @override
  String get accountYourFriends => 'あなたの友達';

  @override
  String accountUserNumber(int number) {
    return 'ユーザー #$number';
  }

  @override
  String get accountGotAFriendsCode => '友達のコードをお持ちですか？';

  @override
  String accountEnterFriendCode(String discount) {
    return '入力すると友達に紹介実績が付き、Kuteの手数料が$discount割引になります。';
  }

  @override
  String get accountEnterFriendCodeNoDiscount => '入力すると友達に紹介実績が付きます。';

  @override
  String get accountCodeHint => 'コード';

  @override
  String get accountApplyCode => 'コードを適用';

  @override
  String accountCodeApplied(String discount) {
    return 'コードを適用しました。Kuteの手数料が$discount割引になります。';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'コードを適用しました。';

  @override
  String get accountCodeDoesntExist => 'そのコードは存在しません。';

  @override
  String get accountFriendCodeAlreadySet => '友達のコードはすでに設定されています。';

  @override
  String get accountCodeEntryClosed => 'コードの入力期間（7日間）は終了しました。';

  @override
  String get accountCantUseOwnCode => '自分のコードは使用できません。';

  @override
  String get accountSomethingWentWrong => '問題が発生しました。もう一度お試しください。';

  @override
  String get accountFollowSystemTheme => 'システムのテーマに従う';

  @override
  String get accountThemeMatchesDevice => 'デバイスのテーマに合わせます';

  @override
  String get accountPreparingExport => 'エクスポートを準備中...';

  @override
  String accountLoadingWallet(String walletName) {
    return '$walletNameを読み込み中...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'ウォレット $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$inputに接続できませんでした。ホストとポートを確認するか、プリセットのサーバーを選択してください。';
  }

  @override
  String get accountWallet => 'ウォレット';

  @override
  String get accountHardwareWallets => 'ハードウェアウォレット';

  @override
  String get accountWatchOnly => '閲覧専用';

  @override
  String get accountOpenPositions => '保有ポジション';

  @override
  String get accountSpendableBalance => '利用可能残高';

  @override
  String get betCouldNotLoadTopic => 'このトピックを読み込めませんでした。引き下げて再試行してください。';

  @override
  String get betNoOpenMarketsInTopic => '現在、このトピックに受付中のマーケットはありません。';

  @override
  String betMinimumBetIs(String amount) {
    return '最低金額は$amountです。';
  }

  @override
  String get betOrderTypeSpot => '成行';

  @override
  String get betOrderTypeLimit => '指値';

  @override
  String get betLimitPrice => '指値価格';

  @override
  String betMarketPrice(String price) {
    return '成行 $price';
  }

  @override
  String get betLimitRestsOnBook =>
      '指定価格またはそれより有利な価格で即時に約定する場合があります。約定しなかったシェアは、約定またはキャンセルされるまで未約定注文に残ります。';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return '$priceで$amountの指値注文';
  }

  @override
  String betPredictSide(String side, String amount) {
    return '$sideに$amountを予測';
  }

  @override
  String betPredictAmount(String amount) {
    return '$amountを予測';
  }

  @override
  String get betPredictionPlaced => '予測を注文しました';

  @override
  String get betCouldNotPlacePrediction => '予測を注文できませんでした';

  @override
  String get betFundsSafeRetryOrClose =>
      '資金は安全です。再試行するか閉じてください。資金が滞留することはありません。';

  @override
  String get betPlacingOrder => '注文中';

  @override
  String get betSendingBitcoin => 'ビットコインを送金中';

  @override
  String get betContactingPolymarket => 'Polymarketに接続中';

  @override
  String get betSwitchToSpendingWallet => '支払い用ウォレットに切り替える';

  @override
  String get betAddSpendingWallet => '支払い用ウォレットを追加';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      '予測は支払い用ウォレットから注文します。現在のアカウントは署名専用のため、注文できません。';

  @override
  String get betNeedSpendingWallet =>
      '予測を注文するには支払い用ウォレットが必要です。ハードウェア、閲覧専用、追跡中のアカウントでは注文に署名できません。';

  @override
  String get betSwitchWallet => 'ウォレットを切り替える';

  @override
  String get betCreateSpendingWallet => '支払い用ウォレットを作成';

  @override
  String betYesPrice(String price) {
    return 'Yes $price';
  }

  @override
  String betNoPrice(String price) {
    return 'No $price';
  }

  @override
  String get betPlacingOrderEllipsis => '注文中...';

  @override
  String get betCurrentValue => '現在の価値';

  @override
  String betPercentChance(String percent) {
    return '確率$percent%';
  }

  @override
  String get betShares => 'シェア';

  @override
  String get betInvested => '投資額';

  @override
  String betEndsDate(String date) {
    return '$date終了';
  }

  @override
  String get betNoHistoryYet => '履歴はまだありません';

  @override
  String get betClosingConditions => '終了条件';

  @override
  String get betMarketCategory => 'マーケット';

  @override
  String get betLiveUpper => 'ライブ';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => '終了まで';

  @override
  String get betYesChance => 'Yesの確率';

  @override
  String get betAwaitingLiquidity => '未開始';

  @override
  String get betNoPricesYet => '価格はまだありません';

  @override
  String get betTapMarketToPredict => 'マーケットをタップして予測';

  @override
  String get betMarketsSuffix => 'マーケット';

  @override
  String get betNo => 'No';

  @override
  String get betDraw => '引き分け';

  @override
  String get bet24hVolume => '24時間出来高';

  @override
  String get betTotalVolume => '総出来高';

  @override
  String get betLiquidity => '流動性';

  @override
  String get betMarketInfo => 'マーケット情報';

  @override
  String get betLivestream => 'ライブ配信';

  @override
  String get betAbout => '概要';

  @override
  String get betResolution => '確定条件';

  @override
  String get betMarketCreated => 'マーケット作成';

  @override
  String get betTradingIsOpen => '取引受付中';

  @override
  String get betTradingActive => '取引中';

  @override
  String get betBuyAndSellShares => 'シェアの売買';

  @override
  String get betMarketCloses => 'マーケット終了';

  @override
  String get betDateTbd => '日付未定';

  @override
  String get betWinnersPaid => '的中した場合、1シェアにつき\$1.00を支払い';

  @override
  String get betGroupMoneyline => '勝者';

  @override
  String get betGroupSpread => 'ハンディキャップ';

  @override
  String get betGroupTotals => 'オーバー/アンダー';

  @override
  String get betGroupProps => 'その他の予測';

  @override
  String get betGroupOther => 'その他';

  @override
  String betLimitSellPlaced(String price) {
    return '$priceで指値売り注文を送信しました。約定していないシェアは未約定注文で確認できます。';
  }

  @override
  String get betPositionSold => 'ポジションを売却しました';

  @override
  String get betCouldNotSell => '売却できませんでした';

  @override
  String get betSharesSafeRetryOrClose =>
      'シェアは安全です。再試行するか閉じてください。資金が滞留することはありません。';

  @override
  String get betSellAt => '売却価格';

  @override
  String betSharesCount(String count) {
    return '$countシェア';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return '平均 $avg  ·  現在 $now';
  }

  @override
  String get betSellingEllipsis => '売却中...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return '$priceで売却 · 指値';
  }

  @override
  String get betPlaceLimit => '指値価格を設定';

  @override
  String get sellNow => '今すぐ売却';

  @override
  String get betPositionCleared => 'ポジションを整理しました';

  @override
  String get predictDustSellError =>
      'この結果を買う人はもういません。実質\$0で取引されているため、これらのシェアは売却できません。マーケットの結果が確定したら、ポジションを整理できます。';

  @override
  String get betAlreadyClaimedRefreshing => '受取済みです。更新中…';

  @override
  String get betClaimNothingHeld => '売却済みまたは受取済みです。この予想で受け取れるものは残っていません。';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarketがこの結果をまだ記録中です。$amountは数分後に受け取れます。';
  }

  @override
  String get betNoPayout => '払い戻しなし';

  @override
  String betClaimAmount(String amount) {
    return '$amountを受け取る';
  }

  @override
  String get betClearPosition => 'ポジションを整理';

  @override
  String get betOpenOrders => '未約定注文';

  @override
  String get betLoadingEllipsis => '読み込み中…';

  @override
  String get betNoRestingOrders => '未約定の注文はありません。\n発注した指値注文がここに表示されます。';

  @override
  String get betCouldNotCancel => 'キャンセルできませんでした。もう一度お試しください。';

  @override
  String get betBuyUpper => '買い';

  @override
  String get betSellUpper => '売り';

  @override
  String get betOrder => '注文';

  @override
  String get betLimitPending => '指値 · 未約定';

  @override
  String betExecutesAt(String price) {
    return '$priceで約定';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return '価格が$priceまで下がると購入します';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return '価格が$priceに達すると購入します';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return '価格が$priceまで上がると売却します';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return '価格が$priceに達すると売却します';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return '$countシェアを購入 · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return '$countシェアを売却 · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent%約定、一部約定';
  }

  @override
  String get betRestingBuyNote => '板に掲載中です。約定するまでポジションには表示されません。';

  @override
  String get betRestingSellNote => '板に掲載中です。約定するまでシェアは保有されたままです。';

  @override
  String get betRoutingToBitcoinWallet => 'ビットコインウォレットに送金中…';

  @override
  String betEndsCountdown(String time) {
    return '終了まで $time';
  }

  @override
  String get depositToPickerTitle => '入金先';

  @override
  String get depositPickHowYouWantToPay => '支払い方法を選択してください。';

  @override
  String get homeNavConversionStarted => '変換を開始しました';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'ビットコイン、Lightning、Sparkのアドレス';

  @override
  String get sendAutoSwapFromBitcoin => 'ビットコインから';

  @override
  String get sendAddressNotIdentified => 'アドレスを識別できません';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      '続けるにはシートからネットワークを選択してください';

  @override
  String get sendOtherCrypto => 'その他の暗号資産';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => '資金の送金先は？';

  @override
  String get sendWalletChangedMidPrepare =>
      '準備中にウォレットが変更されました。「再試行」をタップして現在のウォレットで作り直してください。';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'この金額はオンチェーン取引のネットワーク最小額を下回っています。金額を増やすか、より低い手数料を選択してください。';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      '金額とネットワーク手数料の合計に対して残高が不足しています。金額を減らすか、100%をタップして全額を送金してください。';

  @override
  String get sendFeeChangedTryAgain =>
      '確認後にネットワーク手数料が変わりました。ウォレットから資金は移動していません。新しい金額を確認するには再試行してください。';

  @override
  String get sendTheDestinationAddressIsInvalid => '送金先アドレスが無効です。';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'このウォレットはオンチェーンでビットコインを送金します。Lightningで支払うには支払い用ウォレットに切り替えてください。';

  @override
  String get sendFromPickerTitle => '送金元';

  @override
  String get sendHowMuchBitcoin => 'ビットコインの金額は？';

  @override
  String get sendHowMuch => '金額は？';

  @override
  String get sendWhereShouldItLand => '送金先は？';

  @override
  String get sendReview => '確認';

  @override
  String get sendConfirmTheDetails => '詳細を確認してください。';

  @override
  String get sendSign => '署名';

  @override
  String get sendSignTheTransactionOnYourDevice => 'デバイスでトランザクションに署名してください。';

  @override
  String get sendCalculatingEllipsis => '計算中…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'リアルタイム見積もり · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'リアルタイム見積もり · $provider · 手数料 $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return '利用可能 · $balance';
  }

  @override
  String get sendEstimatedTime => '推定時間';

  @override
  String get sendNetworkSpeed => 'ネットワーク速度';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return '必要額 ₿$needed · 残高 ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'オンチェーン送金には金額が少なすぎます。金額を増やしてください。';

  @override
  String get sendAmountBelowNetworkMinimum =>
      '金額がネットワークの最小額を下回っています。金額を増やしてください。';

  @override
  String get sendDestinationAddressIsInvalid => '送金先アドレスが無効です。';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'ルーティング手数料';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'この支払いリクエストはLightningのみに対応しています。支払うにはLightning対応のウォレットに切り替えてください。';

  @override
  String get sendPasteBitcoinAddress => 'ビットコインアドレスを貼り付け';

  @override
  String get sendPasteAddressOrLightning => 'アドレスまたは@lightningを貼り付け';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'このウォレットはオンチェーンでビットコインを送金します。Lightningで支払うには支払い用ウォレットに切り替えてください。';

  @override
  String get sendSendingEllipsis => '送金中…';

  @override
  String get sendFundsLeaveYourWalletImmediately => '資金はすぐにウォレットから送金されます';

  @override
  String get sendBuildingUnsignedTransaction => '未署名トランザクションを作成中…';

  @override
  String get sendCouldntPrepareTheTransaction => 'トランザクションを準備できませんでした';

  @override
  String get sendUnknownError => '不明なエラー';

  @override
  String get sendSendFailed => '送金に失敗しました';

  @override
  String get sendReadyToSend => '送金準備完了';

  @override
  String get sendSteps => '手順';

  @override
  String get sendProgress => '進行状況';

  @override
  String get sendDontCloseTheAppWhileThisFinishes => '完了するまでアプリを閉じないでください。';

  @override
  String get activityTracked => '追跡中';

  @override
  String get activitySignerDevices => '署名デバイス';

  @override
  String get activityNoAccountsMatchAction => 'この操作に対応するアカウントがありません。';

  @override
  String get activityUtxos => 'コイン';

  @override
  String get activityBitcoinWaiting => '受け取り待ちのビットコイン';

  @override
  String get activityTapToAddToWallet => 'タップしてウォレットに追加';

  @override
  String get activityDepositWaiting => '入金を保留中';

  @override
  String get activityTapToAddToBalance => 'タップして残高に追加';

  @override
  String get activityAddingToBalance => '残高に追加しています…';

  @override
  String depositStatusConfirming(String current) {
    return '承認中 · $current/3';
  }

  @override
  String get depositStatusWaitingFee => '手数料が下がるのを待っています';

  @override
  String get depositStatusFailed => 'まだ追加できていません';

  @override
  String get depositAutoAfterConfirmations =>
      '自動で追加されます。多くは数分以内、遅くとも3回の承認後です。1回目の承認から、手数料を払って早めに受け取れる場合があります。';

  @override
  String get activityClaimNowAvailable => '今すぐ受け取れます';

  @override
  String get depositReasonFeeHigh =>
      '今追加するための手数料が通常よりかなり高くなっています。手数料が下がると自動で追加されます。今すぐ受け取ることもできます。';

  @override
  String get depositReasonFailed => 'まだ追加できませんでした。もう一度お試しください。';

  @override
  String depositClaimNowFee(String fee) {
    return '今すぐ受け取る · 手数料 $fee';
  }

  @override
  String get depositFeeToClaimNow => '今すぐ受け取る手数料';

  @override
  String get depositWaitForLowerFee => '手数料が下がるのを待つ';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount が残高への追加を待っています';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return '最大 $fee の手数料を確定';
  }

  @override
  String get depositClaimFailedTitle => 'ビットコインを追加できませんでした';

  @override
  String get activityAddToWallet => 'ウォレットに追加';

  @override
  String get activityArriving => '着金中';

  @override
  String activityConfirmationsOfThree(String current) {
    return '承認 $current/3';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '承認 $current/3。ビットコインは3回目の承認までに、多くの場合はそれより早く使用可能になります。';
  }

  @override
  String get activityFeeLimit => '手数料の上限';

  @override
  String activityUpToAmount(String amount) {
    return '最大$amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => '追加時に見積もり';

  @override
  String get activityBitcoinAdded => 'ビットコインをウォレットに追加しました';

  @override
  String get activityBitcoinAddedPending => '残高に反映されるまで数分かかる場合があります。';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'このビットコインを追加するには$amountのネットワーク手数料が必要で、設定した上限を超えています。詳細設定で上限を引き上げてから、もう一度お試しください。';
  }

  @override
  String get receiveMoreOptions => 'その他のオプション';

  @override
  String get investingTrailingStop => 'トレーリングストップ';

  @override
  String get receiveCreateRequest => 'リクエストを作成';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Polygon上のUSDCを送金してください。着金後にビットコインに変換されます。';

  @override
  String get receiveSendUsdcOnPolygon => 'Polygon上のUSDCを送金してください。';

  @override
  String get receiveBridgedUsdcAccepted => 'ブリッジされたUSDC（USDC.e）も受け付けます。';

  @override
  String get activityChangeOutput => 'おつり';

  @override
  String get activityNetworkFee => 'ネットワーク手数料';

  @override
  String get activityOtherOutputs => 'その他';

  @override
  String get activityNeedsAttention => '要確認';

  @override
  String get activityStatusCode => 'ステータスコード';

  @override
  String get activityNoLongerTracked => '追跡終了';

  @override
  String get activityLegacyOrderNote =>
      'Kuteはこのプロバイダーのサポートを終了したため、この注文は更新されません。詳細にはKuteが最後に確認したステータスが表示されています。';

  @override
  String get activityTrackExchange => 'この交換を追跡';

  @override
  String get activityViewOnBlockchain => 'ブロックチェーンで表示';

  @override
  String get searchIdlePrompt => '取引、予測、投資を検索';

  @override
  String get searchInvestingMarket => '投資マーケット';

  @override
  String get searchCryptoMarkets => '暗号資産マーケット';

  @override
  String get activitySender => '送金者';

  @override
  String get depositAddFailed => 'このビットコインをウォレットに追加できませんでした。もう一度お試しください。';

  @override
  String get receiveRequestFailed => '支払いリクエストを作成できませんでした。もう一度お試しください。';

  @override
  String get receiveDepositAddressFailed => '入金アドレスを作成できませんでした。もう一度お試しください。';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'その他のコインは支払い用ウォレットでのみ受け取れます。切り替えてもう一度お試しください。';

  @override
  String get receiveCoinNetworkUnavailable =>
      'このコインとネットワークはまだ入金に対応していません。別のものを選択してください。';

  @override
  String get activityStables => 'ステーブルコイン';

  @override
  String get activityBitcoinWallet => 'ビットコインウォレット';

  @override
  String get activityNoBalancesYet => '残高はまだありません';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のコイン',
      one: '1枚のコイン',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'ライブライン';

  @override
  String get activityToday => '今日';

  @override
  String get activityYesterday => '昨日';

  @override
  String activityRowBought(String name) {
    return '購入 · $name';
  }

  @override
  String activityRowSold(String name) {
    return '売却 · $name';
  }

  @override
  String activityRowWon(String name) {
    return '的中 · $name';
  }

  @override
  String activityRowLost(String name) {
    return '不的中 · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return '予測 · $name';
  }

  @override
  String activityRowLong(String coin) {
    return 'ロング $coin';
  }

  @override
  String activityRowShort(String coin) {
    return 'ショート $coin';
  }

  @override
  String activityRowReduced(String coin) {
    return '縮小 · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return '清算 · $coin';
  }

  @override
  String activityRowTo(String name) {
    return '$nameへ';
  }

  @override
  String activityRowFrom(String name) {
    return '$nameから';
  }

  @override
  String get activityRowDeposit => '入金';

  @override
  String get activityRowWithdraw => '出金';

  @override
  String get activityNoTransactionsYet => '取引はまだありません';

  @override
  String get activityDollar => 'ドル';

  @override
  String get activityBlock => 'ブロック';

  @override
  String get activityTxHash => 'Txハッシュ';

  @override
  String get activityOnChain => 'オンチェーン';

  @override
  String get activityAwaitingDeposit => '入金待ち';

  @override
  String get activityDepositReceived => '入金を受け取りました';

  @override
  String get activityApproved => '承認済み';

  @override
  String get activityProcessingEllipsis => '処理中…';

  @override
  String get usdAccountTab => 'Investments';

  @override
  String activityFromAmount(String amount) {
    return '$amountから';
  }

  @override
  String get activityUnclaimed => '未受取';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'あなたのウォレット';

  @override
  String get activityReference => '参照番号';

  @override
  String get activityDepositNetwork => '入金ネットワーク';

  @override
  String get activityReceiveNetwork => '受取ネットワーク';

  @override
  String get activityWithdrawalAddress => '出金アドレス';

  @override
  String get activityExchangeId => '交換ID';

  @override
  String get activityInvoicePaidByCashApp => 'Cash Appで支払い済みのインボイス';

  @override
  String get activityDeliveredTo => '送金先';

  @override
  String get activityRefundAddress => '返金先アドレス';

  @override
  String get predictionsCryptoMarkets => '暗号資産マーケット';

  @override
  String get activitySettling => '精算中';

  @override
  String get activitySettled => '精算済み';

  @override
  String activityAmountProfit(String amount) {
    return '$amountの利益';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amountの損失';
  }

  @override
  String get activitySharesLowercase => 'シェア';

  @override
  String get activityTrade => '取引';

  @override
  String get activityOutcome => '結果';

  @override
  String get activityBacked => '予測した結果';

  @override
  String get activityProfit => '利益';

  @override
  String get activityLoss => '損失';

  @override
  String get activityValueThen => '当時の価値';

  @override
  String get activityChangeSince => 'その後の変動';

  @override
  String get activityNerdData => '技術データ';

  @override
  String activityInputIndex(String index) {
    return 'インプット #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'アウトプット #$index';
  }

  @override
  String get activityOnChainDeposit => 'オンチェーン入金';

  @override
  String get predictOrderBookUnavailable => '板情報を取得できません';

  @override
  String predictTradeYes(String price) {
    return 'Yesを取引 $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Noを取引 $price';
  }

  @override
  String get predictInfoTab => '情報';

  @override
  String get predictNewsTab => 'ニュース';

  @override
  String get predictEndDate => '終了日';

  @override
  String get predictTbd => '未定';

  @override
  String get predictPayoutPerShare => '\$1.00 / シェア';

  @override
  String get predictJustNow => 'たった今';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes分前';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours時間前';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days日前';
  }

  @override
  String get predictNoCommentsYet => 'コメントはまだありません';

  @override
  String get predictAnonymousUser => '匿名';

  @override
  String get betPlacedJustNow => 'たった今注文';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return '$minutes分前に注文';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return '$hours時間前に注文';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return '$days日前に注文';
  }

  @override
  String get polyChartBought => '購入';

  @override
  String polyChartChangePast(String change, String span) {
    return '過去$spanで$change';
  }

  @override
  String get betTbd => '未定';

  @override
  String get betClosed => '終了';

  @override
  String get betNow => '現在';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      '予測ウォレットの準備がまだできていません。しばらくしてからもう一度お試しください。';

  @override
  String get homeNavPredictionsBalance => '予測の残高';

  @override
  String get homeNavMasterFingerprint => 'マスターフィンガープリント';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'ハードウェアウォレットの8文字のフィンガープリントを貼り付けてください。デバイスの設定またはID情報メニューで確認できます。';

  @override
  String get homeNavDerivationPath => '導出パス';

  @override
  String get homeNavEnter8HexCharacters => '16進数8文字を入力';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      '16進数でちょうど8文字にしてください（0-9、a-f）';

  @override
  String get homeNavBankAccount => '銀行口座';

  @override
  String get homeNavPredictionsUnavailableHere => 'この地域では予測を利用できません';

  @override
  String get hwScanningForDevices => 'デバイスを検索中...';

  @override
  String get hwNoDevicesFound => 'デバイスが見つかりません';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のデバイスが見つかりました',
      one: '1台のデバイスが見つかりました',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return '$brandデバイスを検索中...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return '$brandデバイスが見つかりません';
  }

  @override
  String get hwMakeSureJadeOn => 'Jadeの電源が入っていて、Bluetoothが有効になっていることを確認してください。';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Ledgerのロックが解除され、Bluetoothが有効になっていることを確認してください。';

  @override
  String get hwJadeDevice => 'Jadeデバイス';

  @override
  String get hwLedgerDevice => 'Ledgerデバイス';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'アニメーション';

  @override
  String get qrModeStatic => '静止';

  @override
  String get qrSingleCode => '単一のQRコード';

  @override
  String qrDensityBytes(int bytes) {
    return '密度：$bytesバイト';
  }

  @override
  String qrFrameCount(int count) {
    return '$count個のQRコード';
  }

  @override
  String get milestones => 'マイルストーン';

  @override
  String get milestoneFirstSatTitle => '初めてのsat';

  @override
  String get milestoneFirstSatSubtitle => '初めてビットコインを受け取りました。';

  @override
  String get milestoneHundredKSatsTitle => '10万sats';

  @override
  String get milestoneHundredKSatsSubtitle => '残高が100,000 satsを超えました。';

  @override
  String get milestoneOneMSatsTitle => '100万sats';

  @override
  String get milestoneOneMSatsSubtitle => '残高が1,000,000 satsを超えました。';

  @override
  String get milestoneFirstLightningTitle => '初めてのLightning支払い';

  @override
  String get milestoneFirstLightningSubtitle => '初めてLightningで支払いました。';

  @override
  String get milestoneFirstSavingsDepositTitle => '初めての貯蓄入金';

  @override
  String get milestoneFirstSavingsDepositSubtitle => '初めて貯蓄に入金しました。';

  @override
  String get milestoneFirstPredictionTitle => '初めての予測';

  @override
  String get milestoneFirstPredictionSubtitle => '初めて予測を行いました。';

  @override
  String get milestoneFirstWinTitle => '初めての的中';

  @override
  String get milestoneFirstWinSubtitle => '初めて予測が的中し、払い戻しを受けました。';

  @override
  String get accountYourCode => 'あなたのコード';

  @override
  String get revealYourRecoveryPhrase => 'リカバリーフレーズを表示';

  @override
  String get recoveryPhraseTitle => 'リカバリーフレーズ';

  @override
  String get writeTheseDown => '書き留めてください';

  @override
  String wordsInOrderWarning(int count) {
    return '$count個の単語を順番どおりに。これを知っている人は誰でもウォレットを操作できます。';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase => 'リカバリーフレーズを書き留めました。';

  @override
  String get selectWallet => 'ウォレットを選択';

  @override
  String get couldNotLoadRecoveryPhrase => 'リカバリーフレーズを読み込めませんでした。';

  @override
  String get settingsSupportAndFeedback => 'サポートとフィードバック';

  @override
  String get settingsRateTheApp => 'アプリを評価';

  @override
  String get settingsLeaveAReview => 'レビューを書く';

  @override
  String get getHelpFromKuteTeam => 'Kuteチームにサポートを依頼';

  @override
  String get settingsUnlockWithFaceIdOrTouchId => 'Face IDまたはTouch IDでロック解除';

  @override
  String get settingsShareUsageAnalytics => '利用状況の分析データを共有';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'アプリの使用状況データでKuteの改善にご協力ください';

  @override
  String get settingsPickLightOrDarkBelow => '下でライトまたはダークを選択';

  @override
  String get settingsReferralProgram => '紹介プログラム';

  @override
  String get hubReferrals => '紹介';

  @override
  String get hubReferralsSubtitle => '友達を招待';

  @override
  String get hubSupportSubtitle => 'お問い合わせ';

  @override
  String get hubSettingsSubtitle => 'セキュリティなど';

  @override
  String get settingsEarnAShareOfFees => '友達からKuteが得る収益の一部を受け取れます';

  @override
  String get settingsExportTransactions => '取引をエクスポート';

  @override
  String get settingsGeneratingReport => 'レポートを作成中';

  @override
  String get settingsDone => '完了';

  @override
  String get autoLock => '自動ロック';

  @override
  String get autoLockImmediately => 'すぐに';

  @override
  String get autoLockAfterOneMinute => '1分後';

  @override
  String get autoLockAfterFiveMinutes => '5分後';

  @override
  String get changePinEnterCurrent => '現在のPINを入力';

  @override
  String get changePinCreateNew => '6桁のPINを作成';

  @override
  String get changePinConfirmNew => '6桁のPINを確認';

  @override
  String get settingsCustomElectrumNode => 'カスタムビットコインサーバー';

  @override
  String get maximumClaimFee => '受け取り手数料の上限';

  @override
  String get maximumClaimFeeExplanation =>
      'この受け取りにかかる費用の上限をsatsで設定します。これは手数料の上限であり、承認速度ではありません。必要な手数料が上限を超える場合、受け取りは停止します。';

  @override
  String get depositActionWalletChanged => 'ウォレットが変更されました。続けるには入金をもう一度開いてください。';

  @override
  String get depositActionBusy => 'この入金ではすでに処理が進行中です。';

  @override
  String get depositActionWalletUnavailable =>
      'ウォレットの準備ができていません。アプリのロックを解除し、少し待ってからもう一度お試しください。';

  @override
  String get depositActionInvalidDeposit => 'この入金を読み取れませんでした。更新してもう一度お試しください。';

  @override
  String get depositActionImmature => 'この入金はまだ承認待ちです。';

  @override
  String get depositActionRefundInProgress => 'この入金はすでに返金処理中です。';

  @override
  String get depositActionInvalidFee => '受け取り手数料の上限は、ゼロより大きく入金額より小さい値にしてください。';

  @override
  String get depositAlreadyReceived => 'この入金はすでに受け取り済みです。残高を更新しています。';

  @override
  String get depositNoLongerPending => 'この入金はもう保留中ではありません。ステータスを更新しています。';

  @override
  String claimFeeLastQuote(String sats) {
    return '直近の見積もり$sats satsに余裕を加えた推奨値です。';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return '直近の受け取り見積もりは$sats satsで、この入金額をすべて使い切ってしまいます。手数料が下がるのを待つか、返金してください。';
  }

  @override
  String get depositClaimStatusUnknown => '受け取りが送信された可能性があります。入金ステータスを確認しています。';

  @override
  String get confirmationBitcoinSent => 'ビットコインを送金しました';

  @override
  String confirmationSentToRecipient(String recipient) {
    return '宛先: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'ウォレットをバックアップしました';

  @override
  String get confirmationPinUpdated => 'PINを更新しました';

  @override
  String get confirmationWalletRecovered => 'ウォレットを復元しました';

  @override
  String confirmationSentToWallet(String walletName) {
    return '$walletNameに送金しました';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return '$walletNameへ移動しました';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return '$walletNameにスワップしました';
  }

  @override
  String get confirmationOrderFilled => '注文が約定しました';

  @override
  String get confirmationWinningsClaimed => '払い戻しを受け取りました';

  @override
  String get guardQuoteRejected => 'この送金を確認できなかったため、何も送金されていません。もう一度お試しください。';

  @override
  String get guardAmountTooSmall =>
      'この送金では手数料による損失が大きすぎるため、何も送金されていません。より大きな金額でお試しください。';

  @override
  String get guardQuoteExpired => 'この価格は有効期限が切れました。更新された金額を確認して、もう一度確定してください。';

  @override
  String get guardDepositTermsRejected => '現在、投資への入金はご利用いただけません。何も送金されていません。';

  @override
  String get guardWithdrawDestinationRejected =>
      'この出金アドレスを確認できなかったため、出金は行われていません。';

  @override
  String get investingAccountNotReady =>
      '投資アカウントの準備がまだできていません。一度投資を開いてから、もう一度お試しください。';

  @override
  String get invalidRecipientNothingSent => '受取人のアドレスが無効です。何も送金されていません。';

  @override
  String get walletSessionUnavailable =>
      '現在ウォレットを確認できないため、何も送金されていません。しばらくしてからもう一度お試しください。';

  @override
  String get ledgerErrorLocked => 'Ledgerがロックされています。ロックを解除してもう一度お試しください。';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Ledgerで$appアプリを開いてから、もう一度お試しください。';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Ledger Liveを使って、Ledgerに$appアプリをインストールしてください。';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Ledger Liveを使って、Ledgerの$appアプリを更新してください。';
  }

  @override
  String get ledgerErrorRejected => 'Ledgerでリクエストを拒否しました。何も送金されていません。';

  @override
  String get ledgerErrorDataRejected =>
      'Ledgerがこのデータを拒否しました。ウォレットのアドレスの種類、またはLedgerのアプリ設定を確認してください。';

  @override
  String get ledgerErrorPayloadTooLarge => 'このリクエストはLedgerで処理するには大きすぎます。';

  @override
  String get ledgerErrorDisconnected => '承認前にLedgerの接続が切れました。何も送金されていません。';

  @override
  String get ledgerErrorWrongDevice => 'このLedgerはこのアカウントと一致しません。';

  @override
  String get ledgerErrorWrongSigner => 'Ledgerの署名がこのアカウントと一致しません。何も送金されていません。';

  @override
  String get ledgerErrorTimeout => 'Ledgerが時間内に応答しませんでした。もう一度お試しください。';

  @override
  String get ledgerErrorBusy => 'Ledgerは別のリクエストを処理中です。先にそちらを完了してください。';

  @override
  String get ledgerErrorPermission =>
      'Ledgerを接続するには、設定でKuteにBluetoothへのアクセスを許可してください。';

  @override
  String get ledgerErrorUnknown => 'Ledgerで問題が発生しました。もう一度お試しください。';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Ledgerで問題が発生しました（コード $code）。もう一度お試しください。';
  }

  @override
  String get ledgerTransportLabel => '接続方法';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Ledgerのロックが解除され、USBケーブルで接続されていることを確認してください。';

  @override
  String get ledgerVenueIconsLabel => 'HyperliquidとPolymarketに対応';

  @override
  String get ledgerConnectTitle => 'Ledgerを接続';

  @override
  String get ledgerTabBitcoin => 'ビットコイン';

  @override
  String get ledgerTabInvesting => '投資';

  @override
  String get ledgerTabInvestingSemantics => '投資、Hyperliquid';

  @override
  String get ledgerTabPredictions => '予測';

  @override
  String get ledgerTabPredictionsSemantics => '予測、Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'このLedgerで投資する';

  @override
  String get ledgerPartialLoad => '一部の残高を読み込めませんでした';

  @override
  String get ledgerRetry => '再試行';

  @override
  String get ledgerBalanceUnavailable => '取得できません';

  @override
  String get ledgerInvestCta => 'Ledgerを接続して投資';

  @override
  String get ledgerSetupTurnOnCta => '投資を有効にする';

  @override
  String get ledgerSetupTurnedOnTitle => '投資が有効になりました';

  @override
  String get ledgerSetupBodyPlain =>
      'Ledgerで投資アカウントと予測アカウントも管理できます。デバイスで一度確認してください。その後は、すべての投資と予測にデバイスでの承認が必要になります。';

  @override
  String get ledgerSetupStepCheck => 'このLedgerを確認';

  @override
  String get ledgerSetupStepConfirm => 'Ledgerで確認';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Ledgerで一度確認すると、ここに投資と予測が表示されます。すべての操作には引き続きデバイスでの承認が必要です。';

  @override
  String get ledgerTurnOnInvestingFirst => '先にこのLedgerで投資を有効にしてください。';

  @override
  String get ledgerTransferSubtitlePlain => '現金と投資残高の間で資金を移動します。';

  @override
  String get ledgerTransferToInvesting => '投資残高へ';

  @override
  String get ledgerTransferToCash => '現金へ';

  @override
  String get ledgerHlCash => '現金';

  @override
  String get ledgerHlInvestingBalance => '投資残高';

  @override
  String get ledgerActivityMergedShares => 'シェアを統合';

  @override
  String get ledgerActivitySplitShares => 'シェアを分割';

  @override
  String get ledgerFeeFree => '無料';

  @override
  String get ledgerFeeRelayerNote =>
      'Polygonのネットワーク手数料はKuteのリレイヤーが支払います。この金額からは差し引かれません。';

  @override
  String get ledgerHowThisWorks => '仕組み';

  @override
  String get ledgerFundIntroLine =>
      'Ledgerで2回承認します。ネットワークの承認後、通常1時間以内に資金が利用可能になります。';

  @override
  String get ledgerPmFundIntroLine => '今Ledgerで2回承認し、ビットコインが届いたときにもう1回承認します。';

  @override
  String get ledgerWithdrawIntroLine =>
      'Ledgerで受取アドレスと出金を確認します。ビットコインはネットワークの承認後に届きます。';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Ledgerで受取用のビットコインアドレスと出金を確認してください。投資残高から資金を移動する場合、追加の確認が必要になることがあります。';

  @override
  String get ledgerFundArrivalPlain => 'ビットコインはネットワークの承認後にLedgerに届きます。';

  @override
  String get ledgerFundExplainCashSeparate =>
      '資金は投資アカウントに現金として届きます。投資残高への移動は別の手順です。';

  @override
  String get ledgerArrivesAfterNetwork => 'ネットワークの承認後に届きます。';

  @override
  String get ledgerSubmitPendingPlain => '送信しました。現在確認中です。';

  @override
  String get ledgerFundReviewProvider => 'プロバイダー';

  @override
  String get ledgerPmFundGasTitlePlain => 'ネットワーク手数料は不要です';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'この手順のネットワーク手数料はKuteが支払います。変換手数料は承認前に見積もりに表示されます。';

  @override
  String get ledgerPmFundSheetGasPlain => 'この手順のネットワーク手数料はKuteが支払います。';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'ビットコインはネットワークの承認後に届きます。最大1時間かかる場合があります。';

  @override
  String get ledgerWithdrawSentPlain => '送信しました。ネットワークの承認後に届きます。';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledgerコード $code';
  }

  @override
  String get ledgerAdvancedTitle => '詳細設定';

  @override
  String get ledgerActivityEmpty => 'アクティビティはまだありません';

  @override
  String get ledgerSetupStepSave => 'アカウントを保存';

  @override
  String get ledgerSetupCompareAddress =>
      'このアドレスをLedgerの画面に表示されたアドレスと比較してください。一致する場合のみデバイスで承認してください。';

  @override
  String get ledgerSetupWhyBothApps =>
      '前後のビットコインの確認により、両方のアカウントが同じLedgerとパスフレーズで管理されていることを確かめます。';

  @override
  String get ledgerFundBalanceLabel => '残高';

  @override
  String get ledgerPositionsTitle => 'ポジション';

  @override
  String get ledgerInvestingEmpty => '投資はまだありません';

  @override
  String get ledgerSideBuy => '買い';

  @override
  String get ledgerSideSell => '売り';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size @ $price';
  }

  @override
  String get ledgerClaimCta => 'Ledgerを接続して受け取る';

  @override
  String get ledgerSellCta => 'Ledgerを接続して売却';

  @override
  String get ledgerPmLegacyReadOnly =>
      'この予測アカウントはまだKuteでサポートされていません。ここで閲覧はできますが、操作はできません。';

  @override
  String get ledgerPmClaimable => '受け取り可能';

  @override
  String get polyAwaitingResult => '終了 · 数分後に結果確定';

  @override
  String get polyAwaitingWon => '的中しました';

  @override
  String get polyAwaitingLost => '終了 · 不的中';

  @override
  String get polyAwaitingResultSoon => '終了 · 結果待ち';

  @override
  String get polyAwaitingWonSoon => '的中しました';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return '終了 · 約$minutes分後に結果確定';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return '終了 · 約$hours時間後に結果確定';
  }

  @override
  String get polyAwaitingResultUnderMinute => '終了 · 1分以内に結果確定';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return '的中しました · 約$minutes分後に受け取り可能';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return '的中しました · 約$hours時間後に受け取り可能';
  }

  @override
  String get polyAwaitingWonUnderMinute => '的中しました · 1分以内に受け取り可能';

  @override
  String get ledgerSetupTitle => 'Ledgerで投資';

  @override
  String get ledgerSetupTryAgainCta => '再試行';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'ビットコインのみにする';

  @override
  String get ledgerSetupStepConnecting => 'Ledgerに接続中';

  @override
  String get ledgerSetupStepOpenBitcoinApp => 'LedgerでBitcoinアプリを開いてください';

  @override
  String get ledgerSetupStepCheckingAccount => 'アカウントを確認中';

  @override
  String get ledgerSetupStepOpenEthereumApp => 'LedgerでEthereumアプリを開いてください';

  @override
  String get ledgerSetupStepApproveAddress => 'Ledgerでアドレスを確認して承認してください';

  @override
  String get ledgerSetupStepSaving => '保存中';

  @override
  String get ledgerAppAuthReason => 'Ledgerで承認するために本人確認を行ってください';

  @override
  String get ledgerApprovalConnectTitle => 'Ledgerを接続';

  @override
  String get ledgerApprovalConnectBody => 'Ledgerとこの端末の接続方法を選択してください。';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USBケーブル';

  @override
  String get ledgerApprovalScanningTitle => 'Ledgerを検索中';

  @override
  String get ledgerApprovalScanningBody =>
      'Ledgerの電源を入れてロックを解除し、スマートフォンの近くに置いてください。';

  @override
  String get ledgerApprovalNoDevices => 'Ledgerがまだ見つかりません';

  @override
  String get ledgerApprovalScanAgain => '再検索';

  @override
  String get ledgerApprovalConnectingTitle => '接続中';

  @override
  String get ledgerApprovalConnectingBody => 'Ledgerのロックを解除したまま、近くに置いてください。';

  @override
  String get ledgerUnlockStep => 'Ledgerのロックを解除';

  @override
  String get ledgerUnlockStepBody => 'LedgerでPINを入力してから、「再試行」をタップしてください。';

  @override
  String get ledgerOpenAppStep => 'LedgerでEthereumアプリを開いてください';

  @override
  String get ledgerOpenAppStepBody => 'アプリを開くよう求められたら、Ledgerで確認してください。';

  @override
  String get ledgerOpenAppRetryBody =>
      'LedgerでEthereumアプリを開いてから、「再試行」をタップしてください。';

  @override
  String get ledgerInstallAppStep =>
      'Ledger Liveを使って、LedgerにEthereumアプリをインストールしてください';

  @override
  String get ledgerUpdateAppStep =>
      'Ledger Liveを使って、LedgerのEthereumアプリを更新してください';

  @override
  String get ledgerAppStoreRetryBody => '完了したら、「再試行」をタップしてください。';

  @override
  String get ledgerCheckingAccountStep => 'アカウントを確認中';

  @override
  String get ledgerCheckingAccountBody => 'このLedgerがこのアカウントと一致することを確認しています。';

  @override
  String get ledgerReviewTitle => '確認';

  @override
  String get ledgerReviewBody => '詳細を確認してください。Ledgerで承認するまで何も実行されません。';

  @override
  String get ledgerReadableNote =>
      'Ledgerにこれらの詳細が表示されます。承認する前に一致することを確認してください。';

  @override
  String get ledgerOpaqueNote =>
      'Ledgerには詳細ではなくコードが表示されます。承認する前にここで詳細を確認してください。';

  @override
  String get ledgerApproveStep => 'Ledgerで承認';

  @override
  String get ledgerApproveStepBody => 'Ledgerでリクエストを確認し、承認してください。';

  @override
  String get ledgerSubmittingStep => '送信中';

  @override
  String get ledgerSubmittingBody => 'Ledgerで承認されました。リクエストを送信しています。';

  @override
  String get ledgerPendingStatus => '送信しました。承認を待っています。';

  @override
  String get ledgerPendingBody => 'この画面は閉じても大丈夫です。引き続き確認し、二重に送信することはありません。';

  @override
  String get ledgerCheckStatus => 'ステータスを確認';

  @override
  String get ledgerApprovalFailedTitle => '完了しませんでした';

  @override
  String get ledgerApproveAgain => 'もう一度承認';

  @override
  String get ledgerApprovalClose => '閉じる';

  @override
  String get ledgerRejectedAfterSignature =>
      'Ledgerでリクエストを拒否しました。再試行する前にアクティビティを確認してください。';

  @override
  String get ledgerDisconnectedAfterSignature =>
      '承認後にLedgerの接続が切れました。再試行する前にアクティビティを確認してください。';

  @override
  String get ledgerErrorCheckActivity =>
      'Ledgerでの承認後に問題が発生しました。再試行する前にアクティビティを確認してください。';

  @override
  String get ledgerErrorAppAuthDeclined => '続けるには本人確認を行ってください。';

  @override
  String get ledgerErrorActionBlocked => 'この操作はLedgerアカウントではまだ利用できません。';

  @override
  String get ledgerErrorGeoBlocked =>
      'お使いのインターネット接続の地域では投資が制限されています。実際の所在地と異なる場合は、VPNの設定を確認してください。';

  @override
  String get ledgerErrorTradingDisabled => '投資は一時的に利用できません。後でもう一度お試しください。';

  @override
  String get ledgerErrorAccountUnsupported => 'この予測アカウントはまだKuteでサポートされていません。';

  @override
  String get ledgerErrorDetailsChanged => '詳細が変更されました。承認する前にもう一度確認してください。';

  @override
  String get ledgerErrorNonceRejected =>
      'リクエストが受理される前に有効期限が切れました。再試行するにはもう一度承認してください。';

  @override
  String get ledgerErrorVenueRejected => 'リクエストは受理されませんでした。アカウントに変更はありません。';

  @override
  String get ledgerPriceUnavailable => '価格を取得できません';

  @override
  String ledgerAvailableAmount(String amount) {
    return '利用可能：$amount';
  }

  @override
  String get ledgerSummaryAction => '操作';

  @override
  String get ledgerSummaryAmount => '金額';

  @override
  String get ledgerSummaryMarket => 'マーケット';

  @override
  String get ledgerSummaryOutcome => '結果';

  @override
  String get ledgerSummaryShares => 'シェア';

  @override
  String get ledgerSummaryMinProceeds => '最低受取額';

  @override
  String get ledgerSummaryDestination => '送金先';

  @override
  String get ledgerSummaryFrom => '移動元';

  @override
  String get ledgerSummaryTo => '移動先';

  @override
  String get ledgerSummarySide => '売買';

  @override
  String get ledgerSummarySize => '数量';

  @override
  String get ledgerSummaryLeverage => 'レバレッジ';

  @override
  String get ledgerSummaryPriceType => '価格';

  @override
  String get ledgerSummaryLimitPrice => '最も不利な価格';

  @override
  String get ledgerSummaryFeeRate => '手数料率';

  @override
  String get ledgerSummaryBuilder => '手数料の受取先';

  @override
  String get ledgerSellSlippageNote =>
      '現在の最良買い気配から最大5%低い範囲で、利用可能な最良価格で今すぐ売却します。';

  @override
  String get ledgerSellTooSmall => 'この金額は売却するには少なすぎます。';

  @override
  String get ledgerSold => '売却済み';

  @override
  String get ledgerClaimTitle => '払い戻しを受け取る';

  @override
  String get ledgerClaimSubtitle => '受け取りはそれぞれLedgerで承認します。';

  @override
  String get ledgerClaimOneAtATime => '受け取りはマーケットごとに1件ずつ承認します。';

  @override
  String get ledgerClaimNotReady => 'この結果はまだ確定していません。後でもう一度お試しください。';

  @override
  String get ledgerClaimRowSubmitted => '送信済み';

  @override
  String get ledgerClaimRowPending => '待機中';

  @override
  String get ledgerClaimSubmitted => '受け取りを送信しました。ネットワークの承認後に資金が届きます。';

  @override
  String get ledgerWithdrawTitle => 'ビットコインに出金';

  @override
  String get ledgerWithdrawSubtitle => '予測の現金をLedgerのビットコインアカウントに送金します。';

  @override
  String get ledgerWithdrawDestination => 'Ledgerのビットコインアカウント';

  @override
  String get ledgerWithdrawCta => 'Ledgerを接続して出金';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'まずこの資金を出金可能な状態にしてください。これはLedgerでの別の承認です。';

  @override
  String get ledgerWithdrawUnwrapCta => '資金を出金可能にする';

  @override
  String get ledgerWithdrawNotEnough => 'このアカウントにはこの金額に必要な現金がありません。';

  @override
  String get ledgerUnwrapSummary => '資金を出金可能にする';

  @override
  String get ledgerUnwrapDone => '資金を出金できるようになりました';

  @override
  String get ledgerTransferTitle => '資金を移動';

  @override
  String get ledgerMoveCta => 'Ledgerを接続して移動';

  @override
  String get ledgerTransferDone => '資金を移動しました';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Ledgerでの投資はまだ利用できません。Ledgerに詳細ではなくコードが表示されるため、現在は無効にしています。';

  @override
  String get depositToTrade => '入金して投資';

  @override
  String get depositToPredict => '入金して予測';

  @override
  String slipDepositIncoming(String amount) {
    return '入金処理中 · $amount';
  }

  @override
  String get slipDepositIncomingNote => 'お金は送金中です。到着するとこのボタンが使えるようになります。';

  @override
  String get slipOtherOrderPlacingNote => '別の注文をまだ発注中です。完了したらこの注文を発注できます。';

  @override
  String get betOtherPredictionPlacingNote => '別の予測をまだ注文中です。完了したらこの予測を注文できます。';

  @override
  String get slipDepositAddMore => 'さらに追加';

  @override
  String get slipDepositFailedNote => '入金が完了しませんでした。もう一度入金できます。';

  @override
  String get ledgerOrderStepsNote =>
      'Ledgerで最大3回の承認を求められる場合があります。初回のみの手数料承認、レバレッジ、注文の3つです。';

  @override
  String get ledgerOrderMarketPrice => '成行';

  @override
  String get ledgerOrderTooSmall => 'この金額は最小注文サイズを下回っています。';

  @override
  String get ledgerOrderFilled => '約定済み';

  @override
  String get ledgerOrderPlaced => '注文しました';

  @override
  String get ledgerOrderCancelled => '注文をキャンセルしました';

  @override
  String get ledgerCancelOrderSummary => '注文をキャンセル';

  @override
  String get ledgerCancelOrderCta => 'Ledgerを接続してキャンセル';

  @override
  String get ledgerVerifyAddressTitle => 'Ledgerでアドレスを確認';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'ビットコインは$nameのこのアドレスに届きます。Ledgerに同じアドレスが表示された場合のみ承認してください。';
  }

  @override
  String get ledgerVerifyAddressLabel => '受取アドレス';

  @override
  String get ledgerVerifyAddressButton => 'Ledgerで確認';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Ledgerを確認してください。アドレスが一致する場合のみ承認してください。';

  @override
  String get ledgerVerifyAddressMismatch => 'Ledgerのアドレスが一致しません。購入は行われていません。';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'このLedgerアカウントはアドレスを表示できません。購入は行われていません。';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Cash Appで購入するには、Ledgerでアドレスを確認してください。';

  @override
  String get routeUnavailableNothingSent => 'この送金は現在ご利用いただけません。何も送金されていません。';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'この送金の最小額は$minimumです。';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'この送金の最大額は$maximumです。';
  }

  @override
  String get routeAmountTooSmallGeneric => 'この金額はこの送金の最小額を下回っています。';

  @override
  String get routeAmountTooLargeGeneric => 'この金額はこの送金の最大額を超えています。';

  @override
  String get routeAmountLiquidity =>
      'この金額は現在このルートで処理できる額を超えています。より少ない金額でお試しください。';

  @override
  String get settlementExpiredNothingSent =>
      '送金前にこの価格の有効期限が切れました。アカウントから資金は移動していません。';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Ledgerで承認している間に価格の有効期限が切れました。何も送金されていません。新しい価格を確認して、もう一度承認してください。';

  @override
  String get settlementRegistering => '送信しました。送金を登録しています。';

  @override
  String get settlementFundingUnknownBody =>
      '送金が完了したかどうかを確認できませんでした。現在確認中で、二重に送金することはありません。';

  @override
  String get withdrawalStillSettlingBody =>
      '出金は送信済みで、まだ精算中です。追跡を続けており、二重に送金することはありません。';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      '以前の出金がまだ精算中のため、新たな送金は行われていません。完了後にもう一度お試しください。';

  @override
  String get settlementBlockedPending => 'このルートの以前の送金を確認中です。解決後にもう一度お試しください。';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      '送金前に価格が変わりました。アカウントから資金は移動していません。続けるにはもう一度確定してください。';

  @override
  String get ledgerFundInvestingTitle => '投資にビットコインを追加';

  @override
  String get ledgerFundInvestingSubtitle => 'Ledgerから';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledgerで$count回の確認を求められます。まず返金先アドレス、次にビットコインのトランザクションです。';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'ビットコインネットワークがトランザクションを承認するまで、資金は使用できません。1時間以上かかる場合があります。';

  @override
  String get ledgerFundAmountLabel => '送金額';

  @override
  String get ledgerFundConnectCta => 'Ledgerを接続して投資';

  @override
  String get ledgerFundApproveCta => 'Ledgerで承認';

  @override
  String get ledgerFundStepConnect => 'Ledgerを接続し、Bitcoinアプリを開いてください';

  @override
  String get ledgerFundStepConfirmRefund => 'Ledgerで返金先アドレスを確認して承認してください';

  @override
  String get ledgerFundStepQuote => '価格を取得中';

  @override
  String get ledgerFundStepPrepare => 'トランザクションを準備中';

  @override
  String get ledgerFundStepSign => 'Ledgerで金額とアドレスを確認して承認してください';

  @override
  String get ledgerFundStepBroadcast => 'ビットコインネットワークに送信中';

  @override
  String get ledgerFundReviewRefund => '返金先アドレス';

  @override
  String get ledgerFundReviewExpires => '価格の有効期間';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds秒';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      '承認する前に、Ledgerのアドレスと金額がこの画面と一致することを確認してください。';

  @override
  String get ledgerFundSentMessage => 'ビットコインを送金しました';

  @override
  String get ledgerFundSentDetail => '承認を待っています。';

  @override
  String get ledgerFundInvalidAmount => '有効な金額を入力してください。';

  @override
  String get ledgerFundGenericError => '問題が発生しました。何も送金されていません。もう一度お試しください。';

  @override
  String get ledgerFundQuoteFailed => '価格を取得できませんでした。何も送金されていません。もう一度お試しください。';

  @override
  String get ledgerFundBuildFailed => 'このトランザクションを準備できませんでした。何も送金されていません。';

  @override
  String get ledgerFundSignedTxMismatch =>
      '署名済みトランザクションが確認した内容と一致しません。何も送金されていません。';

  @override
  String get ledgerFundAddressMismatch =>
      'Ledgerのアドレスがこのアカウントと一致しません。何も送金されていません。';

  @override
  String get ledgerFundFingerprintMissing =>
      'このLedgerで資金を移動する前に、もう一度インポートしてください。';

  @override
  String get ledgerFundRouteUnavailable => 'この送金は現在ご利用いただけません。何も送金されていません。';

  @override
  String get ledgerFundOutcomeUnknown =>
      '送金されたかどうかを確認できませんでした。再試行する前にLedgerアカウントを確認してください。';

  @override
  String get ledgerWithdrawInvestingTitle => 'Ledgerのビットコインに出金';

  @override
  String get ledgerWithdrawNotAvailableYet => 'Ledgerへの出金はまだ利用できません。';

  @override
  String get ledgerWithdrawAmountLabel => '出金額';

  @override
  String get ledgerWithdrawBalanceUnavailable => '残高を読み込めませんでした。';

  @override
  String get ledgerWithdrawExceedsAvailable => '利用可能額を超えています。';

  @override
  String get ledgerWithdrawConnectCta => 'Ledgerを接続して出金';

  @override
  String get ledgerWithdrawStepConfirmRecipient => 'Ledgerで受取アドレスを確認して承認してください';

  @override
  String get ledgerWithdrawStepSend => 'Ledgerで送金を承認してください';

  @override
  String get ledgerWithdrawReviewSend => '出金額';

  @override
  String get ledgerWithdrawReviewReceive => '受取額（概算）';

  @override
  String get ledgerWithdrawReviewTo => 'Ledgerへ';

  @override
  String get ledgerWithdrawSentMessage => '出金を送信しました';

  @override
  String get ledgerPmFundExplainerTitle => '予測にビットコインを追加';

  @override
  String get ledgerPmFundExplainerSubtitle => '始める前に、Ledgerでの手順をご確認ください。';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ledgerで$count回の承認',
      one: 'Ledgerで1回の承認',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'まずビットコインのトランザクションを承認します。着金後、資金を利用可能にするためにもう1回承認します。';

  @override
  String get ledgerPmFundConfirmationsTitle => 'ビットコインには承認が必要です';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'ビットコインはネットワークの承認後に届きます。通常10〜60分かかります。';

  @override
  String get ledgerPmFundUnavailableTitle => '資金はすぐには使用できません';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Ledgerで利用可能にするまで、資金を予測に使用することはできません。';

  @override
  String get ledgerPmDeployConfirmLabel => '予測アカウントを作成する';

  @override
  String get ledgerPmDeployConfirmBody =>
      'このLedgerにはまだ予測アカウントがありません。KuteがLedgerに紐づくアカウントを作成します。承認や手数料は不要です。';

  @override
  String get ledgerPmDeployConfirmHint => '続けるには上のボックスにチェックを入れてください。';

  @override
  String get ledgerPmExplainerContinue => '続ける';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Ledgerに出金';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      '利用可能な現金はビットコインに変換され、デバイスで確認したLedgerのアドレスに送金されます。';

  @override
  String get ledgerPmWithdrawUnavailable => 'Ledgerへの出金はまだ利用できません。';

  @override
  String get ledgerPmWithdrawPositionsTitle => '保有中の予測はそのまま残ります';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      '出金できるのは利用可能な現金のみです。予測を含めるには、先に売却するか払い戻しを受け取ってください。';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保有中の予測が$count件あります。これらは出金できません。先に売却するか払い戻しを受け取ってください。',
      one: '保有中の予測が1件あります。これは出金できません。先に売却するか払い戻しを受け取ってください。',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ledgerで$count回の承認',
      one: 'Ledgerで1回の承認',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      '現金の一部が予測に使用されている場合は、まずその解放を承認します。その後、送金を承認します。';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Ledgerにはコードが表示されます';

  @override
  String get ledgerPmWithdrawArrivalTitle => '承認後に着金';

  @override
  String get ledgerPmFundSentHeadline => 'ビットコインを送金しました';

  @override
  String get ledgerPmFundSentDetail => '承認を待っています。';

  @override
  String get ledgerPmFundsAvailableHeadline => '変換を送信しました';

  @override
  String get ledgerPmFundsAvailableDetail => 'ネットワークの承認後に資金が利用可能になります。';

  @override
  String get ledgerPmWithdrawSentHeadline => '出金を送信しました';

  @override
  String get ledgerPmWithdrawSentDetail => 'Orchestraとネットワークの承認後に届きます。';

  @override
  String get ledgerPmFundSheetConfirmations =>
      '今Ledgerで2回の承認を求められます。返金先アドレスと、ビットコインのトランザクションです。ビットコインの着金後、資金を利用可能にするためにもう1回承認します。';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'ビットコインが承認され、資金を利用可能にするまで、予測には使用できません。';

  @override
  String get ledgerPmFundSheetDeploy => 'まず予測アカウントが作成されます。承認や手数料は不要です。';

  @override
  String get ledgerPmFundConnectCta => 'Ledgerを接続して続ける';

  @override
  String get ledgerPmFundStepPlan => '予測アカウントを確認中';

  @override
  String get ledgerPmFundStepQuote =>
      'Ledgerで返金先アドレスを確認して承認してください。その後、価格を取得します。';

  @override
  String get ledgerPmFundReviewAccount => '予測アカウント';

  @override
  String get ledgerPmFundReviewNextStep =>
      'ビットコインの着金後、Ledgerでもう1回承認すると、予測で資金が利用可能になります。';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'この予測アカウントはLedgerから資金を受け取れません。何も送金されていません。';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      '先に予測アカウントの作成を確認してください。何も送金されていません。';

  @override
  String get ledgerPmFundErrorAccountPending =>
      '予測アカウントはまだ作成中です。1分ほどしてからもう一度お試しください。何も送金されていません。';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'このLedgerと一致しないアドレスがありました。何も送金されていません。';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      '予測アカウントを読み取れませんでした。何も送金されていません。もう一度お試しください。';

  @override
  String get ledgerPmMakeAvailableCta => '資金を利用可能にする';

  @override
  String get ledgerPmMakeAvailableTitle => '資金を利用可能にする';

  @override
  String get ledgerPmMakeAvailableSubtitle => '着金した資金を予測に使用します';

  @override
  String get ledgerPmMakeAvailableTabNote => '着金した資金の一部は、まだ予測に使用できません。';

  @override
  String get ledgerPmMakeAvailableBody =>
      'ビットコインが予測アカウントに届きました。もう1つの手順で、予測に使用する現金に変換します。';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledgerで1回の承認を求められます。詳細ではなくコードが表示されるため、先にここで金額を確認してください。';

  @override
  String get ledgerPmMakeAvailableAmountLabel => '利用可能にする金額';

  @override
  String get ledgerPmMakeAvailableNothing => '利用可能にするのを待っている着金済みの資金はありません。';

  @override
  String get ledgerPmMakeAvailablePending => 'この変換はまだ確認中です。もう一度承認する必要はありません。';

  @override
  String get settlementOpenLedgerAccount => 'Ledgerアカウントを開く';

  @override
  String get routePausedBody => 'この操作は現在一時停止中です。残高や処理中の送金に影響はありません。';

  @override
  String get stepUpBiometricUnavailable =>
      '現在Face IDを利用できません。続けるにはKuteのPINを入力してください。';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      '現在指紋認証を利用できません。続けるにはKuteのPINを入力してください。';

  @override
  String get stepUpBiometricChanged =>
      'この端末のFace IDが変更されました。続けるにはKuteのPINを入力してください。';

  @override
  String get stepUpDetailsChanged =>
      '確定後に金額、価格、または送金先が変更されました。詳細を確認して、もう一度確定してください。';

  @override
  String get stepUpReviewAgain => 'もう一度確認';

  @override
  String stepUpReasonSend(String amount) {
    return '$amountの送金を確定';
  }

  @override
  String stepUpReasonBet(String amount) {
    return '$amountの予測を確定';
  }

  @override
  String get stepUpReasonSell => 'ポジションの売却を確定';

  @override
  String stepUpReasonOrder(String market) {
    return '$marketの注文を確定';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return '$amountの入金を確定';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return '$amountの出金を確定';
  }

  @override
  String get stepUpReasonRevealSeed => 'リカバリーフレーズを表示';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return '$nameに切り替え';
  }

  @override
  String get stepUpReasonRemoveWallet => 'このウォレットを削除';

  @override
  String get stepUpReasonBiometrics => '生体認証によるロック解除を変更';

  @override
  String get removeWalletNotBackedUpTitle => 'このウォレットはバックアップされていません';

  @override
  String get removeWalletNotBackedUpBody => '12単語がない状態で削除すると、復元できなくなります。';

  @override
  String get removeWalletBackUpFirst => '先にバックアップ';

  @override
  String get removeWalletAnyway => '削除する';

  @override
  String get pendingIntentExpired => '待機中の注文の有効期限が切れました。発注するにはもう一度確定してください。';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ポートフォリオの$count件の注文を確定',
      one: 'ポートフォリオの注文を確定',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired => '承認の有効期限が切れました。この注文をもう一度行ってください。';

  @override
  String get stepUpApprovalExpired => '承認の有効期限が切れました。続けるにはもう一度確定してください。';

  @override
  String get feeUiEstimatedFee => '推定手数料';

  @override
  String get feeUiYouReceiveAtLeast => '最低受取額';

  @override
  String get feeUiShownBeforeYouConfirm => '確定前に表示されます';

  @override
  String get feeUiIncludedInTheAmountYouReceive => '受取額に含まれます';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      '推定値です。正確な手数料は確定前に表示されます。';

  @override
  String get feeUiTakenFromTheAmountYouSend => '送金額から差し引かれます。';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute手数料（$rate）';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return '友達紹介の割引（$discount）が適用されています。';
  }

  @override
  String get feeUiUnavailable => '取得できません';

  @override
  String get feeUiEnterAnAmount => '金額を入力';

  @override
  String get feeUiCalculating => '計算中…';

  @override
  String get feeUiUnavailableRetry => '取得できません · 再試行';

  @override
  String get feeUiTotalUnavailable => '合計を取得できません';

  @override
  String get feeUiExchangeFeeEstimate => '取引所手数料（推定）';

  @override
  String get feeUiKuteFee => 'Kute手数料';

  @override
  String get feeUiPolymarketFee => 'Polymarket手数料';

  @override
  String get feeUiEstimatedProceedsAfterFees => '手数料差引後の推定受取額';

  @override
  String get feeUiConversionFeeEstimate => '変換手数料（推定）';

  @override
  String get feeUiBridgeWithdrawalFee => 'ブリッジ出金手数料';

  @override
  String get feeUiNetworkFee => 'ネットワーク手数料';

  @override
  String get feeUiBitcoinNetworkFee => 'ビットコインネットワーク手数料';

  @override
  String get feeUiShownOnLedgerBeforeSigning => '署名前にLedgerに表示されます';

  @override
  String get feeUiCoveredByRelayer => 'リレイヤーが負担';

  @override
  String get feeUiPaidFee => '支払った手数料';

  @override
  String get feeUiFeeRebate => '手数料リベート';

  @override
  String get feeUiPaidTradingFee => '支払った取引手数料';

  @override
  String get feeUiNotReportedInActivity => 'アクティビティに記録されていません';

  @override
  String get feeUiProviderQuote => 'プロバイダーの見積もり';

  @override
  String get feeUiEntryHistoryUnavailable => 'エントリー履歴を取得できません';

  @override
  String get feeUiEntryCapitalUnavailable => 'エントリー時の元本を取得できません';

  @override
  String get feeUiAvailableAfterSelling => '売却後に利用可能';

  @override
  String get feeUiVsHoldingBitcoin => 'ビットコイン保有との比較';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'ポジションとビットコイン保有の比較';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      '推定 · ビットコインの日次価格 · 手数料差引前';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      '現在のポジション · エントリー日のビットコイン価格 · 手数料差引前';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'ビットコインを保有した場合を上回っています。';

  @override
  String get feeUiBehindHoldingBitcoin => 'ビットコインを保有した場合を下回っています。';

  @override
  String
      get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
          '変換に含まれます。ネットワーク手数料と為替スプレッドが別途かかる場合があります。';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'テイカーとして約定した場合です。メイカー手数料はより低い場合があります。';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice => '最終的な手数料は約定価格によって決まります。';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      '約定金額に対してかかります。最終的な手数料は変動する場合があります。リベートは差し引かれていません。';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      '取引所の手数料はマーケットにより異なります。Kute手数料は下に表示されています。';

  @override
  String get feeUiIncludesAnyKuteBuilderFee => 'Kuteのビルダー手数料を含みます。';

  @override
  String get feeUiTransferFee => '送金手数料';

  @override
  String get feeUiNotQuotedByVenue => '取引所から見積もりなし';

  @override
  String get coinLabelHint => '名前を付ける';

  @override
  String get coinBlockHeight => 'ブロック高';

  @override
  String get coinsEmptyHint => 'このウォレットの同期が完了すると、ここにコインが表示されます。';

  @override
  String get coinLabelsLocal => 'ラベルはこの端末にのみ保存されます。リカバリーフレーズでは復元されません。';

  @override
  String get coinLabelInheritedHint => '空欄にすると取引のラベルが使用されます。';

  @override
  String get coinLabelSaveFailed => 'ラベルを保存できませんでした。もう一度お試しください。';

  @override
  String get coinAddTransactionLabel => '取引にラベルを付ける';

  @override
  String get coinTransactionLabel => '取引のラベル';

  @override
  String get coinDetails => 'コインの詳細';

  @override
  String get coinAddLabel => 'コインにラベルを付ける';

  @override
  String get coinLabel => 'コインのラベル';

  @override
  String get coinOutput => 'アウトプット';

  @override
  String get coinSelection => 'コインの選択';

  @override
  String get coinSelectionAutomatic => '自動';

  @override
  String get coinSelectionHelp => '使用するコインを選択してください。すべて未選択のままにすると自動で選択されます。';

  @override
  String get coinSelectionInsufficient => '選択したコインで支払いとネットワーク手数料をまかなう必要があります。';

  @override
  String get feeUiAddFundsToContinue => '続けるには資金を追加してください';

  @override
  String get feeUiPriceUnavailable => '価格を取得できません';

  @override
  String get feeUiEstimateUnavailable => '見積もりを取得できません';

  @override
  String get feeUiVariesByMarket => 'マーケットにより異なります';

  @override
  String get feeUiAvailableAfterAccountSetup => 'アカウント設定後に利用可能';

  @override
  String get feeUiChooseALargerAmount => 'より大きな金額を選択してください';

  @override
  String get feeUiShownInCashApp => 'Cash Appに表示されます';

  @override
  String get feeUiInsufficientBalance => '残高が不足しています';

  @override
  String get feeUiUpdatingBalance => '残高を更新中';

  @override
  String get feeUiBalanceUnavailable => '残高を取得できません';

  @override
  String get walletImportedConfirmation => 'ウォレットをインポートしました';

  @override
  String get errorCopyGeneric => '問題が発生しました。もう一度お試しください。';

  @override
  String get errorCopyOffline => 'オフラインのようです。接続を確認してもう一度お試しください。';

  @override
  String get errorCopyTimeout => '時間がかかりすぎました。もう一度お試しください。';

  @override
  String get errorCopyLocked => '先にKuteのロックを解除してから、もう一度お試しください。';

  @override
  String get errorCopyBusy => 'ウォレットはまだ同期中です。しばらくしてからもう一度お試しください。';

  @override
  String get errorCopyInsufficientFunds => 'この金額とネットワーク手数料に対して資金が不足しています。';

  @override
  String get errorCopyInvalidInput => '入力内容を確認して、もう一度お試しください。';

  @override
  String get sendAmountUnitTitle => '金額の単位';

  @override
  String get sendAmountUnitSubtitle => '金額を入力する単位を選択してください。';

  @override
  String get sendUnitSats => 'ビットコイン（sats）';

  @override
  String get sendUnitBtc => 'ビットコイン';

  @override
  String get currencyNameUsd => '米ドル';

  @override
  String get currencyNameEur => 'ユーロ';

  @override
  String get currencyNameBrl => 'ブラジルレアル';

  @override
  String get currencyNameGbp => '英ポンド';

  @override
  String get currencyNameChf => 'スイスフラン';

  @override
  String get chartToolTrendLine => 'トレンドライン';

  @override
  String get chartToolLevel => '水平線';

  @override
  String get chartToolRay => 'レイ';

  @override
  String get chartToolRectangle => '長方形';

  @override
  String get chartToolFibonacci => 'フィボナッチ・リトレースメント';

  @override
  String get chartToolText => 'テキストメモ';

  @override
  String get chartToolHorizontalRay => '水平レイ';

  @override
  String get chartToolVerticalLine => '垂直線';

  @override
  String get chartToolExtendedLine => '延長線';

  @override
  String get chartToolParallelChannel => '平行チャネル';

  @override
  String get chartToolLongPosition => 'ロングポジション';

  @override
  String get chartToolShortPosition => 'ショートポジション';

  @override
  String get chartToolPriceRange => '価格範囲';

  @override
  String get chartToolDateRange => '期間';

  @override
  String get chartToolDateAndPriceRange => '期間と価格範囲';

  @override
  String get chartToolsButton => 'ツール';

  @override
  String get chartStyleTitle => 'チャートの種類';

  @override
  String get hlAdvancedChart => '高度なチャート';

  @override
  String get optionAdvancedChartSub => '描画とインジケーター';

  @override
  String get optionAboutMarketSub => '統計と板情報';

  @override
  String get optionAddMarginSub => '清算価格から遠ざける';

  @override
  String get optionPositionDetailsSub => 'サイズ・エントリー・ファンディング';

  @override
  String optionEndsOn(String date) {
    return '$dateに終了';
  }

  @override
  String optionEndedOn(String date) {
    return '$dateに終了済み';
  }

  @override
  String get optionHowItResolves => '確定の仕組み';

  @override
  String get optionViewMarketSub => 'チャートと確率';

  @override
  String get optionPredictionDetailsSub => 'シェアと購入価格';

  @override
  String get optionProtectSellSub => '指定価格で売却';

  @override
  String get chartStyleCandles => 'ローソク足';

  @override
  String get chartStyleHollow => '中空ローソク足';

  @override
  String get chartStyleBars => 'バー';

  @override
  String get chartStyleHeikinAshi => '平均足';

  @override
  String get chartStyleLine => 'ライン';

  @override
  String get chartStyleArea => 'エリア';

  @override
  String get chartStyleBaseline => 'ベースライン';

  @override
  String get chartToolGroupLines => 'ライン';

  @override
  String get chartToolGroupShapes => '図形';

  @override
  String get chartToolGroupPositions => 'ポジション';

  @override
  String get chartToolGroupMeasure => '計測';

  @override
  String get chartToolGroupNotes => 'メモ';

  @override
  String chartHintTapToPlace(String tool) {
    return 'チャートをタップして配置：$tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'チャート上をドラッグして描画：$tool';
  }

  @override
  String get chartHintAdjust => 'ハンドルをドラッグして調整し、線をドラッグして移動します。';

  @override
  String get chartHintPickTool => 'ツールを選択するか、描画をタップして編集してください。';

  @override
  String get chartMoveOrderTitle => '注文を移動';

  @override
  String get chartMoveOrderCta => '注文を移動';

  @override
  String chartOrderMoved(String price) {
    return '注文を$priceに移動しました';
  }

  @override
  String get chartOrderMoveFailed => '注文を移動できませんでした。注文は元の位置のままです。';

  @override
  String get chartUndo => '元に戻す';

  @override
  String get chartRedo => 'やり直す';

  @override
  String get chartDelete => '描画を削除';

  @override
  String get chartMagnet => 'ローソク足の価格にスナップ';

  @override
  String get chartNoteHint => 'このチャートにメモを追加';

  @override
  String get chartEditNote => 'メモを編集';

  @override
  String get chartNeutralColor => 'ニュートラルカラー';

  @override
  String get chartUpColor => '緑';

  @override
  String get chartDownColor => '赤';

  @override
  String get chartHighlightColor => '琥珀色';

  @override
  String get chartVolume => '出来高';

  @override
  String get chartLogScale => '対数スケール';

  @override
  String get chartVwapWindow => '表示中のローソク足のVWAP';

  @override
  String get chartIndicators => 'インジケーター';

  @override
  String get chartInterval => '時間足';

  @override
  String get chartIntervalMinute => '1分';

  @override
  String get chartIntervalMinuteHint => 'リアルタイムの値動き';

  @override
  String get chartIntervalFiveMinutes => '5分';

  @override
  String get chartIntervalFiveMinutesHint => '今日の値動き';

  @override
  String get chartIntervalFifteenMinutes => '15分';

  @override
  String get chartIntervalFifteenMinutesHint => '直近1日';

  @override
  String get chartIntervalHour => '1時間';

  @override
  String get chartIntervalHourHint => 'ここ数日';

  @override
  String get chartIntervalFourHours => '4時間';

  @override
  String get chartIntervalFourHoursHint => 'ここ数週間';

  @override
  String get chartIntervalDay => '1日';

  @override
  String get chartIntervalDayHint => 'ここ数か月';

  @override
  String get chartIntervalWeek => '1週間';

  @override
  String get chartIntervalWeekHint => '長期の流れ';

  @override
  String get chartSelectTool => '描画を選択して編集';

  @override
  String get chartStopDrawing => '描画を終了';

  @override
  String get chartRemoveAllTitle => 'すべての描画を削除';

  @override
  String get chartRemoveAllBody =>
      'このチャート上のすべての描画が削除されます。チャートを開いている間は「元に戻す」で復元できます。';

  @override
  String get chartRemoveAllCta => 'すべて削除';

  @override
  String get portfolioPerformanceUnavailable => 'パフォーマンスを取得できません';

  @override
  String get portfolioStatRealized => '実現益';

  @override
  String get portfolioStatAmountPredicted => '予測に使った金額';

  @override
  String get portfolioStatCount => '予測数';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$priceで$sharesシェア';
  }

  @override
  String get ledgerBetReviewTitle => '予測を確認';

  @override
  String get ledgerBetMaxSpend => '最大支出額';

  @override
  String get ledgerBetMinShares => '最低シェア数（手数料差引前）';

  @override
  String get ledgerBetWorstPrice => '上限価格';

  @override
  String get ledgerBetVerifyCash => 'Ledgerを接続して、予測の残高と未約定注文を確認してください。';

  @override
  String get ledgerBetCashUnavailable => '予測の残高と未約定注文を確認できませんでした。もう一度お試しください。';

  @override
  String get ledgerBetInsufficientCash =>
      'この予測は利用可能な現金を超えています。先に入金するか、着金した資金を利用可能にしてください。';

  @override
  String get ledgerBetPending => '以前の予測がまだ確認中です。次の予測を注文する前にステータスを確認してください。';

  @override
  String get ledgerBetSubmitted => '予測を送信しました';

  @override
  String get ledgerBetDetailsChanged =>
      'マーケットまたはアカウントの詳細が変更されました。予測をもう一度確認してください。';

  @override
  String get ledgerBetUnavailable => 'このLedgerアカウントではまだ予測を注文できません。';

  @override
  String get ledgerBetCheckStatus => '予測のステータスを確認';

  @override
  String get chartPriceDelayed => '価格は遅延しています';

  @override
  String get chartMaxLeverage => '最大レバレッジ';

  @override
  String get chartInstrument => '銘柄';

  @override
  String get chartYourInvestment => 'あなたの投資';

  @override
  String get chartBoughtAt => '購入価格';

  @override
  String get chartSoldAt => '売却価格';

  @override
  String get chartManage => '管理';

  @override
  String get chartPositionSize => 'ポジションサイズ';

  @override
  String get chartLeverage => 'レバレッジ';

  @override
  String get chartLiquidationPrice => '清算価格';

  @override
  String get chartYouHold => '保有数量';

  @override
  String polyPosIfReaches(String side) {
    return '$sideがこの確率なら';
  }

  @override
  String get polyPosWorthNow => '現在の価値';

  @override
  String get polyPosWorthThen => 'その時の価値';

  @override
  String get polyPosNow => '現在';

  @override
  String polyPosIfWins(String side) {
    return '$sideが勝てば';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return '$percent%で売却を設定';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return '$priceで購入してから';
  }

  @override
  String get polyPosDragHint => '針をドラッグすると、その時の価値がわかります';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$priceから$percent';
  }

  @override
  String polyPosYourAvg(String price) {
    return '平均取得 $price';
  }

  @override
  String get chartNoData => 'チャートデータがありません';

  @override
  String get ledgerBetPrepared => '支出が有効になりました。続けるには予測を確認してください。';

  @override
  String get moveAddPredictions => '予測に追加';

  @override
  String get moveAddInvesting => '投資に追加';

  @override
  String get moveWithdrawPredictions => '予測から出金';

  @override
  String get moveWithdrawInvesting => '投資から出金';

  @override
  String get moveBuyBitcoin => 'ビットコインを購入';

  @override
  String get dollarDeposit => 'Investments deposit';

  @override
  String get dollarWithdrawal => 'ドルの出金';

  @override
  String get moveSellBitcoin => 'ビットコインを売却';

  @override
  String get moveTransfer => '資金を移動';

  @override
  String get moveVerb => '移動';

  @override
  String get moveToBitcoin => 'ビットコインへ移す';

  @override
  String get moveAdd => '追加';

  @override
  String get moveWithdraw => '出金';

  @override
  String get moveBuy => '購入';

  @override
  String get moveSell => '売却';

  @override
  String get moveFailure => '移動を完了できませんでした。再試行する前にステータスを確認してください。';

  @override
  String get moveInvestingBalance => '投資残高';

  @override
  String moveAmountArrived(String amount) {
    return '$amountが支払い用アカウントに届きました';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amountを$nameに送金しました。承認を待っています。';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引',
      one: '1件の取引',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => '予測での支出を許可';

  @override
  String get ledgerSummaryContracts => '許可するコントラクト';

  @override
  String get ledgerPmEnableShareTrading => '売却と受け取りを許可';

  @override
  String get feeBitcoinNetwork => 'ビットコインネットワーク';

  @override
  String get feeLightningNetwork => 'Lightning支払い';

  @override
  String get feePredictions => '予測の取引';

  @override
  String get feeConversion => '通貨の変換';

  @override
  String get feeApp => 'アプリ手数料';

  @override
  String get feeNoHistory => 'この期間の手数料はありません';

  @override
  String get feeTotalPaid => '手数料合計';

  @override
  String feeShareOfTotal(String share) {
    return '合計の$share%';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引',
      one: '1件の取引',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return '過去$count分間';
  }

  @override
  String get investingMinimumOrderUnknown => '最小注文サイズを下回っています。';

  @override
  String investingMinimumOrder(String amount) {
    return '最低金額は$amountです。';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return '各注文は$amount以上にしてください。';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amountが投資残高から差し引かれます。';
  }

  @override
  String get investingThinMarket =>
      '現在このマーケットは流動性が低い状態です。表示よりも不利な価格になる可能性があります。';

  @override
  String get investingFeeApprovalFailed => '手数料の承認が完了しませんでした。もう一度お試しください。';

  @override
  String get investingFeeSettingsUnavailable =>
      '投資の手数料設定を確認できませんでした。もう一度お試しください。';

  @override
  String get investingViewOrders => '注文を表示';

  @override
  String get investingViewPositions => 'ポジションを表示';

  @override
  String get investingBought => '購入';

  @override
  String get investingSold => '売却';

  @override
  String get investingBalanceUpdating => 'まもなく残高が更新されます。';

  @override
  String get investingNoFillConfirmed => '約定は確認されていません';

  @override
  String get investingPartiallyClosed => '一部決済';

  @override
  String get investingPositionClosed => 'ポジションを決済しました';

  @override
  String get investingAmountClosed => '決済数量';

  @override
  String get investingExitPrice => '決済価格';

  @override
  String get investingProfitBeforeCosts => '損益（手数料・ファンディング差引前）';

  @override
  String get investingStillOpen => '保有中';

  @override
  String get investingOrderAccepted => '注文しました';

  @override
  String get investingCloseOrderAccepted => '決済注文を出しました';

  @override
  String get investingOrderPendingFill =>
      '注文は受け付けられました。時間をかけて約定する場合があります。投資画面で確認またはキャンセルできます。';

  @override
  String get investingCurrentPrice => '現在の価格';

  @override
  String get investingInsufficientBalance => 'この注文に必要な残高が不足しています。';

  @override
  String get investingTradeRejected => '取引所がこのリクエストを拒否しました。再試行する前に注文を確認してください。';

  @override
  String get investingSubmissionUnknown =>
      '取引所から結果が確認されていません。再試行する前に注文と残高を確認してください。';

  @override
  String get betConfirmingWithVenue => 'Polymarketで確認中…';

  @override
  String get investingConfirmingWithExchange => '取引所で確認中…';

  @override
  String get investingOrderNotPlaced => 'この注文は成立しませんでした。何も注文されていません。';

  @override
  String get investingApprovalExpired =>
      '承認の有効期限が切れました。注文内容を確認して、もう一度承認してください。';

  @override
  String investingLeverageCapped(int max) {
    return 'お住まいの地域では、Kuteはレバレッジを$max倍までに制限しています。';
  }

  @override
  String get investingMarginMode => '証拠金モード';

  @override
  String get investingCrossMargin => '共有残高';

  @override
  String get investingIsolatedMargin => '個別残高';

  @override
  String get investingReturnOnInvestment => '投資収益率';

  @override
  String get investingCollateral => '担保';

  @override
  String get investingFundingPaid => '支払ったファンディング';

  @override
  String get investingFundingReceived => '受け取ったファンディング';

  @override
  String get investingDepositsUnavailable => '投資への入金は一時的に利用できません';

  @override
  String get investingWithdrawalsUnavailable => '投資からの出金は一時的に利用できません';

  @override
  String get betReceiptCost => '費用';

  @override
  String get betReceiptPayout => '的中時の払い戻し';

  @override
  String get betReceiptUpdating => '最終金額を更新中です。';

  @override
  String get betViewPrediction => '予測を表示';

  @override
  String get betSaleProceeds => '売却代金（手数料差引前）';

  @override
  String get betSaleReturn => '推定損益（手数料差引前）';

  @override
  String get betAddFundsToPredict => '資金を追加して予測';

  @override
  String get betMarketNotReady => 'このマーケットはまだ開始していません。しばらくしてからもう一度お試しください。';

  @override
  String get betSaleNoBuyers => '現在この結果を買う人はいません。待つか、シェアを保有し続けることができます。';

  @override
  String get betSaleTooThin => 'この価格では買い手が不足しています。より少ない数量でお試しいただくか、お待ちください。';

  @override
  String get betSaleBalanceChanged =>
      '利用可能なシェアが変わりました。ポジションを更新して、もう一度確認してください。';

  @override
  String get betMarketEndedReview =>
      'このマーケットは終了しました。ポジションを更新して、利用可能な操作を確認してください。';

  @override
  String get betApprovalRefresh => '承認を確認できませんでした。操作をもう一度確認してください。';

  @override
  String get betActionNotCompleted =>
      'この操作は完了しませんでした。再試行する前に残高とアクティビティを確認してください。';

  @override
  String get investingPerps => '無期限先物';

  @override
  String get investingCrypto => '暗号資産';

  @override
  String get investingSpot => '現物';

  @override
  String get investingStocks => '株式';

  @override
  String get investingCommodities => 'コモディティ';

  @override
  String get investingIndices => '指数';

  @override
  String get investingPrelaunch => '上場前';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => '現物';

  @override
  String get investingLowLiquidity => '流動性低';

  @override
  String get investingStats => '統計';

  @override
  String investingAboutMarket(String name) {
    return '$nameについて';
  }

  @override
  String get investingKindLeveraged => '無期限先物';

  @override
  String investingSlipHoldingCost(String amount) {
    return '現在のレートでは、保有に1日あたり約$amountのコストがかかります。';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return '現在のレートでは、このポジションは1日あたり約$amountを受け取りますが、コストに転じる場合があります。';
  }

  @override
  String get investingCancelled => '注文をキャンセルしました';

  @override
  String get investingAllCancelled => '注文をキャンセルしました';

  @override
  String get investingRecurringStopped => '注文を停止しました';

  @override
  String get investingCancelUnconfirmed =>
      'キャンセルは確認されていません。再試行する前に未約定注文を確認してください。';

  @override
  String get investingOrderType => '注文の種類';

  @override
  String get investingReference => '注文の参照番号';

  @override
  String get investingCloseRemainderNote =>
      'まもなく残高が更新されます。残っている決済注文がないか、未約定注文を確認してください。';

  @override
  String get betSalePending => '売却ステータス確認中';

  @override
  String get betSalePendingDetail =>
      '約定はまだ確認されていません。再試行する前にポジションと未約定注文を確認してください。';

  @override
  String get betClaimUpdating => '受け取りが確認されました。入金額を更新中です。';

  @override
  String get betClaimAdded => '予測の残高に追加しました。';

  @override
  String get investingCancellationIncomplete =>
      '一部の注文を特定できませんでした。キャンセルは行われていません。注文を更新して、もう一度お試しください。';

  @override
  String get investingOrderCount => '注文';

  @override
  String get investingCancellationDetails => 'すでに約定した分はアカウントに残ります。';

  @override
  String get betPreviousOrderChecked => '以前の注文を確認しました。続ける前に注文と残高を確認してください。';

  @override
  String get walletPortfolioAction => 'ポートフォリオ';

  @override
  String get seeFullPortfolioAndActivity => 'ポートフォリオとアクティビティをすべて表示';

  @override
  String get walletActionsWalletChanged =>
      'ウォレットが変更されました。続けるには操作メニューをもう一度開いてください。';

  @override
  String get ledgerBuilderReviewEach =>
      '各予測をLedgerで確認してください。設定が必要な場合や送信結果が不確かな場合、ポートフォリオは一時停止します。';

  @override
  String get ledgerBuilderCashUnknown => '利用可能な資金を確認するにはLedgerを接続してください。';

  @override
  String get builderRunPaused => 'ポートフォリオを一時停止しました。続ける前に上のステータスを確認してください。';

  @override
  String get builderRunReviewRemaining => '残りの予測を確認';

  @override
  String get builderRunSummary => 'ポートフォリオの送信状況';

  @override
  String get builderOrderStatusPending => '注文ステータス確認中です。続ける前にステータスを確認してください。';

  @override
  String get investingTwapPending =>
      '以前の時間分割注文がすでに実行中の可能性があります。ステータスが判明するまで、新しい時間分割注文はできません。続ける前にHyperliquidアカウントを確認してください。';

  @override
  String get investingTwapPreviouslyAccepted =>
      '以前の時間分割注文は受け付けられました。新しい注文は送信されていません。次の注文を出す前にアカウントを確認してください。';

  @override
  String get investingTwapPreviouslyRejected =>
      '以前の時間分割注文は受け付けられませんでした。新しい注文は送信されていません。再試行する前に注文を確認してください。';

  @override
  String get investingTwapPreviouslyExpired =>
      '以前の時間分割注文の実行期間が終了しましたが、結果は確認されませんでした。新しい注文は送信されていません。次の注文を出す前に、Hyperliquidアカウントで約定を確認してください。';

  @override
  String get investingTotal => '投資合計';

  @override
  String get predictionsTotal => '予測合計';

  @override
  String investingInOpenOrders(String amount) {
    return '未約定注文に$amount';
  }

  @override
  String get portfolioTabOpen => '保有中';

  @override
  String get portfolioTabOrders => '注文';

  @override
  String get portfolioTabStatistics => '統計';

  @override
  String get portfolioBalanceDollars => 'ドル';

  @override
  String get portfolioRebalance => 'リバランス';

  @override
  String get portfolioRebalanceMoving => 'USDBに移動中…';

  @override
  String get portfolioRebalanceMovingMinutes => 'USDBに移動中…数分かかります';

  @override
  String get portfolioRebalanceHeldOrders => '未約定の注文で保留中';

  @override
  String get portfolioRebalanceHeldMargin => '保有ポジションの証拠金として保持';

  @override
  String get portfolioRebalanceBelowMinimum => '移動できる最低額未満';

  @override
  String get portfolioRebalanceNotNow => '今は移動できません。リバランスをタップして再試行してください';

  @override
  String get sendMoreThanAvailable => '利用可能額を超えています。';

  @override
  String get receiveRequestAmount => '金額を指定';

  @override
  String get sendRecentRecipients => '最近';

  @override
  String get sendClipboardAddressFound => 'クリップボードにアドレスが見つかりました。使用しますか？';

  @override
  String get useIt => '使用';

  @override
  String get sendFailedTitle => '支払いは送信されませんでした';

  @override
  String get scannerCameraAccessOff => 'カメラへのアクセスがオフになっています。設定を開いて許可してください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get sendChooseAccountFirst => '送金する前に利用可能なアカウントを選択してください。';

  @override
  String get sendWaitForFee => 'ネットワーク手数料の取得を待ってから、支払いを確認してください。';

  @override
  String get sendFeeEstimateFailed => 'ネットワーク手数料を見積もれませんでした。';

  @override
  String get lightningInvoiceMemo => 'Kuteユーザーへの支払い';

  @override
  String get sendEstimatedNetworkFee => '推定ネットワーク手数料';

  @override
  String get searchInvestmentsHint => '投資を検索';

  @override
  String get searchPredictionsHint => '予測を検索';

  @override
  String get assetDollars => 'Investments';

  @override
  String get moveSourceDollarsSubtitle => 'Pay with your Investments balance';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return '$deviceのロックを解除したまま、近くに置いてください。';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Jadeのロックを解除';

  @override
  String get hwSignUnlockJadeBody => 'デバイスでPINを入力してください。';

  @override
  String get hwSignReadyTitle => '送金準備完了';

  @override
  String get hwSignReadyBody => 'デバイスで署名されました。送金するまでウォレットから資金は移動しません。';

  @override
  String get hwSignSendingTitle => '支払いを送信中';

  @override
  String get hwSignSendingBody => '数秒かかります。アプリを開いたままにしてください。';

  @override
  String get usdSendTitle => 'ドルを送金';

  @override
  String get usdSendPickCoin => '相手が受け取る通貨を選択してください。ドルは送金時に変換されます。';

  @override
  String get usdSendAddressHint => '受取人のアドレスを貼り付け';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return '$networkのアドレスではありません。';
  }

  @override
  String get usdSendRoutesUnavailable => '送金先を読み込み中です。しばらくしてからもう一度お試しください。';

  @override
  String get usdSendDestinationsUnavailable =>
      '現在利用できる送金先がありません。接続を確認してもう一度お試しください。';

  @override
  String usdSendMinimum(String amount) {
    return '送金できる最小額は$amountです。';
  }

  @override
  String get usdSendNotEnough => 'ドル残高が不足しています。';

  @override
  String get usdSendFailed => '送金できませんでした。ドルは移動していません。';

  @override
  String get receiveOneOffTag => '1回限り';

  @override
  String receiveOneOffExpiresIn(String time) {
    return '有効期限まで$time';
  }

  @override
  String get receiveOneOffLateDepositRepriced => '遅れて届いた入金は、価格が変わる場合があります。';

  @override
  String get quotedReceiveWrongCoinWarning => 'コインやネットワークを間違えると、資金を失う場合があります。';

  @override
  String get receiveOneOffNewAddress => '新しいアドレスを取得';

  @override
  String get usdFlowStepCoin => 'コインを選択';

  @override
  String get usdSendAmountSubtitle => '送金するドルの金額は？';

  @override
  String get usdReceiveTitle => 'ドルを受け取る';

  @override
  String get usdReceivePickCoin => '送られてくる通貨を選択してください。ドル残高に入金されます。';

  @override
  String get usdReceiveRoutesUnavailable => 'コインを読み込み中です。しばらくしてからもう一度お試しください。';

  @override
  String get usdReceiveCoinsUnavailable =>
      '現在利用できるコインがありません。接続を確認してもう一度お試しください。';

  @override
  String get usdReceiveShareStep => '共有';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'このアドレスには$network上の$assetのみを送金してください。';
  }

  @override
  String get usdReceiveCreating => 'アドレスを準備しています。';

  @override
  String get receiveAlsoAccepts => 'その他の対応通貨';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading => 'コインを読み込み中です。しばらくしてからもう一度お試しください。';

  @override
  String get receiveAlsoAcceptsSubtitle => '送られてくる通貨を選択してください。ビットコインとして届きます。';

  @override
  String get receivePickNetwork => 'どのネットワークですか？';

  @override
  String get betAdvancedSale => '詳細な売却';

  @override
  String get betSaleStatusChecked => '売却ステータスを確認しました';

  @override
  String get betSaleStatusCheckedDetail => 'ポジションと未約定注文で売却の結果を確認してください。';

  @override
  String get betSoldConfirming => '売却済み・確認中';

  @override
  String get betSaleNotMatched => '指定価格の買い手がいなくなったため、何も売却されませんでした。シェアは安全です。';

  @override
  String get betSaleFailedOnChain =>
      '売却はマッチしましたが、ネットワーク上で完了しませんでした。シェアは引き続きあなたのものです。';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return '$totalシェア中$soldシェアを$priceで売却しました。残り$remainingシェアは指定価格で売り出し中です。';
  }

  @override
  String get betSaleSettlingNote => 'ネットワークで決済中です。残高はまもなく更新されます。';

  @override
  String get betPlacingPrediction => '予測を注文中…';

  @override
  String get betMatchedConfirming => 'マッチ済み・確認中';

  @override
  String get betSettingUpWallet => '予測用ウォレットを設定中…';

  @override
  String get betSetupSlow =>
      '予測アカウントはまだ準備中です。1分ほどかかることがあります。少ししてからもう一度お試しください。';

  @override
  String get betSetupFailed => '予測アカウントの準備を完了できませんでした。資金は安全です。もう一度お試しください。';

  @override
  String get betVenueBalanceRefused =>
      'このマーケットに必要な残高または承認が足りません。資金は安全です。少ない金額でお試しください。';

  @override
  String get betVenueSettling =>
      'Polymarketが残高上の以前の取引をまだ精算しています。資金は安全です。少し待ってからもう一度お試しください。';

  @override
  String get betDepositStillConverting =>
      '入金はまだ利用できるよう準備中です。しばらくしてからもう一度お試しください。';

  @override
  String get betPreviousStillPlacing => '前回の予測はまだ送信中です。しばらくしてから状況を確認してください。';

  @override
  String get betApprovingSpend => '承認中…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return '$totalシェア中$boughtシェアを$priceで購入しました。指定価格の売り手がいなかったため、残りは購入されませんでした。';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return '$totalシェア中$soldシェアを$priceで売却しました。指定価格の買い手がいなかったため、残りは売却されませんでした。';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return '$totalシェア中$boughtシェアを$priceで購入しました。残りは指定価格で未約定注文に残っています。';
  }

  @override
  String get betBuyNotMatched => '指定価格の売り手がいなくなったため、何も購入されませんでした。資金は使われていません。';

  @override
  String get betBuyFailedOnChain =>
      '予測はマッチしましたが、ネットワーク上で完了しませんでした。資金は使われていません。';

  @override
  String get sendAlsoSendsTo => 'その他の送金先';

  @override
  String get ledgerSellOrderType => '注文の種類';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'これらの条件は固定です。Ledgerはこの注文をそのまま確認して署名します。';

  @override
  String get betSharesToSell => '売却するシェア';

  @override
  String get betPricePerShare => '1シェアあたりの価格';

  @override
  String get betOrderDuration => '有効期間';

  @override
  String get betUntilCanceled => 'キャンセルまで';

  @override
  String get advancedFillsNow => 'すぐに約定';

  @override
  String get advancedRests => '板で待機';

  @override
  String get betLimitOrderFilled => '指値注文が約定しました';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return '$outcomeを$shares株、$priceで購入しました';
  }

  @override
  String betLimitPriceSteps(String step) {
    return '$step刻みで価格を選んでください。';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return '$low〜$highの価格を選んでください。';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'この市場の最小注文は$count株です。';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '未約定注文に$count株';
  }

  @override
  String betSellFreeShares(String count) {
    return '売却できるのは$count株だけです。残りは未約定注文にあります。';
  }

  @override
  String get ordersCancelAllTitle => 'すべての注文をキャンセルしますか？';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未約定注文$count件を削除します：',
      one: '未約定注文1件を削除します：',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => '注文を残す';

  @override
  String get betOrderTypeRow => '注文タイプ';

  @override
  String get betReservedRow => '確保額';

  @override
  String get betProceedsToPredictions => '予測へ';

  @override
  String get betYourPosition => 'あなたのポジション';

  @override
  String get betAdvancedSaleSellingAll => 'ポジションをすべて売却します';

  @override
  String get moveWithdrawDestinationHint => '支払い用アカウントに受け取る通貨を選択してください。';

  @override
  String get moveDestDollarsSubtitle => 'Into your Investments balance';

  @override
  String get moveConversionOngoing => '変換中';

  @override
  String get quotedReceiveExpired =>
      'このアドレスは有効期限が切れています。これ以上送金しないでください。すでに支払った場合はアクティビティを確認してください。';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return '受取予定額 $amount';
  }

  @override
  String get quotedReceiveWalletChanged => 'アカウントが変更されました。これを閉じて最初からやり直してください。';

  @override
  String get onetimeRefundAddressTitle => '返送先アドレス';

  @override
  String get optionalLabel => '任意';

  @override
  String get quotedReceiveReturnsTo => '返金先';

  @override
  String activityReturnedTo(String address, String network) {
    return '$network の $address に返金済み';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return '$amountの出金を確定します。ネットワーク手数料は最大$feeです。最大引落額：$total。';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'ネットワークのアクティベーション手数料を確認できませんでした。もう一度お試しください。';

  @override
  String get errorCopyActivationFeeChanged =>
      'ネットワークのアクティベーション手数料が変わりました。この出金をもう一度確認してください。';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'ネットワークのアクティベーション手数料として1 USDCを残してから、もう一度お試しください。';

  @override
  String get salProgressPreparing => '回答を準備中…';

  @override
  String get salProgressReading => '質問を読んでいます…';

  @override
  String get salProgressConnecting => '情報を整理中…';

  @override
  String get salProgressWriting => '文章にまとめています…';

  @override
  String get salProgressChecking => '内容を確認中…';

  @override
  String get receiveOwnRefundAddress => '返金には、メモやタグが不要なご自身のウォレットアドレスを使用してください。';

  @override
  String get standingDepositsRefund => '返金をリクエスト';

  @override
  String get standingDepositsRefundRequested => '返金をリクエストしました。まだ送金されていません。';

  @override
  String get standingDepositsRefundNote =>
      'この入金を送金元ネットワーク上のご自身が管理するアドレスに返金します。ネットワーク手数料がかかる場合があります。';

  @override
  String get standingDepositsOperatorRefund => 'この入金の返金にはプロバイダーのサポートが必要です。';

  @override
  String get standingDepositsUnknownRefund => '返金ステータスを確認中です。再度リクエストしないでください。';

  @override
  String get activityNeedsReturn => '返金が必要';

  @override
  String get activityReturnRequested => '返金をリクエスト済み';

  @override
  String get betOrderAcceptedPendingFill =>
      '注文が受け付けられました。約定状況はポジションと未約定注文で確認してください。';

  @override
  String get betAccountUnavailable => '予測アカウントを確認できませんでした。予測を更新して、もう一度お試しください。';

  @override
  String get betConnectionUnavailable =>
      'Polymarketに接続できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get betConnectionSlowNotSent => '接続が遅いため、この注文は完了しませんでした。';

  @override
  String get betFeesUnavailable => '取引手数料を確認できませんでした。見積もりを更新して、もう一度お試しください。';

  @override
  String get betMarketUnavailable =>
      'このマーケットはこの注文を受け付ける準備ができていません。マーケットを更新して、もう一度お試しください。';

  @override
  String get betOrderFormatRejected => 'Polymarketが注文形式を拒否しました。注文は行われていません。';

  @override
  String get betBuyLiquidityUnavailable =>
      'この価格で購入できるシェアが不足しています。より少ない金額でお試しいただくか、お待ちください。';

  @override
  String get betSideMismatchStopped =>
      '注文が選んだ側と一致しなかったため、何も発注されていません。選択を確認して、もう一度お試しください。';

  @override
  String betBuyFillsUpTo(String amount) {
    return '現在この価格で約定できるのは最大$amountです。何も購入されていません。この金額以下でお試しください。';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return '価格が$priceに動き、上限の$limitを超えたため、何も購入されていません。新しい価格でもう一度お試しください。';
  }

  @override
  String betSlipMaxAt(String price) {
    return '1株あたり最大$price';
  }

  @override
  String betRetryAtPrice(String price) {
    return '$priceで再試行';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return '価格が$priceに動き、下限の$limitを下回ったため、何も売却されていません。新しい価格でもう一度お試しください。';
  }

  @override
  String get walletsInvestingAndPredictions => '投資と予測';

  @override
  String get walletsEvmKey => '投資・予測用の鍵';

  @override
  String get walletsInvestingAccount => '投資アカウント';

  @override
  String get walletsInvestingAccountNote =>
      'Hyperliquid上の投資資金はこのアドレスにあります。これは投資・予測用の鍵のアドレスです。共有しても安全です。資金へのアクセス権は付与されません。';

  @override
  String get walletsPredictionsWallet => '予測ウォレット';

  @override
  String get walletsPredictionsWalletNote =>
      '予測の資金は、投資・予測用の鍵で管理されるPolymarket上のこのスマートウォレットにあります。共有しても安全です。資金へのアクセス権は付与されません。';

  @override
  String get walletsEvmNotSetUp => '未設定';

  @override
  String get walletsEvmFormatStandard => '標準形式';

  @override
  String get walletsEvmFormatLegacy => '旧形式';

  @override
  String get walletsPrivateKey => '秘密鍵';

  @override
  String get walletsPrivateKeyWarning =>
      'この鍵を持つ人は誰でも投資と予測の資金を操作できます。絶対に共有しないでください。';

  @override
  String get walletsShowPrivateKey => '鍵を表示';

  @override
  String get walletsPrivateKeyCopied => '鍵をコピーしました。クリップボードは60秒後に消去されます。';

  @override
  String get walletsPrivateKeyUnavailable => 'この鍵を読み取れませんでした。もう一度お試しください。';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsNotificationsOn => 'オン';

  @override
  String get settingsNotificationsOffTapToTurnOn => 'オフ · タップしてオンにする';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'オフ · 端末の設定でオンにしてください';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      '端末の設定アプリでKuteの通知をオンにしてください。';

  @override
  String get buyUnavailableTitle => '購入できません';

  @override
  String get buyUnavailableBody => '現在利用できる購入プロバイダーはありません。';

  @override
  String get capabilityComingSoon => '近日公開。';

  @override
  String get capabilityRegionRestricted =>
      'お使いのインターネット接続の地域では、この機能は制限されています。実際の所在地と異なる場合は、VPNの設定を確認してください。';

  @override
  String get capabilityUpdateRequired =>
      'この機能を使用するには、Kuteを最新バージョンにアップデートしてください。';

  @override
  String get capabilityDeviceRestricted => 'この機能はこのデバイスでは利用できません。';

  @override
  String get capabilityAccountRestricted => 'この機能はお客様のアカウントではまだ利用できません。';

  @override
  String get capabilityCountryUnknown => 'Kuteで地域を確認できませんでした。もう一度お試しください。';

  @override
  String get capabilityPolicyUnavailable => 'Kuteで利用可否を確認できませんでした。もう一度お試しください。';

  @override
  String get capabilityOfflineGrace =>
      '現在Kuteに接続できません。前回の確認に基づき、この機能は引き続き利用できます。';

  @override
  String get capabilityUnavailable => 'この機能は現在Kuteで利用できません。';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'お住まいの地域では$maxLeverage倍を超えるレバレッジは利用できません。';
  }

  @override
  String providerRegionRestricted(String provider) {
    return 'お使いのインターネット接続の地域では、$providerは制限されています。実際の所在地と異なる場合は、VPNの設定を確認してください。';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return '$providerで利用可否を確認できませんでした。もう一度お試しください。';
  }

  @override
  String get tradingNotAvailableInRegion => 'お住まいの地域では取引を利用できません。';

  @override
  String get gateNotAvailableFromConnection => 'この接続からは利用できません';

  @override
  String get gatePredictionsUnavailable => '予測は利用できません';

  @override
  String get gateInvestingUnavailable => '投資は利用できません';

  @override
  String get capabilityRegionTitle => 'お住まいの地域では利用できません';

  @override
  String get capabilityNotAvailableNow => '現在利用できません';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return '$regionsではご利用いただけません';
  }

  @override
  String get capabilityRegionCheckVpn => '実際の所在地と異なる場合は、VPNの設定を確認してください。';

  @override
  String get checkConnection => '接続を確認';

  @override
  String get gateUnavailableTitle => '利用できません';

  @override
  String get ledgerInvestingUnavailable => 'Ledgerでの投資は現在利用できません。';

  @override
  String get ledgerPredictionsUnavailable => 'Ledgerでの予測は現在利用できません。';

  @override
  String get salActionUnavailable => 'その操作は利用できません。';

  @override
  String get salPredictionMarketUnavailable => 'この予測マーケットは利用できません。';

  @override
  String get salMarketUnavailable => 'このマーケットは利用できません。';

  @override
  String get salOpenFromOrder => 'その操作を使うには、注文画面から「Salに質問」を開いてください。';

  @override
  String get salCouldNotOpenMarket => 'そのマーケットを開けませんでした。もう一度お試しください。';

  @override
  String get sendUnsupportedAddressFormat => '対応していないか無効なアドレス形式です';

  @override
  String get errorCopyDepositTermsChanged => '入金条件が変更されました。もう一度お試しください。';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      '繰り返し使えるアドレスの入金条件が変更されました。1回限りの入金アドレスを使用してください。';

  @override
  String get errorCopyFeesUnavailable => '手数料を読み込めませんでした。もう一度お試しください。';

  @override
  String get errorCopyWalletNameLength => 'ウォレット名は60文字以内で入力してください。';

  @override
  String get errorCopyUnsupportedAddressType => '対応しているビットコインアドレスの種類を選択してください。';

  @override
  String get errorCopyInvalidTwelveWords => '有効な12単語のリカバリーフレーズを入力してください。';

  @override
  String get feeUiEstimatedFees => '推定手数料';

  @override
  String get feeUiNetworkActivation => 'ネットワークのアクティベーション';

  @override
  String get feeUiNetworkActivationUpTo => 'ネットワークのアクティベーション（上限）';

  @override
  String get feeUiFeeSettingsUnavailable => '手数料設定を取得できません';

  @override
  String get fillExecutionPrice => '約定価格';

  @override
  String get fillDirection => '方向';

  @override
  String get fillId => '約定ID';

  @override
  String get ledgerTotalWithdrawal => '出金合計';

  @override
  String get hlFillLiquidated => 'ポジションが清算されました';

  @override
  String get hlFillBoughtAsset => '資産を購入';

  @override
  String get hlFillSoldAsset => '資産を売却';

  @override
  String get hlFillOpened => 'ポジションを新規建て';

  @override
  String get hlFillClosed => 'ポジションを決済';

  @override
  String get hlFillReversed => 'ポジションをドテン';

  @override
  String get hlFillAdded => 'ポジションを追加';

  @override
  String get hlFillReduced => 'ポジションを縮小';

  @override
  String get hlFillTradeFilled => '約定しました';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の新しい通知',
      one: '1件の新しい通知',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => '通知';

  @override
  String get notificationsLoadFailedRetry => '通知を読み込めませんでした。再試行';

  @override
  String get notificationsEmpty => '確定した予測と決済した投資がここに表示されます。';

  @override
  String get hlActivityRefreshFailedRetry => '注文履歴を更新できませんでした。再試行';

  @override
  String poweredByProvider(String provider) {
    return '提供：$provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return '$titleをKuteでご利用いただけるよう準備を進めています。お楽しみに。';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount 着金予定 · 入金処理中';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount 送金予定 · 出金処理中';
  }

  @override
  String get btcPredictPriceToBeat => '基準価格';

  @override
  String get liveBadge => 'ライブ';

  @override
  String get addWalletCreateNew => '新しいウォレットを作成';

  @override
  String get addWalletCreateNewSubtitle => '日常の支払い用にすぐ設定できます。';

  @override
  String get addWalletRecover => 'ウォレットを復元';

  @override
  String get addWalletRecoverSubtitle => '12/24単語のシードで復元します。';

  @override
  String get addWalletSeedSignerSubtitle => 'エアギャップの自作署名デバイス';

  @override
  String get addWalletKruxSubtitle => 'オープンソースのエアギャップ署名デバイス';

  @override
  String get addWalletOther => 'その他のウォレット';

  @override
  String get addWalletOtherSubtitle => 'QRコード、ファイル、貼り付け';

  @override
  String get addWalletTrackSubtitle => '任意のビットコインアドレスを追跡（閲覧のみ）。';

  @override
  String addWalletImportDevice(String device) {
    return '$deviceをインポート';
  }

  @override
  String get addWalletImportWallet => 'ウォレットをインポート';

  @override
  String get btcSetupSubtitle => '新しいウォレットを作成するか、お持ちのウォレットを復元してください。';

  @override
  String get btcSetupCreateSubtitle => '新しい12単語のリカバリーフレーズを持つ別のウォレットです。';

  @override
  String get btcSetupRecoverTitle => '12単語で復元';

  @override
  String get btcSetupRecoverSubtitle => 'リカバリーフレーズでビットコインウォレットを復元します。';

  @override
  String get btcSetupUnlockFirst => 'ウォレットを追加する前にKuteのロックを解除してください。';

  @override
  String get btcSetupCreateFailed =>
      'ビットコインウォレットを作成できませんでした。名前を確認してもう一度お試しください。';

  @override
  String get btcSetupCreateTitle => 'ビットコインウォレットを作成';

  @override
  String get btcSetupCreateBody => '別の12単語のリカバリーフレーズで、ビットコインを送金・受け取りできます。';

  @override
  String get btcSetupBackupTitle => '12単語をバックアップ';

  @override
  String get btcSetupBackupBody => '安全な場所に書き留めてください。このウォレットの復元に必要です。';

  @override
  String get btcSetupCreateOrRecover => '12単語で作成または復元';

  @override
  String get kuteTagline01 => '古い仕組みは、あなたのために作られていなかった。だから新しい仕組みを作りました。';

  @override
  String get kuteTagline02 => 'お金は複雑にされてきた。私たちはそれをシンプルにしました。';

  @override
  String get kuteTagline03 => '資産を築くのに、誰の許可もいりません。';

  @override
  String get kuteTagline04 => 'あなたのお金。あなたの未来。あなたのルールで。';

  @override
  String get kuteTagline05 => '今日少しずつ持つ。明日の未来を自分のものに。';

  @override
  String get kuteTagline06 => '未来を借りるのはやめて、自分のものにしよう。';

  @override
  String get kuteTagline07 => '未来は、それを築く人のものです。';

  @override
  String get kuteTagline08 => '遅れてなんかいません。始まったばかりです。';

  @override
  String get kuteTagline09 => '大きなことも、小さな一歩から。';

  @override
  String get kuteTagline10 => '一番難しいのは始めること。あなたはもう始めています。';

  @override
  String get kuteTagline11 => '明るい日々は待っていても来ない。あなたが築いていくものです。';

  @override
  String get kuteTagline12 => '始めるのに最適だったのは昨日。次に最適なのは今です。';

  @override
  String get splashTagline => '変化はあなたから';

  @override
  String get shareCodeTitle => '友達を招待して、一緒に報酬を';

  @override
  String get shareCodeStartUsing => 'Kuteを使い始める';

  @override
  String get shareCodeSettingUp => 'コードを準備中…';

  @override
  String get shareCodeTimedOut => 'コードを作成中です。設定 → 紹介プログラムからいつでも確認できます。';

  @override
  String get referrerCaptureInvalid => '招待コードを確認できませんでした。お持ちの場合は手動で入力してください。';

  @override
  String get referrerCodeNotFound => 'そのコードは見つかりませんでした。友達にもう一度確認してください。';

  @override
  String get referrerCodeNetwork => 'コードを確認できませんでした。接続を確認してもう一度お試しください。';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tierパートナーからの招待';
  }

  @override
  String get referrerGotCode => '友達のコードをお持ちですか？';

  @override
  String get referrerCodeAdded => 'コードを追加しました';

  @override
  String get referrerAddLater => '後から 設定 → 紹介プログラム でも追加できます（7日以内）。';

  @override
  String get referrerSkip => 'スキップ（コードを持っていない）';

  @override
  String get recoverBtcFailed => 'ビットコインウォレットを復元できませんでした。12単語を確認してもう一度お試しください。';

  @override
  String get recoverOriginalAddressType => '元のアドレスの種類';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      '復元するウォレットで使われていた種類を選択してください。';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'アドレスは$prefixで始まります';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return '$dateに作成';
  }

  @override
  String get recoverFoundOnDevice => 'この端末で見つかりました。復元する前に残高が正しいことを確認してください。';

  @override
  String get recoverOlderVersionSection => 'この端末の以前のバージョンから';

  @override
  String get recoverOlderVersionWallet => '以前のバージョンのウォレット';

  @override
  String get recoverOlderVersionNeedsPin => 'そのバージョンで使っていたPINで開きます';

  @override
  String get recoverOlderVersionIcloud => 'iCloudキーチェーンに保存';

  @override
  String get recoverOlderVersionEnterPin => 'そのバージョンで使っていたPINを入力';

  @override
  String get recoverOlderVersionFailed => 'このコピーを復元できませんでした。';

  @override
  String get restoreRescueOfferBody =>
      '以前のバージョンのKuteのウォレットのコピーがまだこの端末に残っています。やり直す代わりにそれを使いますか？';

  @override
  String get restoreRescueOfferConfirm => '保存されたコピーを使う';

  @override
  String recoverConfirmWallet(String wallet) {
    return '$walletを開くには確認してください。';
  }

  @override
  String get btcSetupCreateTitleShort => '新しいウォレットを作成';

  @override
  String get btcSetupWalletNameHint => 'ウォレット名';

  @override
  String get salControlUnavailable => 'その操作はこの画面では利用できません。';

  @override
  String get salChatWith => 'Salとチャット';

  @override
  String get salUnavailable => '現在Salは利用できません。';

  @override
  String get salDisclaimer => 'AIによる事実情報です。投資助言ではありません。';

  @override
  String get salAskQuestionHint => '質問を入力';

  @override
  String get salStopResponse => '回答を停止';

  @override
  String get salSendQuestion => '質問を送信';

  @override
  String get salPrivateDetailsRemoved => '個人情報を削除しました';

  @override
  String get salPrivateInputBlocked =>
      'ウォレットアドレス、リカバリーフレーズ、メールアドレス、個人のアカウント残高などの個人情報を削除してから、一般的な質問をしてください。';

  @override
  String get salAlreadyAccepted => 'この質問はすでに受け付けられています。1日の質問回数は消費されていません。';

  @override
  String get salResponseStopped => '回答を停止しました。';

  @override
  String get salResponseStoppedEarly => '回答は完了前に停止しました。';

  @override
  String get salResetNextDaily => '次回の日次リセット時';

  @override
  String salResetAt(String time, String day, String month) {
    return '$month/$day $time';
  }

  @override
  String salDailyLimit(String reset) {
    return '本日の質問回数を使い切りました。回数は$resetにリセットされます。マーケットの検索は引き続き利用できます。';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return '約$minutes分後';
  }

  @override
  String get salRetryInAMinute => '約1分後';

  @override
  String get salRetryInAMoment => 'しばらくして';

  @override
  String salRateLimited(String when) {
    return '現在、質問回数の上限に達しています。$whenからもう一度質問してください。';
  }

  @override
  String get salCouldNotCompose => '申し訳ありません。今はうまく回答をまとめられませんでした。言い換えていただけますか？';

  @override
  String get salStubReceiveLightning =>
      'Kuteで「受け取る」をタップし、支払い用ウォレットを選択します。そのLightningアドレスまたはQRコードを共有できます。金額を指定するには、「その他のオプション」を開いて「金額を指定」を選び、金額を入力して「リクエストを作成」をタップします。リクエストまたはQRコードを送金者と共有してください。通常のビットコイン、ハードウェア、閲覧専用のアカウントはオンチェーンで受け取ります。Lightningで受け取るには支払い用ウォレットを選択してください。';

  @override
  String get salStubReceiveBitcoin =>
      'Kuteで「受け取る」をタップし、ビットコインを受け取るアカウントを選択します。そのビットコインアドレスまたはQRコードを送金者と共有してください。支払い用ウォレットはLightningにも対応しています。通常のビットコインアカウントはオンチェーンで直接受け取ります。';

  @override
  String get salStubSendBuy =>
      '他のウォレットからビットコインを受け取るには、Kuteで「受け取る」をタップします。購入するには、ホームで「購入」をタップし、Cash Appの購入手順に従います。送金するには、「送金」をタップし、送金元のアカウントを選んで金額を入力し、「送金先」で受取人をスキャンまたは貼り付けます。送金先と手数料を確認してから支払いを確定してください。通常のビットコインアカウントはオンチェーンで送金します。支払い用ウォレットはLightningにも対応しています。投資でビットコインのポジションを持っても、ウォレットにビットコインが入るわけではありません。';

  @override
  String get salStubWallets =>
      'Kuteには、ビットコインとLightning用の支払い用ウォレットがあります。「アカウントを追加」で「ビットコインウォレット」を選ぶと、新しい12単語のリカバリーフレーズを持つ別のオンチェーンアカウントを作成するか、既存のフレーズで復元できます。そのバックアップは「シード」に別途表示されます。閲覧専用アカウントは、署名用の鍵を保存せずにビットコインを追跡します。リカバリーワードはすべて非公開にし、ウォレットの復元画面でのみ入力してください。Salには絶対に入力しないでください。';

  @override
  String get salStubLimitOrder =>
      '指値注文では、購入時に支払う上限価格、または売却時に受け入れる下限価格を設定します。市場価格がその価格に達しない場合、一部のみ約定するか、未約定のまま残ることがあります。';

  @override
  String get salStubLeverage =>
      'レバレッジを使うと、ポジションを支える証拠金よりも大きなエクスポージャーを持つことになります。利益も損失も拡大します。証拠金がマーケットの維持証拠金要件を満たさなくなると、清算される場合があります。';

  @override
  String get salStubFunding =>
      '無期限先物には満期がありません。ロングとショートの間のファンディングの支払いにより、契約価格が参照価格の近くに保たれます。レートや支払う側は変わることがあります。';

  @override
  String get salStubRecoveryPhrase =>
      'リカバリーフレーズを使うと、ウォレットへのアクセスを復元できます。これを持つ人は誰でもウォレットを操作できる可能性があります。非公開にし、Salやサポートチャットには絶対に貼り付けないでください。';

  @override
  String get salStubApy =>
      'APYは複利を含む年率換算の利回りです。表示されるレートは変動する場合があり、将来の利回りを保証するものではありません。';

  @override
  String get salStubPredictionMarket =>
      '予測マーケットでは、特定の事象に連動する契約が取引されます。結果はマーケットが公開している確定ルールによって決まります。価格は取引状況を反映したもので、結果を保証するものではありません。';

  @override
  String get salStubStocksPerps =>
      '株式は企業の所有権を表します。無期限先物は満期のないデリバティブで、ファンディングや清算のリスクを伴う場合があります。株式連動の無期限先物は、その企業の株式の所有権を与えるものではありません。';

  @override
  String get salStubOffline =>
      '現在、Salは最新の公開情報を取得できません。しばらくしてからもう一度お試しください。注文の種類、レバレッジ、予測マーケットに関する一般的な質問は引き続きできます。';

  @override
  String get salStubLiveUnavailable => 'リアルタイム情報は利用できません。';

  @override
  String searchNoResultsFor(String query) {
    return '「$query」の検索結果はありません';
  }

  @override
  String get searchTypeToSearchMarkets => '入力してマーケットを検索';

  @override
  String get searchMarketsHint => 'マーケットを検索';

  @override
  String get searchYourWallet => 'ウォレットを検索';

  @override
  String get searchNoMatchingActivity => '一致するアクティビティはありません';

  @override
  String searchYourPosition(String outcome) {
    return 'あなたのポジション · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$tickerのほかの取引方法（$count件）',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'マーケットを検索中…';

  @override
  String get searchFilterAll => 'すべて';

  @override
  String get searchSearching => '検索中…';

  @override
  String get salViewMarket => 'マーケットを表示';

  @override
  String get salPredictionsMarket => '予測マーケット';

  @override
  String get salMarket => 'マーケット';

  @override
  String get salStockLinkedInvestingMarket => '株式連動の投資マーケット';

  @override
  String get salCryptoInvestingMarket => '暗号資産の投資マーケット';

  @override
  String get salSpotMarket => '現物マーケット';

  @override
  String get salStockLinkedSpotMarket => '株式連動の現物マーケット';

  @override
  String get salInvestingMarket => '投資マーケット';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => '公開アクティビティ';

  @override
  String get salMarkPrice => 'マーク価格';

  @override
  String get salResolutionRules => '確定ルール';

  @override
  String get salStockLinkedDisclaimer => '株式連動商品であり、原資産である株式の所有権はありません。';

  @override
  String salAsOf(String date) {
    return '$date時点';
  }

  @override
  String get salShowLess => '表示を減らす';

  @override
  String salShowMore(int count) {
    return 'さらに$count件を表示';
  }

  @override
  String salTransactionDate(String date) {
    return '取引日：$date';
  }

  @override
  String salDisclosedDate(String date) {
    return '開示日：$date';
  }

  @override
  String get salCouldNotOpenSource => 'この情報源を開けませんでした。';

  @override
  String get tnPredictionWon => '予測が的中しました';

  @override
  String get tnPredictionLost => '予測が外れました';

  @override
  String get tnPredictionSettled => '予測が確定しました';

  @override
  String get tnPredictionBought => '予測を購入しました';

  @override
  String get tnPredictionSold => '予測を売却しました';

  @override
  String get tnTradeClosedProfit => '利益が出てポジションを決済しました';

  @override
  String get tnTradeClosed => 'ポジションを決済しました';

  @override
  String get tnClosingFill => '決済の約定';

  @override
  String get tnSettlementPayout => '確定時の払い戻し';

  @override
  String get tnPositionCostBasis => 'ポジションの取得原価';

  @override
  String get tnReturnLessCost => '払い戻しから取得原価を差し引いた額';

  @override
  String get tnProfitDetails => '利益の詳細';

  @override
  String get tnFeesMayAffect => '追加の手数料により純利益が変わる場合があります';

  @override
  String get tnResult => '結果';

  @override
  String get tnCheckClaimStatus => '受け取りステータスはポジション画面で確認してください';

  @override
  String get tnNetProfit => '純利益';

  @override
  String get tnTradingPnl => '売買益';

  @override
  String get tnAllTradingFees => 'すべての取引手数料';

  @override
  String get tnFunding => '受け取った / 支払ったファンディング';

  @override
  String get tnIncludes => '内訳';

  @override
  String get tnIncludesAllCloses => '新規建て、一部決済、最終決済';

  @override
  String get tnClosedPnlExchange => '決済益（取引所）';

  @override
  String get tnFillFee => '約定手数料';

  @override
  String get tnFilledSize => '約定数量';

  @override
  String get tnFillPrice => '約定価格';

  @override
  String get tnAccounting => '計算';

  @override
  String get tnSeeTradeHistory => 'すべての手数料とファンディングは約定履歴で確認できます';

  @override
  String get tnClaimCredited => '受け取りが入金されました';

  @override
  String get tnAverageFillPrice => '平均約定価格';

  @override
  String get tnTransaction => '取引';

  @override
  String get tnFullPosition => 'ポジション全体';

  @override
  String get tnPrediction => '予測';

  @override
  String txValueAtTx(String value, String change) {
    return '取引時の価値：$value（$change%）';
  }

  @override
  String get txTypeToken => 'トークン';

  @override
  String get txTypeOnChainWithdrawal => 'オンチェーン出金';

  @override
  String get txTypeOnChain => 'オンチェーン';

  @override
  String get txTypeUnknown => '不明';

  @override
  String get openInvestPlacementFailed => '注文に失敗しました';

  @override
  String get openInvestUpdatingPosition => 'ポジションを更新中…';

  @override
  String get openInvestOpenPredictions => '保有中の予測';

  @override
  String get openInvestPositionsUnavailable => 'ポジションを取得できません';

  @override
  String get openInvestNoOpenPredictions => '保有中の予測はありません';

  @override
  String get openInvestNoOpenInvestments => '保有中の投資はありません';

  @override
  String openInvestHeld(String amount) {
    return '$amount 保有';
  }

  @override
  String get walletNotFound => 'ウォレットが見つかりません';

  @override
  String get settingsSupportInfo => 'サポート情報';

  @override
  String get settingsAppVersion => 'アプリのバージョン';

  @override
  String get settingsAffiliateId => 'ユーザー番号';

  @override
  String get settingsAffiliateIdNotRegistered => '未登録';

  @override
  String get feeVendorLightningRouting => 'Lightningルーティング';

  @override
  String liveSince(String time) {
    return '$timeから';
  }

  @override
  String get jadeBluetoothPermission => 'Bluetoothの許可が拒否されました。設定で有効にしてください。';

  @override
  String get jadeBluetoothOff =>
      'Bluetoothを利用できません。Bluetoothをオンにしてもう一度お試しください。';

  @override
  String get jadeScanFailed => 'Bluetoothのスキャンに失敗しました。もう一度お試しください。';

  @override
  String get jadeDisconnected => 'Jadeの接続が切れました。再接続してもう一度お試しください。';

  @override
  String get jadePinAuthFailed => 'PIN認証に失敗しました。もう一度お試しください。';

  @override
  String get jadeNotConnected => 'Jadeが接続または認証されていません';

  @override
  String get jadeCancelledOnDevice => 'Jadeデバイスで操作がキャンセルされました。';

  @override
  String get jadeBadParams => 'Jadeに無効なパラメーターが送信されました。もう一度お試しください。';

  @override
  String get jadeCommunicationError => 'Jadeとの通信エラーです。再接続してください。';

  @override
  String get jadeLocked => 'Jadeのロックが解除されていません。PINを入力してください。';

  @override
  String get jadeWrongPin => 'PINが正しくありません。注意：3回失敗するとデバイスがリセットされます。';

  @override
  String get jadeNotAJade => 'このデバイスはBlockstream Jadeではありません。デバイスを確認してください。';

  @override
  String get jadeNotFound =>
      'Jadeが見つかりません。以下を確認してください。\n1. Jadeの電源が入っている\n2. JadeとスマートフォンでBluetoothが有効になっている\n\nヒント：QRモードでxpubをスキャンすることもできます。';

  @override
  String get jadePinServerUnreachable =>
      'PINサーバーに接続できません。インターネット接続を確認するか、QRモードを使用してください。';

  @override
  String get jadePinServerEmpty =>
      'PINサーバーから空の応答が返されました。インターネット接続を確認するか、QRモードをお試しください。';

  @override
  String get jadePinServerBlockstream =>
      'BlockstreamのPINサーバーに接続できません。インターネット接続を確認するか、代わりにQRモードを使用してください。';

  @override
  String get betConfirmedAppearing => '確定しました。予測一覧に表示されます…';

  @override
  String get hlDepositArrivedPricesMoved =>
      '入金が届きました。確定後に価格が変動しました。注文するにはもう一度注文画面を開いてください。';

  @override
  String get hlFundsTimeout => '資金が時間内に届きませんでした。もう一度お試しください。';

  @override
  String get betAutofireFundsTimeout =>
      '資金はPolymarketの残高に安全に保管されていますが、予測を自動で注文できませんでした。予測を開いてタップし、もう一度注文してください。すぐに完了するはずです。';

  @override
  String get betAutofireBookUnavailable =>
      '予測を注文するためにPolymarketに接続できませんでした。資金はPolymarketの残高に安全に保管されています。もう一度お試しください。';

  @override
  String get moveInvestingDepositsUnavailable => '投資への入金は一時的に利用できません。';

  @override
  String get movePredictionsWalletNotReady => '予測ウォレットの準備がまだできていません。';

  @override
  String get predictionsUnreachableNothingSent =>
      '現在、予測に接続できません。何も送信されていません。接続を確認してもう一度お試しください。';

  @override
  String get moveDepositRouteUnavailable =>
      'この入金ルートは一時的に利用できません。後でもう一度お試しください。';

  @override
  String get moveWalletNotReady => 'ウォレットの準備がまだできていません。しばらくしてからもう一度お試しください。';

  @override
  String get moveSelectCurrency => '通貨を選択';

  @override
  String get moveLedgerMakeFundsAvailable =>
      '予測を開き、「資金を利用可能にする」を選んでLedgerで確認してください。';

  @override
  String get moveEstimatedConversionCost => '推定変換コスト';

  @override
  String get moveNotQuoted => '見積もりなし';

  @override
  String get moveCashAppMayCharge => 'Cash Appで追加の手数料がかかる場合があります。';

  @override
  String get moveAvailableCaption => '利用可能';

  @override
  String moveFeeAbout(String amount) {
    return '手数料 約$amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$amountを$action';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$sourceから$amount';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$destinationへ$amount';
  }

  @override
  String get moveBankComingSoon => '銀行振込は近日対応予定です。';

  @override
  String get moveShownBeforeSigning => '署名前に表示されます';

  @override
  String get movePurchaseFee => '購入手数料';

  @override
  String get moveAddFunds => '資金を追加';

  @override
  String get moveHintAWallet => 'ウォレット';

  @override
  String moveHintTwo(String first, String second) {
    return '$firstまたは$second';
  }

  @override
  String moveHintFrom(String list) {
    return '資金の移動元を選択してください：$list。';
  }

  @override
  String get moveBuyFrom => '購入元';

  @override
  String get moveMoveFrom => '移動元';

  @override
  String get moveMoveTo => '移動先';

  @override
  String get moveSelectedBadge => '選択中';

  @override
  String durationShortMinutes(int count) {
    return '$count分';
  }

  @override
  String get predictLiveRound => 'ライブラウンド';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset 上昇か下落か $minutes分';
  }

  @override
  String predictTargetPrice(String price) {
    return '目標 $price';
  }

  @override
  String get predictPastRounds => '過去のラウンド';

  @override
  String get predictNoOpenMarketsCategory => '現在、このカテゴリに受付中のマーケットはありません';

  @override
  String predictSharesCount(String count) {
    return '$countシェア';
  }

  @override
  String predictStartsIn(String time) {
    return '開始まで$time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'ライブ · 終了まで$time';
  }

  @override
  String predictEndsIn(String time) {
    return '終了まで$time';
  }

  @override
  String get predictYesChance => 'Yesの確率';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcomeが優勢';
  }

  @override
  String get betSlipBalanceUpdating => '残高を更新中…';

  @override
  String betSlipAvailableAmount(String amount) {
    return '利用可能 $amount';
  }

  @override
  String get betSlipAdvancedTitle => '詳細な予測';

  @override
  String betSlipLimitAt(String price) {
    return '指値 · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      '約定するかキャンセルするまで、指定価格で板に残ります。約定しない場合もあります。';

  @override
  String betSlipMarketExplainer(String slippage) {
    return '現在の市場価格ですぐに約定します。約定までに価格が動いた場合、最大$slippage%高く支払うことがあります。';
  }

  @override
  String get slipExpertSettings => '上級者向け設定';

  @override
  String get betSlipEstimatedShares => '推定シェア数';

  @override
  String get betSlipFromPredictions => '予測から';

  @override
  String marketCardStartsIn(String time) {
    return '開始まで$time';
  }

  @override
  String marketCardStartsOn(String date) {
    return '$date開始';
  }

  @override
  String get marketCardSoon => 'まもなく';

  @override
  String get pmOrdersConnectLedger => '注文を読み込むには、このLedgerで予測の取引を接続してください。';

  @override
  String get pmOrdersCancelAllFailed => 'すべての注文をキャンセルできませんでした。もう一度お試しください。';

  @override
  String get ordersCancelAll => 'すべてキャンセル';

  @override
  String get betHistoryTitle => '予測の履歴';

  @override
  String get betHistoryEmpty => '予測はまだありません';

  @override
  String get betHistoryEmptyBody => '注文した予測、的中した予測、外れた予測がここに表示されます。';

  @override
  String groupNoMatchesIn(String title) {
    return '$titleに一致する結果はありません';
  }

  @override
  String groupSearchIn(String title) {
    return '$titleを検索';
  }

  @override
  String get clearRulesTitle => 'マーケットのルール';

  @override
  String get clearRulesUnavailable =>
      '現在、確定ルールの全文を読み込めません。このポジションの整理は引き続き可能です。';

  @override
  String get marketResolved => 'マーケットの結果が確定しました';

  @override
  String get slipDependsOnPosition => '保有ポジションによります';

  @override
  String get slipEnterLimitPrice => '指値価格を入力してください。';

  @override
  String get slipEnterStartEndPrices => '開始価格と終了価格を入力してください。';

  @override
  String get slipScaleMinOrders => '分割注文には2件以上の注文が必要です。';

  @override
  String get slipTwapDurationRange => '期間は5分から7日の間で設定してください。';

  @override
  String get slipEnterTriggerPrice => 'トリガー価格を入力してください。';

  @override
  String get slipTpAboveEntry => '利益確定価格はエントリー価格より高くしてください。';

  @override
  String get slipTpBelowEntry => '利益確定価格はエントリー価格より低くしてください。';

  @override
  String get slipSlBelowEntry => '損切り価格はエントリー価格より低くしてください。';

  @override
  String get slipSlAboveEntry => '損切り価格はエントリー価格より高くしてください。';

  @override
  String get slipTrailingBelow100 => 'トレール幅は100%未満で入力してください。';

  @override
  String get slipEnterTrailingDistance => 'トレール幅を入力してください。';

  @override
  String get slipEnterActivationPrice => '発動価格を入力してください。';

  @override
  String slipYouHold(String size, String coin, String value) {
    return '$size $coin（$value）を保有しています。';
  }

  @override
  String slipYouHoldNone(String coin) {
    return '売却できる$coinを保有していません。';
  }

  @override
  String get slipWaitingForPrice => '価格を待っています…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$coin $side · 詳細';
  }

  @override
  String get slipMarketOrder => '成行注文';

  @override
  String get slipLimitOrder => '指値注文';

  @override
  String get slipReduceOnly => 'リデュースオンリー';

  @override
  String get slipTakeProfitStopLoss => '利益確定 / 損切り';

  @override
  String get slipPostOnly => 'ポストオンリー';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '最大スリッページ$percent%';
  }

  @override
  String get slipScaleOrder => '分割注文';

  @override
  String get slipStopLimit => 'ストップ指値';

  @override
  String get slipStopMarket => 'ストップ成行';

  @override
  String get slipTakeLimit => '利益確定指値';

  @override
  String get slipTakeMarket => '利益確定成行';

  @override
  String get slipTwapOrder => 'TWAP注文';

  @override
  String get slipScale => '分割';

  @override
  String get slipProtectPosition => 'このポジションを保護';

  @override
  String get slipAttachTrailing => 'トレーリングストップを設定';

  @override
  String get slipTrailingExplainLong =>
      '高値に追従し、価格が設定幅だけ下落するとポジションを売却します。注文が約定するとすぐに設定されます。';

  @override
  String get slipTrailingExplainShort =>
      '安値に追従し、価格が設定幅だけ上昇するとポジションを買い戻します。注文が約定するとすぐに設定されます。';

  @override
  String get slipPercent => 'パーセント';

  @override
  String get slipDistancePercent => '幅（%）';

  @override
  String get slipDistance => '幅';

  @override
  String get slipActivationPrice => '発動価格';

  @override
  String get slipStartFollowingAtPrice => '指定価格から追従を開始';

  @override
  String slipTrailingNotPlaced(String reason) {
    return '注文は約定しましたが、トレーリングストップは設定されませんでした：$reason';
  }

  @override
  String get slipCross => 'クロス';

  @override
  String get slipIsolated => '分離';

  @override
  String slipMaxLeverage(String leverage) {
    return '最大$leverage倍';
  }

  @override
  String get slipIsolatedOnly => '分離証拠金のみ。このマーケットはクロス証拠金に対応していません。';

  @override
  String slipHeld(String amount) {
    return '保有：$amount';
  }

  @override
  String get slipTotalMargin => '証拠金合計';

  @override
  String get slipStartPrice => '開始価格';

  @override
  String get slipEndPrice => '終了価格';

  @override
  String get slipNumberOfOrders => '注文数';

  @override
  String get slipTwapMinutes => '期間（分、最小5分）';

  @override
  String get slipRandomizeTiming => '分割注文のタイミングをランダムにする';

  @override
  String get slipTriggerPrice => 'トリガー価格';

  @override
  String get slipPostOnlyOption => 'ポストオンリー（メイカー、ALO）';

  @override
  String get slipReduceOnlyOption => 'リデュースオンリー（新規ポジションは建てません）';

  @override
  String get slipTimeInForce => '執行条件';

  @override
  String get slipAttachTpSl => '利益確定 / 損切りを設定';

  @override
  String get slipTakeProfitPrice => '利益確定価格';

  @override
  String get slipStopLossPrice => '損切り価格';

  @override
  String get slipVerbBuys => '購入します';

  @override
  String get slipVerbSells => '売却します';

  @override
  String get slipVerbGoesLong => 'ロングします';

  @override
  String get slipVerbGoesShort => 'ショートします';

  @override
  String get slipMarginCross => 'クロス証拠金';

  @override
  String get slipMarginIsolated => '分離証拠金';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return '（$leverage倍・$mode）';
  }

  @override
  String get slipReduceSentence => 'ポジションを減らすことのみ可能で、新規に建てることはありません。';

  @override
  String get slipTpSlSentence => '利益確定と損切りが設定されており、いずれかの価格に達するとポジションを決済します。';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$coin$leverageを$verb';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$coin$leverageの一部を$verb';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return '現在価格から最大$slippage%の範囲で、利用可能な最良価格ですぐに約定し、$action。$extra';
  }

  @override
  String get slipTifIoc => 'すぐに約定しなかった分はキャンセルされます。';

  @override
  String get slipTifAlo => '常に板に掲載される（ポストオンリー）ため、メイカー手数料が適用されます。';

  @override
  String get slipTifGtc => '約定またはキャンセルされるまで板に残ります。';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return '$priceで板に掲載され、その価格またはより有利な価格でのみ約定し、$action。$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return '$startから$endの間に$count件の指値注文を分散して出し、それぞれ$action。$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return '注文を$minutes分間にわたって小さな成行注文に分割し、平均価格に近づけて$action。$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return '$coinが$triggerで取引されるまで待ち、成行注文を出して$action。$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return '$coinが$triggerで取引されるまで待ち、$limitで指値注文を出して$action。$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return '利益確定：$coinが$triggerに達すると、成行注文で$action。$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return '利益確定：$coinが$triggerに達すると、$limitの指値注文で$action。$extra';
  }

  @override
  String get slipPositionValue => 'ポジション価値';

  @override
  String get slipEstLiquidation => '推定清算価格';

  @override
  String get slipNotional => '想定元本';

  @override
  String get slipEstEntry => '推定エントリー価格';

  @override
  String get slipRange => '範囲';

  @override
  String slipLegsCount(int count) {
    return '$count件';
  }

  @override
  String get slipOver => '期間';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes分';
  }

  @override
  String get slipTrigger => 'トリガー';

  @override
  String get slipLiqNoteCross =>
      '口座の純資産、レバレッジ、Hyperliquidの維持証拠金（最大レバレッジ時の当初証拠金の半分）から推定しています。他のポジション、手数料、ファンディングによって変動します。最終的な値は約定後に取引所が決定します。';

  @override
  String get slipLiqNoteIsolated =>
      '証拠金、レバレッジ、Hyperliquidの維持証拠金（最大レバレッジ時の当初証拠金の半分）から推定しています。手数料、ファンディング、大口ポジションの段階によって変動します。最終的な値は約定後に取引所が決定します。';

  @override
  String slipWideSpread(String percent) {
    return 'スプレッドが広がっています：$percent%。ここでの成行注文は、仲値から大きく離れた価格で約定する可能性があります。';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$coinを指値で$side';
  }

  @override
  String slipCtaScale(int count, String side) {
    return '$count件の分割$side注文を出す';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'TWAPを開始 · $minutes分';
  }

  @override
  String get slipCtaStop => 'ストップ注文を出す';

  @override
  String get slipCtaTakeProfit => '利益確定注文を出す';

  @override
  String get closeMarketUnavailable => 'マーケットを利用できません。後でもう一度お試しください。';

  @override
  String get closeOrderDetailsUnavailable => 'このマーケットの注文詳細を取得できません。';

  @override
  String closeTitle(String coin) {
    return '$coinを決済';
  }

  @override
  String closeNowPercent(int percent) {
    return '今すぐ$percent%を決済';
  }

  @override
  String get closeMarketCta => '成行で決済';

  @override
  String get closeLimitCta => '指値で決済';

  @override
  String get closeStopMarketCta => 'ストップ成行で決済';

  @override
  String get closeStopLimitCta => 'ストップ指値で決済';

  @override
  String get closeTakeMarketCta => '利益確定成行で決済';

  @override
  String get closeTakeLimitCta => '利益確定指値で決済';

  @override
  String get closeTwapCta => 'TWAPで決済';

  @override
  String get closeTwapMinutes => '期間（分、5〜10080）';

  @override
  String get trailingClose => '決済';

  @override
  String get trailingFollowsLowBuys => '安値に追従し、価格がトレール幅だけ上昇すると購入します。';

  @override
  String get trailingFollowsHighSells => '高値に追従し、価格がトレール幅だけ下落すると売却します。';

  @override
  String get trailingDistance => 'トレール幅';

  @override
  String get trailingDistanceUsd => '幅（USD）';

  @override
  String get trailingActivationPriceUsd => '発動価格（USD）';

  @override
  String get trailingPlace => 'トレーリングストップを設定';

  @override
  String get hlOrdersEmpty => '未約定の注文はありません。\nすぐに約定しなかった注文がここに表示されます。';

  @override
  String get hlOrdersStop => 'ストップ';

  @override
  String get hlOrdersReduceOnly => 'リデュースオンリー';

  @override
  String get hlOrdersTrailingStopMarket => 'トレーリングストップ成行';

  @override
  String get hlNoHistoryYet => '履歴はまだありません';

  @override
  String get hlClosePosition => 'ポジションを決済';

  @override
  String get hlLongsPayShorts => 'ロングがショートに支払い';

  @override
  String get hlShortsPayLongs => 'ショートがロングに支払い';

  @override
  String get hlChartEntry => 'エントリー';

  @override
  String get hlChartLiq => '清算';

  @override
  String hlChartYourEntry(String price) {
    return 'エントリー $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return '清算 $price';
  }

  @override
  String get hlPositionYouPutIn => '投資額';

  @override
  String hlPositionLeverage(String leverage) {
    return 'レバレッジ$leverage倍';
  }

  @override
  String get hlPositionNoLeverage => 'レバレッジなし';

  @override
  String hlPositionWorthNow(String amount) {
    return '現在の価値 $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return '利益 $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return '損失 $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'トレール';

  @override
  String get hlChartStop => 'ストップ';

  @override
  String get hlTakeProfit => '利益確定';

  @override
  String get hlStopLoss => '損切り';

  @override
  String get hlBuyLimit => '買い指値';

  @override
  String get hlSellLimit => '売り指値';

  @override
  String get hlOrderBookUnavailable => '板情報を取得できません';

  @override
  String get hlOrderBook => '板情報';

  @override
  String get hlEmptyBook => '板に注文がありません';

  @override
  String get hlSpread => 'スプレッド';

  @override
  String get hlRecentTrades => '最近の約定';

  @override
  String get hlWaitingNextTrade => '次の約定を待っています';

  @override
  String get hlMark => 'マーク';

  @override
  String get hlOpenInterest => '建玉';

  @override
  String get hlFunding => 'ファンディング';

  @override
  String hlChartBoughtSize(String size) {
    return '購入 $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return '売却 $size';
  }

  @override
  String get hlChartYouTraded => 'ここで約定しました';

  @override
  String get hlChartYouBought => 'ここで購入しました';

  @override
  String get hlChartYouSold => 'ここで売却しました';

  @override
  String hlChartOpenedLong(String size) {
    return 'ロング開始 $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'ショート開始 $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'ロング追加 $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'ショート追加 $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'ロング縮小 $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'ショート縮小 $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'ロング決済 $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'ショート決済 $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'ロングへ転換 $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'ショートへ転換 $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'ロスカット $size';
  }

  @override
  String get hlChartYouWentLong => 'ここでロングしました';

  @override
  String get hlChartYouWentShort => 'ここでショートしました';

  @override
  String get hlChartYouClosedHere => 'ここで決済しました';

  @override
  String get hlWithdrawalsUnavailable => '出金は一時的に利用できません。後でもう一度お試しください。';

  @override
  String get hlNoMarketsNow => '現在表示できるマーケットはありません';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin（$price）';
  }

  @override
  String get ledgerSummaryOrder => '注文';

  @override
  String get ledgerSummaryReduceOnly => 'リデュースオンリー';

  @override
  String get ledgerSummaryTrailingDistance => 'トレール幅';

  @override
  String get ledgerSummaryActivation => '発動';

  @override
  String get ledgerSummaryImmediately => '即時';

  @override
  String get ledgerSummaryActivationFeeMax => 'ネットワークのアクティベーション手数料（上限）';

  @override
  String get ledgerActionMakeFundsAvailable => '資金を出金可能にする';

  @override
  String get ledgerActionWithdrawToBitcoin => 'Ledgerのビットコインウォレットに出金';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · トレーリングストップ · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5分マーケット';

  @override
  String get builderSetAmount => '金額を設定';

  @override
  String get builderOrderNotPlaced => '注文できませんでした。';

  @override
  String get builderBetNotPlaced => '予測を注文できませんでした。';

  @override
  String get builderMarketGone => 'このマーケットは利用できなくなりました。';

  @override
  String get builderStepBuild => 'ポートフォリオを作成';

  @override
  String get builderStepAmounts => '金額を設定';

  @override
  String get builderStepReview => '確認して注文';

  @override
  String get builderClearSearch => '検索をクリア';

  @override
  String get builderSearchCoinsStocks => 'コインと株式を検索';

  @override
  String get builderNoMarketsNow => '現在マーケットはありません。';

  @override
  String get builderNoMarketsFound => 'マーケットが見つかりません。';

  @override
  String get builderMarketsLoadFailed => 'マーケットを読み込めませんでした。後でもう一度お試しください。';

  @override
  String get builderSelectMarkets => 'マーケットを選択';

  @override
  String builderContinueSelected(int count) {
    return '続ける · $count件選択中';
  }

  @override
  String get builderChooseMarkets => 'ポートフォリオを作成するマーケットを選択してください。';

  @override
  String get builderReviewPortfolio => 'ポートフォリオを確認';

  @override
  String builderEditAmountSemantics(String amount) {
    return '金額を編集、$amount';
  }

  @override
  String builderBuySpot(String coin) {
    return '$coinを購入 · 現物';
  }

  @override
  String get builderRemoveMarket => 'マーケットを削除';

  @override
  String builderFailedCount(int count) {
    return '$count件が失敗しました。上の詳細を確認してください。';
  }

  @override
  String get builderAllPlaced => 'すべて注文しました。';

  @override
  String builderAddToContinue(String amount) {
    return '続けるには$amountを追加してください。';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return '$total件中$done件を注文中';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done / $total';
  }

  @override
  String builderDepositTo(String pool) {
    return '$poolに入金';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の予測を注文',
      one: '1件の予測を注文',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の注文を出す',
      one: '1件の注文を出す',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$poolで$amount利用可能';
  }

  @override
  String get importEnterXpub => 'xPubを入力してください';

  @override
  String get importInvalidXpub => '拡張公開鍵の形式が無効です';

  @override
  String importAlreadyImported(String name) {
    return 'このウォレットは「$name」としてすでにインポートされています';
  }

  @override
  String get importEnterAddress => 'ビットコインアドレスを入力してください';

  @override
  String get importInvalidAddress => 'ビットコインアドレスの形式が無効です';

  @override
  String get pdfNotTaxShort => '税務書類ではありません。個人的な参考用です。';

  @override
  String pdfPage(String number) {
    return '$numberページ';
  }

  @override
  String pdfPageOf(String number, String count) {
    return '$number / $countページ';
  }

  @override
  String get pdfTotalReceived => '受取合計';

  @override
  String get pdfTotalSent => '送金合計';

  @override
  String get pdfNetFlow => '純流入';

  @override
  String get pdfOpeningBalance => '期首残高';

  @override
  String pdfBefore(String date) {
    return '$dateより前';
  }

  @override
  String get pdfStartOfHistory => '履歴の開始';

  @override
  String get pdfClosingBalance => '期末残高';

  @override
  String get pdfOpeningPlusNet => '期首残高と純流入の合計';

  @override
  String get pdfFeesPaid => '支払った手数料';

  @override
  String pdfPlusVenueFees(String amount) {
    return '取引所手数料$amountを加算';
  }

  @override
  String get pdfInvestingRealizedPnl => '投資の実現損益';

  @override
  String get pdfPredictionsNet => '予測の純損益';

  @override
  String get pdfSellsClaimsMinusBets => '売却額と受取額から予測額を差し引いた額';

  @override
  String get pdfPredictionsClaimed => '予測の受取額';

  @override
  String pdfPlacedInBets(String amount) {
    return '予測に$amount';
  }

  @override
  String get pdfLargestTransaction => '最大の取引';

  @override
  String get pdfSummary => '概要';

  @override
  String get pdfSummaryDesc => '期間の合計、残高、手数料、実現損益';

  @override
  String get pdfYearlyBreakdown => '年別内訳';

  @override
  String get pdfYearlyDesc => 'カテゴリ別の年間および四半期の合計';

  @override
  String get pdfPortfolioOverview => 'ポートフォリオ概要';

  @override
  String get pdfPortfolioDesc => 'ウォレットの配分と取引の種類の分布';

  @override
  String get pdfActivityAnalysis => 'アクティビティ分析';

  @override
  String get pdfActivityDesc => '取引量の傾向と主要指標';

  @override
  String get pdfActivityLedger => 'アクティビティ明細';

  @override
  String get pdfLedgerDesc => '期間内の全記録の取引先別一覧';

  @override
  String get pdfActivityReport => 'アクティビティレポート';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from〜$to';
  }

  @override
  String get pdfGenerated => '作成日';

  @override
  String get pdfWallets => 'ウォレット';

  @override
  String get pdfTransactions => '取引';

  @override
  String get pdfDays => '日数';

  @override
  String get pdfBtcPrice => 'BTC価格';

  @override
  String get pdfExecutiveSummary => 'サマリー';

  @override
  String get pdfContents => '目次';

  @override
  String pdfCoversOne(String venue) {
    return '対象：$venue。';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return '対象：$list、$last。';
  }

  @override
  String get pdfYear => '年';

  @override
  String get pdfReceived => '受取';

  @override
  String get pdfReceivedUsd => '受取（USD）';

  @override
  String get pdfSent => '送金';

  @override
  String get pdfSentUsd => '送金（USD）';

  @override
  String get pdfTxs => '件数';

  @override
  String get pdfCategory => 'カテゴリ';

  @override
  String get pdfValueUsd => '価値（USD）';

  @override
  String get pdfShare => '割合';

  @override
  String get pdfAnnualSummary => '年間サマリー';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return '四半期別内訳（$year）';
  }

  @override
  String get pdfCategoryBreakdown => 'カテゴリ別内訳';

  @override
  String get pdfNotTaxTitle => '税務書類ではありません';

  @override
  String get pdfTaxAdvice =>
      'お住まいの法域における申告要件については、資格を持つ税務専門家にご相談ください。表示されている取引額は、各取引時点の正確な法定通貨建ての価値を反映していない場合があります。';

  @override
  String get pdfNoActivity => 'アクティビティなし';

  @override
  String get pdfNet => '純額';

  @override
  String get pdfWallet => 'ウォレット';

  @override
  String pdfAsOf(String date) {
    return '$date時点';
  }

  @override
  String get pdfWalletAllocation => 'ウォレットの配分';

  @override
  String get pdfTransactionTypes => '取引の種類';

  @override
  String get pdfWalletBreakdown => 'ウォレット別内訳';

  @override
  String get pdfType => '種類';

  @override
  String get pdfBalance => '残高';

  @override
  String get pdfAllocation => '配分';

  @override
  String get pdfWalletTracked => '追跡中';

  @override
  String get pdfWalletHardware => 'ハードウェア';

  @override
  String get pdfWalletWatchOnly => '閲覧専用';

  @override
  String get pdfWalletStandard => '標準';

  @override
  String get pdfKeyMetrics => '主要指標';

  @override
  String get pdfMostActiveWallet => '最も利用の多いウォレット';

  @override
  String get pdfMostActiveMonth => '最も取引の多い月';

  @override
  String get pdfLargestReceive => '最大の受取';

  @override
  String get pdfLargestSend => '最大の送金';

  @override
  String get pdfMedianTx => '取引額の中央値';

  @override
  String get pdfActiveMonths => '取引のあった月数';

  @override
  String get pdfActivityByDay => '曜日別アクティビティ';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from〜$to。交換と銀行注文は両方の資産を表示します。その決済送金は別途表示されます。';
  }

  @override
  String get pdfLedgerContinued => 'アクティビティ明細（続き）';

  @override
  String get pdfDate => '日付';

  @override
  String get pdfMarket => 'マーケット';

  @override
  String get pdfDetails => '詳細';

  @override
  String get pdfAmountUsd => '金額（USD）';

  @override
  String get pdfAmount => '金額';

  @override
  String get pdfRealizedPnl => '実現損益';

  @override
  String get pdfFiatUsd => '法定通貨（USD）';

  @override
  String get pdfFee => '手数料';

  @override
  String get pdfStatus => 'ステータス';

  @override
  String get pdfNoBalanceData => '残高データなし';

  @override
  String get pdfWeekdaysShort => '月,火,水,木,金,土,日';

  @override
  String get pdfVenueInvesting => '投資（Hyperliquid）';

  @override
  String get pdfVenuePredictions => '予測（Polymarket）';

  @override
  String get pdfOther => 'その他';

  @override
  String pdfRowSent(String rail) {
    return '$rail送金';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail受取';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$providerで購入';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$providerで交換';
  }

  @override
  String get pdfRowUnclaimedDeposit => '未受取の入金';

  @override
  String get pdfRowBankPurchase => '銀行経由の購入';

  @override
  String get pdfRowBankWithdrawal => '銀行への出金';

  @override
  String get pdfRowBitcoinDeposit => 'ビットコインの入金';

  @override
  String get pdfRowPredictionsReceived => '予測の受取';

  @override
  String get pdfRowPredictionsDeposit => '予測への入金';

  @override
  String get pdfRowPredictionsWithdrawal => '予測からの出金';

  @override
  String get pdfRowPredictionsBuy => '予測の購入';

  @override
  String get pdfRowPredictionsSell => '予測の売却';

  @override
  String get pdfRowPredictionsClaim => '予測の払い戻し受取';

  @override
  String get pdfCatExchange => '交換';

  @override
  String get pdfStatusConfirmed => '承認済み';

  @override
  String get pdfStatusPending => '保留中';

  @override
  String get pdfStatusUnclaimed => '未受取';

  @override
  String get pdfStatusCompleted => '完了';

  @override
  String get pdfStatusFilled => '約定済み';

  @override
  String get pdfStatusFailed => '失敗';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の約定',
      one: '1件の約定',
    );
    return '$_temp0、手数料$fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '。BTC価格 $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引',
      one: '1件の取引',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries、純額 $net';
  }

  @override
  String get pdfDisclaimer => 'このレポートは個人的な参考用です。税務書類ではなく、不完全または不正確な場合があります。';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute アクティビティレポート。$disclaimer';
  }

  @override
  String get hlChartRangeMax => '最大';

  @override
  String get hlBookPrice => '価格';

  @override
  String get hlBookSize => '数量';

  @override
  String get hl24hHigh => '24時間高値';

  @override
  String get hl24hLow => '24時間安値';

  @override
  String get hl24hVolume => '24時間出来高';

  @override
  String hlFundingIn(int minutes) {
    return '$minutes分後';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/時間（年換算 ≈ $annual）';
  }

  @override
  String get chartIndFundingNote => 'ロングとショート間の支払い';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/時間（年換算 ≈ $annual）・$countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return '累計 $value';
  }

  @override
  String get chartFundingEmpty => 'この期間のファンディングはありません';

  @override
  String get chartFundingError => 'ファンディングを読み込めませんでした';

  @override
  String get hlWideSpreadAck => '現在このマーケットのスプレッドが非常に広いことを理解しました。';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $minutes分間で$size';
  }

  @override
  String get ledgerNoPositionsYet => 'ポジションはまだありません';

  @override
  String get pdfFooterTagline => 'kute。セルフカストディ型ビットコインウォレット。';

  @override
  String get psbtShareText => 'このトランザクションに署名してください';

  @override
  String get usdSendAddressUnsupported => 'このアドレスにはドルを送金できません。';

  @override
  String get usdSendConvertedFromDollars => 'ドルから変換';

  @override
  String get polyPillTrending => 'トレンド';

  @override
  String get polyPillBreaking => '速報';

  @override
  String get polyPillNew => '新着';

  @override
  String get polyPillLive => 'ライブ';

  @override
  String get polyPillPolitics => '政治';

  @override
  String get polyPillSports => 'スポーツ';

  @override
  String get polyPillCrypto => '暗号資産';

  @override
  String get polyPillEconomy => '経済';

  @override
  String get polyPillWorld => '世界';

  @override
  String get polyPillMore => 'その他';

  @override
  String get polySubAll => 'すべて';

  @override
  String get polySub5m => '5分';

  @override
  String get polySub15m => '15分';

  @override
  String get polySub1h => '1時間';

  @override
  String get polySub4h => '4時間';

  @override
  String get polySubDaily => '日次';

  @override
  String get polySubWeekly => '週次';

  @override
  String get polySubMonthly => '月次';

  @override
  String get polySubYearly => '年次';

  @override
  String get polySubPreMarket => 'プレマーケット';

  @override
  String get polySubFutures => '先物';

  @override
  String get polySubFinance => '金融';

  @override
  String get polyPillEsports => 'eスポーツ';

  @override
  String get polyPillGeopolitics => '地政学';

  @override
  String get polyPillTech => 'テクノロジー';

  @override
  String get polyPillCulture => 'カルチャー';

  @override
  String get polyPillWeather => '天気';

  @override
  String get polyPillMentions => '言及';

  @override
  String get polyPillElections => '選挙';

  @override
  String get polyPillArt => 'アート';

  @override
  String get polySubTargets => '目標';

  @override
  String get polySubInstitutions => '機関';

  @override
  String get polySubIndustry => '業界';

  @override
  String get polySubProtocolMetrics => 'プロトコル指標';

  @override
  String get polySubStocks => '株式';

  @override
  String get polySubEarnings => '決算';

  @override
  String get polySubIndices => '指数';

  @override
  String get polySubCommodities => 'コモディティ';

  @override
  String get polySubForex => '外国為替';

  @override
  String get polySubPrivates => '未上場企業';

  @override
  String get polySubAcquisitions => '買収';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'FRBの金利';

  @override
  String get polySubPredictionMarkets => '予測マーケット';

  @override
  String get polySubTreasuries => '米国債';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => '気温';

  @override
  String get polySubPrecipitation => '降水量';

  @override
  String get polySubDrought => '干ばつ';

  @override
  String get polySubGlobal => '世界';

  @override
  String get polySubTornadoes => '竜巻';

  @override
  String get polySubHurricanes => 'ハリケーン';

  @override
  String get polySubEarthquakes => '地震';

  @override
  String get polySubVolcanoes => '火山';

  @override
  String get polySubPandemics => 'パンデミック';

  @override
  String get polySportSoccer => 'サッカー';

  @override
  String get polySportTennis => 'テニス';

  @override
  String get polySportCricket => 'クリケット';

  @override
  String get polySportBasketball => 'バスケットボール';

  @override
  String get polySportBaseball => '野球';

  @override
  String get polySportFootball => 'アメフト';

  @override
  String get polySportHockey => 'ホッケー';

  @override
  String get polySportRugby => 'ラグビー';

  @override
  String get polySportTableTennis => '卓球';

  @override
  String get polySportDarts => 'ダーツ';

  @override
  String get polySportVolleyball => 'バレーボール';

  @override
  String get polySportHandball => 'ハンドボール';

  @override
  String get polySportGolf => 'ゴルフ';

  @override
  String get polySportCombat => '格闘技';

  @override
  String get polySportMotorsports => 'モータースポーツ';

  @override
  String get polySportCycling => '自転車競技';

  @override
  String get polySportChess => 'チェス';

  @override
  String get polyDayTomorrow => '明日';

  @override
  String get polyMoreTitle => 'すべてのカテゴリ';

  @override
  String get polyStatsTitle => '統計';

  @override
  String get polyStatEnds => '終了';

  @override
  String get polyStatEnded => '終了済み';

  @override
  String get polyRulesAndResolution => 'ルールと確定条件';

  @override
  String polyCardMoveToday(String move) {
    return '今日 $move';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '他$count件';
  }

  @override
  String polyCardMarkets(int count) {
    return '$countマーケット';
  }

  @override
  String polyCardVolume(String amount) {
    return '出来高 $amount';
  }

  @override
  String get polyCountSoFar => '現在までのカウント';

  @override
  String get polyCountNow => '現在';

  @override
  String get polyMapRepublican => '共和党';

  @override
  String get polyMapDemocratic => '民主党';

  @override
  String get polyMapIndependent => '無所属';

  @override
  String get polyMapNotRepublican => '共和党以外';

  @override
  String get polyMapNotDemocratic => '民主党以外';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return '$total州中$count州で共和党が優勢';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return '$total州中$count州で民主党が優勢';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '$total州中$count州で「はい」が優勢';
  }

  @override
  String get polyMapNoMarket => '取引中のマーケットなし';

  @override
  String get polyMapChanceOfYes => '「はい」の確率';

  @override
  String get polyMapTapToBuild => '州をタップしてマップを作成';

  @override
  String get polyMapMostLikely => '最も可能性の高いマップ';

  @override
  String get polyMapYourMap => 'あなたのマップ';

  @override
  String get polyMapNoSuchMap => 'このマップのマーケットはありません';

  @override
  String get polyMapBackToMostLikely => '最も可能性の高いマップに戻す';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state：あなたのマップでは$side';
  }

  @override
  String get polyPillWatchlist => 'ウォッチリスト';

  @override
  String get polyWatchlistAdd => 'ウォッチリストに追加';

  @override
  String get polyWatchlistRemove => 'ウォッチリストから削除';

  @override
  String get hlWatchlistCreate => 'ウォッチリストを作成';

  @override
  String get hlWatchlistCreateHint => 'フォローするマーケットを選んでください。投資はそこから開きます。';

  @override
  String get livestreamInMiniPlayer => 'ミニプレーヤーで再生中';

  @override
  String polyLivePossession(String team) {
    return '$teamがボールを保持';
  }

  @override
  String get polyMomentumTitle => '勢い';

  @override
  String polyPressureLabel(String team) {
    return '優勢：$team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return '市場価格のみから判断：スコアの変動なしに、$minutes分間で勝率が$pointsポイント上昇しています。';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return '市場価格のみから判断：スコアの変動なしに、$minutes分間で勝率が$pointsポイント上昇しており、オーバーの価格も上昇しています。';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'これまでのマップ $score';
  }

  @override
  String get polyGameMoneyline => '勝者';

  @override
  String get polyGameSpread => 'スプレッド';

  @override
  String get polyGameTotal => '合計';

  @override
  String get polyMoreMarkets => 'その他のマーケット';

  @override
  String get polyGroupHalves => 'ハーフ';

  @override
  String get polyGroupQuarters => 'クォーター';

  @override
  String get polySubStreams => '配信';

  @override
  String polyGameInPlayDelay(String seconds) {
    return '試合中は、注文が板に届くまで$seconds秒待機します。';
  }

  @override
  String get polyMarkerGoal => 'ゴール';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => '得点';

  @override
  String get polyMarkerCorrection => 'スコア訂正';

  @override
  String get polyMarkerFinal => '試合終了';

  @override
  String polyMarkerFinalOn(String date) {
    return '試合終了 · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return '今日 $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return '明日 $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return '今日 $time終了';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return '明日 $time終了';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return '$minutes分後に開始';
  }

  @override
  String get polyMarkerHalfTime => 'ハーフタイム';

  @override
  String get polyMarkerSecondHalf => '後半';

  @override
  String get polyMarkerFullTime => '試合終了';

  @override
  String polyMarkerSet(String number) {
    return '第$numberセット';
  }

  @override
  String polyMarkerMap(String number) {
    return 'マップ$number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'マップ$number勝利';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'マップ$numberは$teamが勝利';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label（時刻は概算）';
  }

  @override
  String get livestreamMiniPlayer => 'ミニプレーヤー';

  @override
  String livestreamOnHost(String host) {
    return '$hostでライブ配信中';
  }

  @override
  String livestreamNowPlaying(String title) {
    return '再生中：$title';
  }

  @override
  String get hlPillTrending => 'トレンド';

  @override
  String get hlKindAll => 'すべて';

  @override
  String get comboCombineTitle => '1つの予測にまとめる';

  @override
  String get comboCombineSubtitle => '金額は1つ。すべてのレッグが的中すると、より大きな払い戻しになります。';

  @override
  String get comboStake => '金額';

  @override
  String get comboGettingPrice => '価格を取得中';

  @override
  String get comboPaysIfAllWin => 'すべてのレッグが的中した場合の払い戻し';

  @override
  String get comboMultiplier => '倍率';

  @override
  String comboPriceValidFor(int seconds) {
    return '価格の有効期間 $seconds秒';
  }

  @override
  String get comboRefreshingPrice => '価格を更新中';

  @override
  String get comboGetNewPrice => '新しい価格を取得';

  @override
  String get comboNoPrice => '現在このコンボの価格はありません。別の金額または別のレッグでお試しください。';

  @override
  String get comboPriceFailed => '価格を取得できませんでした。もう一度お試しください。';

  @override
  String get comboTooManyPrices => '価格のリクエストが多すぎます。1分ほど待ってからもう一度お試しください。';

  @override
  String get comboPlace => 'コンボを注文';

  @override
  String get comboPlaced => 'コンボを注文しました';

  @override
  String comboPlacedBody(String amount) {
    return 'すべてのレッグが的中すると$amountが支払われます。';
  }

  @override
  String get comboSettling => 'コンボを精算中です。引き続き確認します。';

  @override
  String get comboDeclined => 'コンボが約定する前に価格が取り下げられました。費用は発生していません。';

  @override
  String get comboPriceChanged => '価格が変わりました。新しい価格を確認して、もう一度確定してください。';

  @override
  String get comboStillSettling => '以前のコンボがまだ精算中です。しばらくしてからもう一度お試しください。';

  @override
  String comboLegsLabel(int count) {
    return 'コンボ · $countレッグ';
  }

  @override
  String stepUpReasonCombo(int count) {
    return '$countレッグのコンボを確定';
  }

  @override
  String get stepUpReasonComboClose => 'コンボの決済を確定';

  @override
  String get combosTitle => 'コンボ';

  @override
  String get comboPotentialPayout => '払い戻し見込み額';

  @override
  String get comboEstimatedValue => '推定価値';

  @override
  String get comboEstimateNote => '各レッグの価格からの推定値です。正確な価格は決済時に表示されます。';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$totalレッグ中$settledレッグが確定';
  }

  @override
  String get comboLegWon => '的中';

  @override
  String get comboLegLost => '不的中';

  @override
  String get comboLegOpen => '未確定';

  @override
  String get comboLegVoid => '無効';

  @override
  String get comboLegs => 'レッグ';

  @override
  String get comboChartEstimate => '推定価値の推移';

  @override
  String get comboChartUnavailable => 'このコンボのチャートはまだありません';

  @override
  String get comboClose => 'コンボを決済';

  @override
  String comboCloseFor(String amount) {
    return '受取額 $amount';
  }

  @override
  String get comboCloseExact => '手数料差引後の正確な金額';

  @override
  String comboClosed(String amount) {
    return 'コンボを$amountで決済しました';
  }

  @override
  String get comboNoBuyers => '現在このコンボを買う人はいません。後でもう一度お試しください。';

  @override
  String comboClaim(String amount) {
    return '$amountを受け取る';
  }

  @override
  String get comboLost => 'このコンボは外れました';

  @override
  String get hlOrdersEndedTitle => 'Hyperliquidにより終了';

  @override
  String get hlOrderEndedMargin => 'キャンセル：維持に必要な証拠金が不足していました。';

  @override
  String get hlOrderEndedReduceOnly => 'キャンセル：対象のポジションがすでに存在しないため、縮小できませんでした。';

  @override
  String get hlOrderEndedSibling => 'キャンセル：対になる利益確定または損切り注文が約定しました。';

  @override
  String get hlOrderEndedOiCap => 'キャンセル：このマーケットは建玉の上限に達しました。';

  @override
  String get hlOrderEndedDelisted => 'キャンセル：このマーケットは上場廃止になりました。';

  @override
  String get hlOrderEndedLiquidated => 'キャンセル：ポジションが清算されました。';

  @override
  String get hlOrderEndedSelfTrade => 'キャンセル：ご自身の別の注文と約定してしまうためです。';

  @override
  String get hlOrderEndedScheduled => '予約キャンセルによりキャンセルされました。';

  @override
  String get hlOrderEndedTriggered => '発動：価格に達したため、注文が送信されました。';

  @override
  String get hlOrderEndedRejected => 'Hyperliquidにより拒否されました。';

  @override
  String get hlOrderEndedOther => 'Hyperliquidにより終了しました。';

  @override
  String hlBannerFilled(String coin) {
    return '$coinの注文が約定しました';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coinの利益確定が発動しました';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coinの損切りが発動しました';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coinのトリガー注文を送信しました';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return '$coinのポジションが清算されました';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coinは清算価格（$price）まで$distanceです。証拠金を追加するか、ポジションを縮小してください。';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coinのファンディングが高くなっています。ポジションは1日あたり約$amountを支払います。';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coinの注文：$reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return '次回ファンディングまで$time：約$amountを支払います';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return '次回ファンディングまで$time：約$amountを受け取ります';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count分';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coinは利益確定価格（$price）まで$distanceです。';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coinは損切り価格（$price）まで$distanceです。';
  }

  @override
  String get hlLayerPressure => '売買の勢い';

  @override
  String get hlLayerPressureNote => '過去5分間の買いと売りの比率';

  @override
  String get hlLayerBigTrades => '大口約定';

  @override
  String get hlLayerBigTradesNote => 'チャートを開いてからの異常に大きな約定';

  @override
  String get hlLayerOi => '建玉シグナル';

  @override
  String get hlLayerOiNote => 'チャートを10分間表示した後、大きく変動したときに表示されます';

  @override
  String get hlLayerCrowd => '予測の水準';

  @override
  String get hlLayerCrowdNote => '予測による、特定の価格に到達する確率';

  @override
  String get hlLayerMacro => 'FRBとインフレの日程';

  @override
  String get hlLayerMacroNote => '次回のFRBの政策決定と米国のインフレ指標発表';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$dateまでに$percent';
  }

  @override
  String get hlChartFedDecision => 'FRBの政策決定';

  @override
  String get hlChartUsInflation => '米国のインフレ';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return '建玉増加：$minutes分間で$percent';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return '建玉減少：$minutes分間で$percent';
  }

  @override
  String get hlMarginAdd => '証拠金を追加';

  @override
  String get hlMarginRemove => '証拠金を減らす';

  @override
  String get hlMarginAddExplain => '証拠金を増やすと清算価格が遠ざかります。利用可能な現金から差し引かれます。';

  @override
  String get hlMarginRemoveExplain => '証拠金を減らすと清算価格が近づきます。利用可能な現金に戻ります。';

  @override
  String hlMarginCanAdd(String amount) {
    return '利用可能：$amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return '減らせる額：$amount';
  }

  @override
  String get hlMarginLeverageAfter => '変更後のレバレッジ';

  @override
  String get hlMarginTooMuch => '移動できる額を超えています。';

  @override
  String get hlMarginAdded => '証拠金を追加しました';

  @override
  String get hlMarginRemoved => '証拠金を減らしました';

  @override
  String hlMarginStepUp(String coin) {
    return '$coinの証拠金を変更';
  }

  @override
  String get hlPositionMoney => 'ポジション内の資金';

  @override
  String get hlIfYouCloseNow => '今決済した場合';

  @override
  String get hlMargin => '証拠金';

  @override
  String get hlPositionSizeExplain =>
      'ポジションサイズはレバレッジで動かしている金額で、あなたの資金ではありません。決済すると、証拠金に損益を加えた額が戻ります。';

  @override
  String get hlLiquidation => '清算';

  @override
  String hlLiqAway(String percent) {
    return 'あと$percent';
  }

  @override
  String get hlNoLiquidationPrice => '清算価格なし';

  @override
  String get hlMarginModeAdd => '追加';

  @override
  String get hlMarginModeRemove => '減らす';

  @override
  String hlMarginAddTitle(String coin) {
    return '$coinに証拠金を追加';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return '$coinの証拠金を減らす';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return '投資残高から$amountをこのポジションに追加します。';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'このポジションから$amountを投資残高に戻します。';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return '清算価格は$fromから$toに変わります。';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return '投資残高は$fromから$toになります。';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return '保有中の$coinポジションのレバレッジと証拠金モードも変更されます。';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coinは建玉の上限に達しています。ポジションを増やす注文は拒否される場合があります。縮小や決済は引き続き可能です。';
  }

  @override
  String get hlRejectTick => '価格がこのマーケットの呼値に合っていません。きりのよい価格でお試しください。';

  @override
  String get hlRejectMinNotional => '注文額は\$10以上にしてください。';

  @override
  String get hlRejectReduceOnly =>
      'この注文はポジションを縮小することしかできませんが、ポジションが増える内容でした。ポジションはすでに決済されている可能性があります。';

  @override
  String get hlRejectPostOnly => 'ポストオンリー注文はすぐに約定させることはできません。価格を市場価格から離してください。';

  @override
  String get hlRejectNoLiquidity =>
      'その価格で約定できる相手がいませんでした。もう一度お試しいただくか、許容スリッページを広げてください。';

  @override
  String get hlRejectTpsl => '利益確定または損切りの価格が、現在価格に対して逆側にあります。';

  @override
  String get hlRejectOiCap =>
      'このマーケットは建玉の上限に達しているため、ポジションの拡大は停止中です。縮小や決済は引き続き可能です。';

  @override
  String get hlRejectOracle => 'その価格は市場価格から離れすぎています。';

  @override
  String amountMinimumInline(String amount) {
    return '最小額 $amount';
  }

  @override
  String get salSource => '出典';

  @override
  String get portfolioStatVolume => '取引高';

  @override
  String get portfolioStatTrades => '取引回数';

  @override
  String get investingDeposit => '投資への入金';

  @override
  String get predictionsDeposit => '予測への入金';

  @override
  String get walletActionsTitle => '資金管理';

  @override
  String portfolioCategoryShare(String percent) {
    return '合計の$percent';
  }

  @override
  String get shareHeaderLabel => '友達に送る';

  @override
  String get bragPositionAction => 'このポジションを自慢する';

  @override
  String get bragPositionActionSub => '成績が分かるカード';

  @override
  String get bragPortfolioAction => 'ポートフォリオを自慢する';

  @override
  String get bragBarLabel => 'シェアして自慢';

  @override
  String get bragPortfolioBarLabel => 'ポートフォリオをシェア';

  @override
  String get bragPnlBarLabel => '利益をシェア';

  @override
  String get bragMyPnl => '私の利益';

  @override
  String bragShareText(String title, String link) {
    return 'Kuteで$title $link';
  }

  @override
  String get bragMyPortfolio => '私のポートフォリオ';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count件',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'コード';

  @override
  String get bragSinceYouBought => '購入時から';

  @override
  String get bragAboutIt => '自慢しよう';

  @override
  String get positionShareCardSub => 'Send the market or show off your result';

  @override
  String get recoverYourAccountTitle => 'Recover your account';

  @override
  String get barNeedAmount => 'Enter an amount';

  @override
  String get barNeedLowerAmount => 'Lower the amount';

  @override
  String get barNeedRaiseAmount => 'Raise the amount';

  @override
  String get barNeedRecipient => 'Add who to send to';

  @override
  String get barNeedNetwork => 'Pick a network';

  @override
  String get barNeedCoin => 'Pick a coin';

  @override
  String get barNeedAddress => 'Paste an address';

  @override
  String get barNeedValidAddress => 'Check the address';

  @override
  String get barNeedTick => 'Tick the box to continue';

  @override
  String get barNeedPin => 'Enter your 6-digit PIN';

  @override
  String get barNeedPinAgain => 'Enter the PIN again';

  @override
  String get barNeedName => 'Enter a name';

  @override
  String get barNeedCode => 'Enter a code';

  @override
  String get barNeedPhrase => 'Enter your 12 words';

  @override
  String get passkeyChoiceHaveWallet => 'すでにウォレットを持っています';

  @override
  String get startLogIn => 'ログイン';

  @override
  String get logInChoiceDescription => 'ウォレットを開く方法を選んでください。';

  @override
  String get logInWithWords => '12個の単語を使う';

  @override
  String get barNeedPublicKey => 'Paste a public key';

  @override
  String get barNeedNote => 'Write a note';

  @override
  String get barNeedFee => 'Pick a fee';

  @override
  String get barNeedPrice => 'Getting a price…';

  @override
  String get barNeedOption => 'Pick an option';

  @override
  String get barNeedWallet => 'Pick a wallet';

  @override
  String get barNeedCheckAmount => 'Check the amount';

  @override
  String get barNeedWait => 'One moment…';

  @override
  String get searchPredictionsOrManageAi => '予測を検索、またはAIで管理';

  @override
  String get searchInvestmentsOrManageAi => '投資を検索、またはAIで管理';

  @override
  String get searchOrManageAi => '検索、またはAIで管理';

  @override
  String get connectOwnAiTitle => '自分のAIを接続';

  @override
  String get connectOwnAiSubtitle => 'Claude、ChatGPT、Grokにウォレットを管理させましょう';

  @override
  String get financialHubAndSettings => '資金管理と設定';

  @override
  String get portfolioStatsActive => 'アクティブ';

  @override
  String get portfolioStatsHistoric => '履歴';

  @override
  String get portfolioStatAtStake => '投入額';

  @override
  String get portfolioProfitLoss => '利益';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを追加 · $amount',
        'other': 'ショートを追加 · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを縮小 · $amount',
        'other': 'ショートを縮小 · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを決済',
        'other': 'ショートを決済',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングに転換 · $amount',
        'other': 'ショートに転換 · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': '$size $coinのロングを保有中 — この注文で追加します',
        'other': '$size $coinのショートを保有中 — この注文で追加します',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionReduces(
      String side, String size, String remaining, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': '$size $coinのロングを保有中 — この注文で$remaining $coinに縮小します',
        'other': '$size $coinのショートを保有中 — この注文で$remaining $coinに縮小します',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': '$size $coinのロングを保有中 — この注文で決済します',
        'other': '$size $coinのショートを保有中 — この注文で決済します',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionFlips(
      String side, String size, String remainder, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': '$size $coinのロングを保有中 — この注文で決済し、$remainder $coinのショートを建てます',
        'other': '$size $coinのショートを保有中 — この注文で決済し、$remainder $coinのロングを建てます',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを追加しました',
        'other': 'ショートを追加しました',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを縮小しました · $size $coin',
        'other': 'ショートを縮小しました · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングを決済しました',
        'other': 'ショートを決済しました',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングに転換しました · $size $coin',
        'other': 'ショートに転換しました · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investments total';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amountを$venueへ移動中';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount coming back from $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount unavailable until balancing completes';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Incoming $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Add $amount to Investments';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$coinを最低額で$side';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return '$sideを最低額で予測';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$sideに$amount';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return '$amountを追加 · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '最低額まであと$amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'ロングに追加',
        'other': 'ショートに追加',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · 的中で$amount';
  }

  @override
  String get slipMoveFee => 'Move fee';

  @override
  String get slipMoveFromDollars => 'ドルから移動';

  @override
  String get slipMoveFromBitcoin => 'ビットコインから移動';

  @override
  String get slipMoveFromInvesting => '投資から移動';

  @override
  String get slipMoveFromPredictions => '予測から移動';

  @override
  String get addMoneyToInvestments => 'Investments に入金';

  @override
  String get depositFromSpendingWallet => '支払い用ウォレット';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return '支払い用ウォレット · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle => 'ドルを送るアドレスを取得';

  @override
  String get portfolioStatOpenPnl => '含み益';

  @override
  String multiMoveSendTitle(String amount) {
    return '$amountを送金';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return '$amountを$destinationへ移動';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered 着金 · 残り $remaining';
  }

  @override
  String get activityPartlyDone => '一部完了';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amountは$placeに残っています';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return '$amountは$balanceにあります。タップしてビットコインへ移動';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return '$amountは$balanceにあります。送金は完了していません';
  }

  @override
  String get usdReceiveDepositNow => '今すぐ入金';

  @override
  String get usdReceiveFromYourWallet => 'あなたのウォレットから';

  @override
  String get usdReceiveFromAnotherWallet => '別のウォレットまたは取引所から';

  @override
  String get receiveAnotherCrypto => '他の暗号資産';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coinsなど';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$firstと$second';
  }

  @override
  String get usdWithdrawToYourWallet => 'あなたのウォレットへ';

  @override
  String get usdWithdrawToAnotherWallet => '別のウォレットまたは取引所へ';

  @override
  String get usdWithdrawNow => '今すぐ出金';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Investmentsに$amountを追加中';
  }

  @override
  String get slipStepPreparingPrediction => '予測を準備しています';

  @override
  String get slipStepPreparingOrder => '注文を準備しています';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return '$sideに$amountを予測中';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return '$amountの$market $sideを開始中';
  }

  @override
  String get slipStepTakingLonger => '予想より時間がかかっています。もう少しお待ちください、まもなく完了します。';

  @override
  String slipFundingReadyToPlace(String amount) {
    return '$amountはInvestmentsにあります。タップして注文してください。';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Investmentsへの追加は完了しませんでした。ビットコインは返金されます。';

  @override
  String get slipFundingPriceMoved => '価格の動きが速すぎました。';

  @override
  String get slipFundingRoundClosed => '資金が届く前にこのラウンドが終了しました。';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return '資金の移動中に価格が$priceに変わりました。';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return '資金の移動中にこのラウンドが終了しました。$amountは予測にあります。';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return '$amountは予測にあります。タップしてもう一度お試しください。';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return '$amountは投資にあります。タップしてもう一度お試しください。';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return '$coinに証拠金$amountを追加中';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return '$amountはInvestmentsにあります。タップして証拠金を追加してください。';
  }

  @override
  String get positionProtectIt => '保護する';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return '$marketが$priceまで下がると、このポジションは決済され、$amountを失います。';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return '$marketが$priceまで上がると、このポジションは決済され、$amountを失います。';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return '$outcomeが負けると$costを失い、勝つと$payoutを受け取ります。';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return '$sourceから$amountを移動中';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$sourceから$amountを移動しました';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return '$amountを移動中：$source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amountを移動しました：$source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$sourceからの$amountは移動されませんでした';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return '$source経由のルートが混雑中のため、$via経由で移動します';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$sourceから$via経由で移動します';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return '$source経由のルートが利用できないため、$via経由で移動します';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return '$sourceから直接送るには金額が少ないため、$via経由で移動します';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return '$amountは$balanceにあります。注文は完了していません';
  }

  @override
  String get moneyStepConverting => 'pUSDに変換中';

  @override
  String get moneyStepConverted => 'pUSDに変換しました';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての到着を待っています',
      two: '両方の到着を待っています',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべて届きました',
      two: '両方届きました',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return '$source1から$amount1、$source2から$amount2を移動中';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return '$countつの残高から$amountを移動中';
  }

  @override
  String get moneyStepApproving => '利用を承認中';

  @override
  String get moneyStepApproved => '利用を承認しました';

  @override
  String get moneyStepConfirming => '残高を確認中';

  @override
  String get moneyStepConfirmed => '残高を確認しました';

  @override
  String get moneyStepCrediting => '取引残高に入金中';

  @override
  String get moneyStepCredited => '取引残高に入金しました';

  @override
  String moneyStepBuying(String amount) {
    return '$amountをビットコインへ移動中';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amountをビットコインへ移動しました';
  }

  @override
  String get moneyStepArriving => 'ビットコインに着金中';

  @override
  String get moneyStepArrived => 'ビットコインに着金しました';

  @override
  String moneyStepSending(String amount) {
    return '$amountを送金中';
  }

  @override
  String moneyStepSent(String amount) {
    return '$amountを送金しました';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return '$placeにて';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$total件中$count件が到着';
  }

  @override
  String get moneyJourneyPlaced => '注文完了！';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return '$network のあなたのアドレス $address に返金されました。';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      '移動するには、同じリカバリーフレーズで MetaMask などのウォレットを使ってください。';

  @override
  String get cctpRefundContactSupport => '移動するには、サポートにお問い合わせください。';

  @override
  String get portfolioSectionPnlCharts => '利益';

  @override
  String get portfolioSectionBalances => 'ポジション';

  @override
  String balanceChangePastWeek(String change) {
    return '過去1週間で$change';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '過去1か月で$change';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '過去3か月で$change';
  }

  @override
  String balanceChangePastYear(String change) {
    return '過去1年で$change';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '全期間で$change';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$dateから$change';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change、$start〜$end';
  }

  @override
  String get balanceNoChangePastWeek => '過去1週間は変動なし';

  @override
  String get balanceNoChangePastMonth => '過去1か月は変動なし';

  @override
  String get balanceNoChangePast3Months => '過去3か月は変動なし';

  @override
  String get balanceNoChangePastYear => '過去1年は変動なし';

  @override
  String balanceNoChangeSince(String date) {
    return '$dateから変動なし';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return '変動なし、$start〜$end';
  }

  @override
  String get balanceChartEmptyBitcoin => 'ビットコインを保有すると、残高の推移がここに表示されます';

  @override
  String get balanceChartEmptyDollars => 'ドルを保有すると、残高の推移がここに表示されます';

  @override
  String get chartPeriodPastWeek => '過去1週間';

  @override
  String get chartPeriodPastMonth => '過去1か月';

  @override
  String get chartPeriodPast3Months => '過去3か月';

  @override
  String get chartPeriodPastYear => '過去1年';

  @override
  String get chartPeriodAllTime => '全期間';

  @override
  String get chartNoChange => '変動なし';

  @override
  String get pnlChartNoHistory => '利益は最初のポジション後に表示されます。';

  @override
  String get balanceChartNoHistory => '残高履歴は最初の取引から始まります。';

  @override
  String get pnlChartEmpty => '取引や予測をすると、利益がここに表示されます';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のポジション',
      one: '1件のポジション',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => '投資可能額';

  @override
  String get portfolioNoOpenPositions => '保有中のポジションはありません';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$sharesシェア · 平均$price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'エントリー $price';
  }

  @override
  String get activityOnItsWay => '処理中';

  @override
  String get investingTradfi => '伝統的資産';

  @override
  String get purchaseShort => '購入';

  @override
  String get categoryGroupDiscover => '発見';

  @override
  String get categoryGroupMarkets => 'マーケット';

  @override
  String get categoryGroupTopics => 'トピック';

  @override
  String get categoryGroupTrendingNow => '今のトレンド';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のマーケット',
      one: '1件のマーケット',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => '最も活発';

  @override
  String get categoryStatToday => '今日';

  @override
  String categoryStatVolToday(String amount) {
    return '今日の出来高 $amount';
  }

  @override
  String categoryAllOf(String group) {
    return '$groupのすべて';
  }

  @override
  String get searchHomeMovingNow => '今動いている';

  @override
  String get searchHomeTrendingPredictions => 'トレンドの予測';

  @override
  String get barPickMarketGroup => 'マーケットグループを選択';

  @override
  String get barPickMarketGroupSub => 'またはSalに探してもらう';

  @override
  String get barShareWithFriends => '友達に送る';

  @override
  String get barShareMarketSub => 'マーケットまたは予測を送る';

  @override
  String get barSharePositionSub => 'マーケットまたはポジションを送る';

  @override
  String get shareTheMarket => 'マーケットを送る';

  @override
  String get shareTheMarketSub => '見るためのリンクが届きます';

  @override
  String get shareThisPosition => 'このポジションを送る';

  @override
  String get shareThisPositionSub => 'マーケットとあなたの成績';

  @override
  String get sendThisPrediction => 'この予測を送る';

  @override
  String get sendThisInvestment => 'この投資を送る';

  @override
  String get sendThisPickSub => 'あなたの選択がすぐ注文できる状態で届きます';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title：$outcome';
  }

  @override
  String get portfolioInvestedLabel => '投資額';

  @override
  String get portfolioAvailableLabel => '利用可能';

  @override
  String get balanceNoHistoryTitle => '残高履歴はまだありません';

  @override
  String get balanceNoHistorySub => '最初の取引から始まります。';

  @override
  String balanceGoalLevel(int level) {
    return 'レベル $level';
  }

  @override
  String get balanceLevelName0 => 'Kute お昼寝';

  @override
  String get balanceLevelName1 => 'Kute コイン';

  @override
  String get balanceLevelName2 => 'Kute スタック';

  @override
  String get balanceLevelName3 => 'Kute 表彰台';

  @override
  String get balanceLevelName4 => 'Kute ブリーフケース';

  @override
  String get balanceLevelName5 => 'Kute 金庫';

  @override
  String get balanceLevelName6 => 'Kute タワー';

  @override
  String get balanceLevelName7 => 'Kute 金塊';

  @override
  String get balanceLevelName8 => 'Kute 山盛り';

  @override
  String get balanceLevelName9 => 'Kute 王冠';

  @override
  String get balanceLevelName10 => 'Kute レジェンド';

  @override
  String get balanceLevelName11 => 'Kute のチャート超え';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$goalまで$percent%';
  }

  @override
  String get balanceGoalsHeading => '目標';

  @override
  String get balanceGoalsTab => '目標';

  @override
  String get balanceLadderTitle => 'レベル';

  @override
  String balanceLadderFrom(String amount) {
    return '$amountから';
  }

  @override
  String balanceLadderUnder(String amount) {
    return '$amount未満';
  }

  @override
  String get balanceGoalNext => '次の目標';

  @override
  String balanceGoalToGo(String amount) {
    return 'あと$amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return '次: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return '$amountをドルへ移す';
  }

  @override
  String get balanceGoalMovePlain => 'ドルへ移す';

  @override
  String balanceMilestonePassed(String amount) {
    return '$amountを突破';
  }

  @override
  String get balanceMilestonePassedLine => 'ビットコインとドルの合計。Salは平静を装っています。';

  @override
  String get pnlNoHistoryTitle => '利益はまだありません';

  @override
  String get pnlByVenue => 'By venue';

  @override
  String get portfolioPnlAllVenues => 'すべて';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のポジションはグラフ外（履歴なし）',
      one: '1件のポジションはグラフ外（履歴なし）',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return '$amount 上昇';
  }

  @override
  String portfolioHeroDown(String amount) {
    return '$amount 下落';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return '$amount のプラス';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return '$amount のマイナス';
  }

  @override
  String get portfolioPnlFromClosed => '決済済みポジションから';

  @override
  String get portfolioPnlOnOpen => '保有中のポジションで';

  @override
  String get portfolioPnlByProduct => '商品別';

  @override
  String get portfolioClosedPositions => '決済済みポジション';

  @override
  String get portfolioBrowseInvesting => '投資を見る';

  @override
  String get dollarsStartInvesting => '投資を始める';

  @override
  String get activityFilterTrades => '取引';

  @override
  String get activityFilterPayouts => '払い戻し';

  @override
  String get activityFilterTransfers => '振替';

  @override
  String activityRowClosedLong(String coin) {
    return '決済 · $coin ロング';
  }

  @override
  String activityRowClosedShort(String coin) {
    return '決済 · $coin ショート';
  }

  @override
  String get pnlStatRealisedAllTime => 'All time realised';

  @override
  String get pnlStatUnrealisedAllTime => 'All time unrealised';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Invested in $venue';
  }

  @override
  String get pnlStatWinRate => 'Win rate';

  @override
  String get portfolioAllTime => '全期間';

  @override
  String get barWhatIsThis => 'これは何？';

  @override
  String get barReceiveExplainSub => 'Salが受け取りの仕組みを説明します';

  @override
  String get barReceiveQuestion =>
      'この受け取り画面について説明してください：QRコード、Lightningアドレス、統合・ビットコインのみ・Lightningのみの違い、「その他の対応通貨」の意味';

  @override
  String get barScannerLabel => '何をスキャンできる？';

  @override
  String get barScannerQuestion =>
      'Kuteのスキャナーで何をスキャンできますか？アドレス、インボイス、QRコード、そしてスキャン後に何が起こるかを教えてください。';

  @override
  String get barBackupLabel => 'なぜバックアップ？';

  @override
  String get barBackupQuestion =>
      'なぜウォレットをバックアップすべきですか？リカバリーフレーズとは何か、どう安全に保管すればよいですか？';

  @override
  String get barReceiptLabel => 'ここで何があった？';

  @override
  String get barReceiptQuestion =>
      'この取引レシートについて説明してください：何が移動したか、手数料、ステータス、各行の意味';

  @override
  String get barAskSalSub => 'この画面についてSalに質問';

  @override
  String get barMoveMoney => '資金を移動';

  @override
  String get barMoveMoneySub => 'どこに移すかSalに質問';

  @override
  String get barAskWhatNext => '次に何が起こるかSalに質問';

  @override
  String get barAskAboutKute => 'KuteについてSalに質問';

  @override
  String get searchHomeRecent => '最近';

  @override
  String get searchHomeClear => 'クリア';

  @override
  String get searchScopeTitle => '検索対象';

  @override
  String get searchShowMore => 'もっと見る';

  @override
  String get shareSendToAnyone => '誰にでも送る';

  @override
  String get shareSendToAnyoneSubtitle => 'Kuteで受け取れるリンク';

  @override
  String get shareWhoIsItFor => '誰に送りますか？';

  @override
  String get shareFirstNameHint => '名前（任意）';

  @override
  String get shareCreateLink => 'リンクを作成';

  @override
  String get shareCreatingLink => 'リンクを作成中';

  @override
  String get shareCreateFailed => 'リンクを作成できませんでした。もう一度お試しください。';

  @override
  String shareAmountInBitcoin(String amount) {
    return 'ビットコインで$amount';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$nameさん、Kuteで$amountを送りました。こちらから受け取ってください：$url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Kuteで$amountを送りました。こちらから受け取ってください：$url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$nameさん、Kuteで予測を送りました：$titleで$outcome、$amount。受け取りはこちら：$url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Kuteで予測を送りました：$titleで$outcome、$amount。受け取りはこちら：$url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$nameさん、Kuteで投資を送りました：$titleで$outcome、$amount。受け取りはこちら：$url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Kuteで投資を送りました：$titleで$outcome、$amount。受け取りはこちら：$url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'リンク送信済み · $nameさんの受け取り待ち';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'リンク送信済み · 受け取り待ち';

  @override
  String get shareLinkClaimedReady => '受け取り済み · 送金準備完了';

  @override
  String get shareLinkPaid => '送金済み';

  @override
  String get shareLinkCancelled => 'キャンセル済み';

  @override
  String get shareLinkExpired => '期限切れ';

  @override
  String get shareLinkCancel => 'リンクをキャンセル';

  @override
  String get shareLinkCancelFailed => 'リンクをキャンセルできませんでした。もう一度お試しください。';

  @override
  String get shareLinkShareAgain => 'もう一度共有';

  @override
  String get sharePendingLinksTitle => '送信したリンク';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$nameさんが$amountを受け取りました';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return '$amountが受け取られました';
  }

  @override
  String get shareClaimedPromptBody => '今すぐ送金して完了しましょう。確認するまでウォレットからは出金されません。';

  @override
  String get shareSendNow => '今すぐ送金';

  @override
  String get shareLater => 'あとで';

  @override
  String get storageWarningBackupTitle => '12個の単語を書き留めてください';

  @override
  String get storageWarningBackupBody =>
      'このウォレットはこのブラウザの中にあります。ブラウザは、7日間開かれなかったサイトのデータを消去することがあります。ウォレットを取り戻す方法は、12個の単語だけです。';

  @override
  String get storageWarningHomeScreenTitle => 'Kuteをホーム画面に追加';

  @override
  String get storageWarningHomeScreenBody =>
      'ホーム画面のKuteは、しばらく開かなくてもデータが保持されます。共有メニューを開き、ホーム画面に追加を選んでください。そこではKuteは空の状態で始まります。ログインをタップして、12個の単語を入力してください。';

  @override
  String get storageWarningDockTitle => 'KuteをDockに追加';

  @override
  String get storageWarningDockBody =>
      'Safariでファイル、次にDockに追加を選んでください。KuteはSafariとは別の独立したアプリとしてDockから開きます。空の状態で始まるので、ログインを選んで12個の単語を入力してください。';

  @override
  String get shareSendFailed => '送金できませんでした。次回Kuteを開いたときに再度確認します。';

  @override
  String claimTitle(String sender, String amount) {
    return '$senderから$amountが届きました';
  }

  @override
  String get claimSomeone => '誰か';

  @override
  String claimMarketLine(String market) {
    return '$marketの予測用';
  }

  @override
  String get claimButton => '受け取る';

  @override
  String get claimClaiming => '受け取り中';

  @override
  String get claimOnItsWay => '送金中';

  @override
  String claimArrivesWhenOpens(String sender) {
    return '$senderがKuteを開くと届きます。';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$senderから予測が届きました';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$senderから投資が届きました';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return '$senderの送金を待っています';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amountがドル残高に入りました';
  }

  @override
  String get claimPlacePrediction => '予測を注文';

  @override
  String get claimPlaceInvestment => '投資を注文';

  @override
  String get claimOpenMarket => 'マーケットを開く';

  @override
  String get claimAlreadyClaimed => 'このリンクはすでに受け取られています。';

  @override
  String get claimExpired => 'このリンクは有効期限が切れています。';

  @override
  String get claimUnavailable => 'このリンクは利用できません。';

  @override
  String get claimFailed => '受け取れませんでした。もう一度お試しください。';

  @override
  String get claimNeedsWallet => 'ウォレットを準備中です。しばらくしてからもう一度お試しください。';

  @override
  String get shareMarketShareLink => 'リンクを送る';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Kuteでこれを見て：$title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance%の確率';
  }

  @override
  String get sendRecipientSearchHint => '名前、電話番号、各種暗号資産アドレス';

  @override
  String get sendRecipientSearchHintNoPhone => '名前または暗号資産アドレス';

  @override
  String get sendMoveToYourDollars => 'ドルへ移動';

  @override
  String get sendMoveToYourBitcoin => 'ビットコインへ移動';

  @override
  String sendWhatTitle(String name) {
    return '$nameさんに送金';
  }

  @override
  String get sendWhatSubtitle => '何を送りますか？';

  @override
  String get sendWhatGift => '予測または投資';

  @override
  String get sendDollarsTitle => 'ドルを送金';

  @override
  String sendCoinTitle(String coin) {
    return '$coinを送金';
  }

  @override
  String get sendContacts => '連絡先';

  @override
  String get sendToAFriend => '友達に送る';

  @override
  String get sendToAFriendSub => 'ウォレット不要、Kuteで受け取れます';

  @override
  String get sendDollarsToAFriend => 'Send dollars to a friend';

  @override
  String get sendSomeoneElse => '別の人';

  @override
  String get sendAllowContactsInSettings => '設定で連絡先を許可';

  @override
  String get sendAllowContactsInSettingsSub => 'Kuteは許可された連絡先のみ表示できます';

  @override
  String get sendNoContactsMatch => '一致する連絡先はありません';

  @override
  String get sendContactsSearchHint => '連絡先を検索';

  @override
  String get sendContactsSeeYours => 'See your contacts';

  @override
  String get sendContactsSeeYoursSub => 'Send to friends from your phone book';

  @override
  String sendLinkToPhone(String phone) {
    return 'Send a link to $phone';
  }

  @override
  String get sendBadgeKute => 'On Kute';

  @override
  String get sendBadgeLightning => 'Lightning address';

  @override
  String get usdReceiveFromYourBitcoin => 'ビットコインから';

  @override
  String get receiveFromYourDollars => 'ドルから';

  @override
  String usdDollarsBalanceLine(String amount) {
    return 'ドル残高 $amount';
  }

  @override
  String get receiveBitcoinAndLightning => 'ビットコインとLightning';

  @override
  String get sendRailBitcoinOnchain => 'ビットコイン · オンチェーン';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return '$networkのアドレスではありません';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => '予測または投資を送る';

  @override
  String get sendPickMarketSub => 'マーケットを検索して、サイドを選びます';

  @override
  String get sendPickMarketSearchHint => '予測と投資を検索';

  @override
  String get sendPickMarketNoResults => '該当なし';

  @override
  String get sendPickSideSub => '相手に送るサイドを選んでください';

  @override
  String get shareSendAgainWhatsApp => 'WhatsAppで再送';

  @override
  String get shareSendAgainSms => 'SMSで再送';

  @override
  String get sendToLabel => '送金先';

  @override
  String get predictionsChance => 'の確率';

  @override
  String get actionSoon => 'Soon';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'ドルを購入';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'This password manager can\'t hold your Kute wallet';

  @override
  String get passkeyPrfUnsupportedBody =>
      'It doesn\'t support the key Kute needs, so nothing was created.';

  @override
  String get passkeyPrfUseApplePasswords => 'Use Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Use Google Password Manager';

  @override
  String get passkeyPrfPickApplePasswords => 'Pick Passwords when asked';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Pick Google Password Manager when asked';

  @override
  String get passkeyPrfUsePhraseInstead => 'Use a recovery phrase instead';

  @override
  String get passkeyPrfTryAgain => 'Try again';

  @override
  String get passkeyPrfSignInTitle =>
      'This password manager didn\'t return your Kute key';

  @override
  String get passkeyPrfSignInBody =>
      'Nothing was changed. Try again and pick the password manager that holds your Kute passkey.';

  @override
  String get passkeyPrfRestoreBody =>
      'It doesn\'t support the key Kute needs to open your wallet. Restore with your recovery phrase instead.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Restore with your recovery phrase';

  @override
  String get passkeyChoiceWorksWithApple => 'Works with Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Works with Google Password Manager';

  @override
  String get sendRecipientSendingTo => 'Sending to';

  @override
  String get sendRecipientChange => 'Change';

  @override
  String get sendOtherContacts => 'Other contacts';

  @override
  String get chartSheetTitle => 'チャート';

  @override
  String get chartIndEmaNote => '短期トレンド、転換が速い';

  @override
  String get chartIndBb => 'ボリンジャーバンド';

  @override
  String get chartIndBbNote => '価格の通常の振れ幅';

  @override
  String get chartIndRsiNote => '買いや売りが行き過ぎているか';

  @override
  String get chartIndMacdNote => 'モメンタムの上向き・下向きへの転換';

  @override
  String get chartIndVwapNote => '出来高で加重した平均約定価格';

  @override
  String get chartIndVolumeNote => '各足の取引量';

  @override
  String get chartReset => 'リセット';

  @override
  String chartPaneLimit(String name) {
    return '$nameをオフにしました：チャートの下に表示できるのは2つまでです';
  }

  @override
  String get chartToolCursor => 'カーソル';

  @override
  String get chartToolHorizontalLine => '水平線';

  @override
  String get chartToolPriceLine => '価格ライン';

  @override
  String get chartPriceLines => '価格ライン';

  @override
  String get chartPriceLineNew => '新しいライン';

  @override
  String get chartPriceLineNewNote => 'Kuteを開いている間のみ確認します';

  @override
  String get chartPriceLineAbove => '現在の価格より上';

  @override
  String get chartPriceLineBelow => '現在の価格より下';

  @override
  String chartPriceLineReachedOn(String when) {
    return '$whenに到達';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coinが$priceに到達しました';
  }

  @override
  String chartPriceLineLimit(int count) {
    return '価格ラインは$count本あります。追加するには1本削除してください。';
  }

  @override
  String get chartPriceLineAtPrice => 'それは現在の価格です。上または下の水準を選んでください。';

  @override
  String get chartPriceLineTooFar => '価格から離れすぎています。もっと近い水準を選んでください。';

  @override
  String get chartPriceLineRemoveTitle => 'この価格ラインを削除しますか？';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin（$price）';
  }

  @override
  String get chartPriceLineRemoveCta => '削除';

  @override
  String get chartMoreTools => 'その他';

  @override
  String get chartColor => '色';

  @override
  String get chartBlueColor => '青';

  @override
  String get chartLineSolid => '実線';

  @override
  String get chartLineDashed => '破線';

  @override
  String get chartExtendLine => '右に延長';

  @override
  String get chartLock => 'ロック';

  @override
  String get chartUnlock => 'ロック解除';

  @override
  String get chartDuplicate => '複製';

  @override
  String chartHintTapFirstPoint(String tool) {
    return '最初の点をタップ：$tool';
  }

  @override
  String get chartHintTapSecondPoint => '次に2つ目の点をタップしてください。';

  @override
  String chartHintToolKept(String tool) {
    return '$toolは選択したままです。タップすると終了します。';
  }

  @override
  String get chartHintLocked => 'ロック中です。移動するにはロックを解除してください。';

  @override
  String get chartHintPickToolKeep => 'ツールを選択してください。ダブルタップで選択したままにできます。';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Traded on $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind traded on $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind traded on Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'a perpetual on a crypto token';

  @override
  String get hlAboutKindStockPerp => 'a stock-linked perpetual';

  @override
  String get hlAboutKindCommodityPerp => 'a commodity-linked perpetual';

  @override
  String get hlAboutKindIndexPerp => 'an index-linked perpetual';

  @override
  String get hlAboutKindFxPerp => 'a currency-pair perpetual';

  @override
  String get hlAboutKindPreIpoPerp =>
      'a perpetual on a private company before its IPO';

  @override
  String get hlAboutKindRatesPerp => 'an interest-rate perpetual';

  @override
  String get hlAboutKindPerp => 'a perpetual';

  @override
  String get hlAboutKindSpot => 'a spot token';

  @override
  String get hlAboutKindStockSpot => 'a spot token tracking a stock';

  @override
  String get hlAboutKindCommoditySpot => 'a spot token tracking a commodity';

  @override
  String get hlAboutKindIndexSpot => 'a spot token tracking an index';

  @override
  String get receiptAskWhatHappened => 'What happened here?';

  @override
  String receiptCardOnSide(String side) {
    return '私は$side派';
  }

  @override
  String get receiptCardEntryChance => '参加時の確率';

  @override
  String get receiptCardCashedOut => '売却';

  @override
  String receiptCardSoldFor(String amount) {
    return '$amountで売却';
  }

  @override
  String get receiptCardNotThisTime => '今回は外れ';

  @override
  String get receiptCardPaidOut => '受け取り済み';

  @override
  String get receiptCardMoved => '移動';

  @override
  String get receiptEdgeNoBank => 'この支払いで傷ついた銀行はありません。';

  @override
  String get receiptEdgeSentNext => '送金完了。次へ。';

  @override
  String get receiptEdgeLanded => '着金。書類はゼロ。';

  @override
  String get receiptEdgeIncoming => '向かっています。待つのも機能のうち。';

  @override
  String get receiptEdgeMoved => '同じお金。もっといい場所へ。';

  @override
  String get receiptEdgeStacked => 'また少し積み増し。';

  @override
  String get receiptEdgeTookSome => '少しだけ手仕舞い。';

  @override
  String get receiptEdgeLockedIn => '決めた。あとは待つだけ。';

  @override
  String get receiptEdgeOnRecord => '私の予想。記録済み。';

  @override
  String get receiptEdgeTookWin => '勝ちを持って退場。';

  @override
  String get receiptEdgeCutIt => '切った。次へ。';

  @override
  String get receiptEdgeInAndOut => '入って、出た。';

  @override
  String get receiptEdgeWrongToday => '今日は外れ。また明日。';

  @override
  String get receiptEdgeLesson => '授業料、全額支払い済み。';

  @override
  String get receiptEdgeCollected => '予想的中。受け取り済み。';

  @override
  String get receiptEdgeOpened => '参戦。あとは市場次第。';

  @override
  String get receiptResult => 'Result';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Paid from $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Paid from $first and $second';
  }

  @override
  String predictNextWindow(String time) {
    return '次 · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset 上昇か下落か · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset up or down · ${minutes}m';
  }

  @override
  String get sendFrequent => 'Frequent';

  @override
  String get sendAllContacts => 'All contacts';

  @override
  String get shareCardReadyTitle => 'カードの準備ができました';

  @override
  String shareCardToday(String change) {
    return '今日 $change';
  }

  @override
  String shareCardForNamed(String name) {
    return '$nameさんへ';
  }

  @override
  String get shareCardForYou => 'あなたへ';

  @override
  String shareCardPickForNamed(String name) {
    return '$nameさんへのおすすめ';
  }

  @override
  String get shareCardPickForYou => 'あなたへのおすすめ';

  @override
  String get shareCardInvestmentForYou => 'あなたへの投資';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$nameさんへの投資';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$asset $side';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcomeの勝利';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'ビットコインで · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Kuteで受け取る';

  @override
  String get shareEdgeStockEarly => 'ニュースになる前に買う人もいる。';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change上昇。どういたしまして。';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name、言ったでしょ。';
  }

  @override
  String get shareEdgeStockDiscount => '暴落じゃない、バーゲンだ。';

  @override
  String get shareEdgeStockPanic => 'みんながパニックの間に買う。';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance。早すぎただけ、間違いじゃない。';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '群衆の$chanceは間違っている。';
  }

  @override
  String get shareEdgePredictionDare => '逆を選んでみなよ。どうぞ。';

  @override
  String get shareEdgePredictionPolitics => '世論調査は意見。これはお金。';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome一択。';
  }

  @override
  String get shareEdgeMoneyWisely => '賢く使って。まあ、好きにして。';

  @override
  String get shareEdgeMoneyFlex => 'ちょっとした自慢です。';

  @override
  String get shareEdgeMoneyBitcoin => 'タダのビットコイン。珍しい光景。';

  @override
  String get shareEdgeBragPattern => '運じゃない。パターン認識。';

  @override
  String shareEdgeBragScrolling(String amount) {
    return 'あなたがスクロールしている間に$amount。';
  }

  @override
  String get shareEdgeBragStillTrading => '大きくマイナス、それでもトレード中。';

  @override
  String shareEdgeBragCharacter(String amount) {
    return '$amountずつ、人格形成中。';
  }

  @override
  String get shareEdgePatience => '忍耐もポジションのうち。';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcomeの確率';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$outcomeに$amount';
  }

  @override
  String get bragMyPosition => '私のポジション';

  @override
  String get shareCardOutcomeYes => 'Yes';

  @override
  String get shareCardOutcomeNo => 'No';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$nameは$price、今日$change上昇';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$nameは$price、今日$change下落';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$nameは$price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$nameは想定$priceで取引中';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$nameは1バレル$price';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$nameは1オンス$price';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$nameは$price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'マーケット予想：$outcomeの確率は$chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'マーケット予想：確率$chance';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return '$outcomeが$opponentに対し$chanceで優勢';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return '$outcomeが$chanceで優勢';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome：勝率$chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '実現する確率$chance';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcomeの確率$chance';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '実現する確率は$chance';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcomeの確率は$chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chanceがYes';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chanceがNo';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome：確率$chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$nameさん、友達から届きました';
  }

  @override
  String get claimCardFromFriend => '友達から届きました';

  @override
  String claimCardPickNamed(String name) {
    return '$nameさん、友達からおすすめが届きました';
  }

  @override
  String get claimCardPick => '友達からおすすめが届きました';

  @override
  String get claimCardTapClaim => 'あなたのものです。「受け取る」をタップ。';

  @override
  String get bragWonCaps => '言った通り';

  @override
  String bragWonFrom(String entry) {
    return '$entryから的中';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return '支払い $paid · 払い戻し $payout';
  }

  @override
  String get bragWonAction => 'この的中を自慢する';

  @override
  String get bragEdgeWonReceipts => '確定。証拠はこちら。';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return '$entryで参入。読みどおり。';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '正解して$amount。';
  }

  @override
  String get challengeToggle => '挑戦状を送る';

  @override
  String get challengeToggleSub => '逆の側を選ぶよう挑発する';

  @override
  String get challengeCaps => '挑戦状';

  @override
  String challengeCapsNamed(String name) {
    return '$nameさんへの挑戦状';
  }

  @override
  String get challengeCapsRecipient => '友達からの挑戦状';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$nameさん、友達からの挑戦状';
  }

  @override
  String get challengeMySide => '私の側';

  @override
  String get challengeFriendSide => '友達の側';

  @override
  String get challengeYourSide => 'あなたの側？';

  @override
  String challengeStake(String amount) {
    return '$amountは私のおごり';
  }

  @override
  String challengeEdgeWrong(String side) {
    return '私は$side。間違ってると思う？なら逆を選んで。';
  }

  @override
  String challengeEdgeFight(String side) {
    return '$sideだと思う。受けて立つ？';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side。違うなら証明して。';
  }

  @override
  String challengeEdgeMove(String side) {
    return '$sideを選んだ。次はあなたの番。';
  }

  @override
  String get shareEdgeMoneyNoStrings => '下心なし。確認済み。';

  @override
  String get shareEdgeMoneyMakeItText => 'お金を、メッセージ感覚で。';

  @override
  String get shareEdgeMoneyLowBar => '銀行より速い。ハードル低め。';

  @override
  String get shareEdgeMoneyNoForms => '書類なし。世間話もなし。';

  @override
  String get shareEdgeMoneyActNatural => 'サプライズ。自然にふるまって。';

  @override
  String get shareEdgeMoneyInAdvance => '先に言っとく。どういたしまして。';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount。理由は聞かない。';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'プレゼント。貸しじゃない。たぶん。';

  @override
  String get shareEdgeMoneyAllAtOnce => '一気に使わないように。';

  @override
  String get shareEdgeMoneyGetUsed => 'これが普通だと思わないで。';

  @override
  String get shareEdgeMoneyLittleEgo => '愛をこめて。ちょっとドヤ顔で。';

  @override
  String get shareEdgeMoneyNoBank => '銀行には相談してない。';

  @override
  String get shareEdgeMoneyHandlePatience => 'ビットコイン。取り扱いは気長に。';

  @override
  String get shareEdgeMoneyStackResponsibly => '積み立ては計画的に。';

  @override
  String get shareEdgeMoneyNoLecture => 'ビットコイン。講釈は抜きで。';

  @override
  String get shareEdgeMoneyTinySats => '少しのサトシ。大きな責任。';

  @override
  String get shareEdgeMoneySameDollars => 'デジタルでも、ドルはドル。';

  @override
  String get shareEdgeMoneyNoEnvelope => '現金。ポチ袋は省略。';

  @override
  String get shareEdgeMoneyNoExchange => 'ドル。空港の両替レートなし。';

  @override
  String get shareEdgePickScreenshot => '私の読み。スクショしといて。';

  @override
  String get shareEdgePickSaidFirst => '分類：私が先に言ったこと。';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side。ファイナルアンサー。';
  }

  @override
  String get shareEdgePickStrongOpinion => '助言じゃない。強めの意見。';

  @override
  String get shareEdgePickDidReading => '下調べはした。だいたい。';

  @override
  String get shareEdgePickToldYouSo => '『言ったでしょ』用に保存。';

  @override
  String get shareEdgePickConviction => '確信、似合ってるでしょ。';

  @override
  String get shareEdgePickNotFree => '意見はタダ。これは違う。';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$sideに$amount。本気。';
  }

  @override
  String get shareEdgePickLowDrama => 'ドラマは少なめ。確信は多め。';

  @override
  String get shareEdgePickInsufferable => '当たったら、しばらくうるさいよ。';

  @override
  String get shareEdgePickRevolutionary => '本命を選ぶ。革命的。';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chanceが同意。見る目あるね。';
  }

  @override
  String get shareEdgePickSafePick => '無難な選択。それでも選択。';

  @override
  String get shareEdgePickWithOdds => '多数派を選んだ。衝撃。';

  @override
  String get shareEdgePickOnPurpose => '少数派。あえてね。';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'わかってるのは$chanceだけ。それでいい。';
  }

  @override
  String get shareEdgePickLongShot => '可能性は低め。説明は短め。';

  @override
  String get shareEdgePickContrarian => '天邪鬼なだけ。迷子じゃない。';

  @override
  String get shareEdgeTopicDebates => '討論は雑音。確率は違う。';

  @override
  String get shareEdgeTopicCoach => '今日はみんな監督。';

  @override
  String get shareEdgeTopicVolatility => 'ボラティリティ込み。追加料金なし。';

  @override
  String get shareEdgeTopicMinutes => '議事録、全部読んだ。';

  @override
  String get shareEdgeMarketPickOrWatch => 'どちらかを選ぶか、見てるだけか。';

  @override
  String get shareEdgeMarketHasOdds => '意見はタダ。これは確率付き。';

  @override
  String get shareEdgeMarketUntilResolves => '結果が出るまでは、全員専門家。';

  @override
  String get shareEdgeMarketGroupChat => 'グループトークに確率を投下。';

  @override
  String get shareEdgeMarketHotTakes => '持論歓迎。確率付き。';

  @override
  String get shareEdgeMarketJustMarket => '助言じゃない。ただの市場。';

  @override
  String get shareEdgeMarketOddsMove => '確率は動く。問いは動かない。';

  @override
  String get shareEdgeMarketYourCall => 'あなた次第。圧はかけない。';

  @override
  String get shareEdgeMarketDiscuss => '議論どうぞ。冷静に。';

  @override
  String get shareEdgeMarketWhereLand => 'あなたはどっち？';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chanceが$sideと予想。どう思う？';
  }

  @override
  String get shareEdgeMarketHarder => 'はいか、いいえか。意外と難しい。';

  @override
  String get shareEdgeMarketTwoAnswers => '問いはひとつ。答えはふたつ。';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chanceは保証じゃない。';
  }

  @override
  String get shareEdgeMarketFeelings => '単純な質問。複雑な気持ち。';

  @override
  String get shareEdgeMarketLikely => '「ありそう」は確実じゃない。';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leaderがリード。決着はまだ。';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chanceは戴冠式じゃない。';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'チャートは$leader。歴史は「待て」。';
  }

  @override
  String get shareEdgeMarketAskTomorrow => '今日の先頭。明日また聞いて。';

  @override
  String get shareEdgeMarketCrowdedField => '候補は大勢。答えはひとつ。';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leaderが$chance。続報を待て。';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'リードは勝利じゃない。';

  @override
  String get shareEdgeMarketNotSureThing => '本命。でも確実じゃない。';

  @override
  String get shareEdgeMarketUpsets => '番狂わせは起きる。本命勝ちもある。';

  @override
  String get shareEdgeMarketGameDecides => '決めるのは試合。コメント欄じゃない。';

  @override
  String get shareEdgeMarketOddsDontPlay => '確率は試合に出ない。';

  @override
  String get shareEdgeMarketScoreboard => '今は口で。あとはスコアで。';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side。かかってこい。';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return '私は$side。覚悟しといて。';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side。口だけなら簡単。選んで。';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side。怖い？無理もない。';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side。もっと詳しいなら別だけど。';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return '私は$side。外れ役はあなたね。';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side。謝る気はない。';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return '私は$side。反対側はどうぞ。';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side。考えを変えさせてみて。';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side。確定の日に会おう。';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return '私は$side。根拠を持ってきて。';
  }

  @override
  String get shareEdgeStockJustChart => '助言じゃない。ただのチャート。';

  @override
  String get shareEdgeStockFeelings => 'チャートは空気を読まない。';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name。聞いたことあるかも。';
  }

  @override
  String get shareEdgeStockActNormal => '今日は上昇。平常運転で。';

  @override
  String shareEdgeStockJustChange(String change) {
    return '落ち着いて。たった$changeだから。';
  }

  @override
  String get shareEdgeStockIKnew => '知ってたとは言わない。でも知ってた。';

  @override
  String get shareEdgeStockTomorrow => '今日は上昇。明日のことは知らない。';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name、プラスがよく似合う。';
  }

  @override
  String get shareEdgeStockEgoSteady => 'チャートは上。テンションは平常。';

  @override
  String get shareEdgeStockDontClap => '拍手はいい。見るだけで。';

  @override
  String get shareEdgeStockDoubleDigits => '二桁上昇。許そう。';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return '$change上昇。ショート勢、生きてる？';
  }

  @override
  String get shareEdgeStockCalmAsEver => '下落の日。いつも通り冷静。';

  @override
  String shareEdgeStockZoomOut(String change) {
    return '$change下落。ズームアウトして。';
  }

  @override
  String get shareEdgeStockPanicOptional => '下落はつきもの。パニックは任意。';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return '$change下落。成長編に突入。';
  }

  @override
  String get shareEdgeStockPlotTwist => '押し目。どんでん返しじゃない。';

  @override
  String get shareEdgeStockStillHere => '今日は下落。まだここにいる。';

  @override
  String get shareEdgeStockAsIntended => 'ボラティリティは仕様です。';

  @override
  String get shareEdgeStockBadDay => 'どのチャートにも悪い日はある。';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return '$change下落。深呼吸。';
  }

  @override
  String get shareEdgeStockRiveting => '何も起きない。目が離せない。';

  @override
  String get shareEdgeStockBoringUnderrated => '横ばい。退屈は過小評価されてる。';

  @override
  String get shareEdgeStockSideways => '横ばいも方向のひとつ。';

  @override
  String get shareEdgeStockSuspicious => '今日はドラマなし。怪しい。';

  @override
  String get shareEdgeStockNap => 'チャートが昼寝中。';

  @override
  String get shareEdgeStockPaintDry => '静止画を鑑賞中。プロとして。';

  @override
  String get shareEdgeStockUnchanged => '変化なし。動揺なし。';

  @override
  String get shareEdgeStockShortUnbothered => 'ショート。動じない。';

  @override
  String get shareEdgeStockNotEverythingUp => '全部が上がるわけじゃない。';

  @override
  String get shareEdgeStockGravity => '重力も立派な戦略。';

  @override
  String get shareEdgeStockShortHype => '熱狂をショート。丁寧に。';

  @override
  String get shareEdgeStockShortContrarian => '逆張り。チャート付きで。';

  @override
  String get shareEdgeStockFlipSide => '誰かが逆側に立たないと。';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return '$change下落。計画どおり。';
  }

  @override
  String get shareEdgeStockICanWait => '今日は上昇。待つのは得意。';

  @override
  String get shareEdgeBragQuietlyGreen => '静かにプラス。';

  @override
  String get shareEdgeBragGreenSuits => 'プラス、似合うでしょ。';

  @override
  String get shareEdgeBragCopyMe => '説明してもいいけど、真似するでしょ。';

  @override
  String get shareEdgeBragHumbleWorking => '謙虚？努力中。';

  @override
  String get shareEdgeBragNotVibes => 'ノリじゃない、結果。';

  @override
  String get shareEdgeBragMildlyPleased => '驚きはない。ちょっと嬉しい。';

  @override
  String get shareEdgeBragNotAPromise => '過去の結果。約束じゃない。';

  @override
  String get shareEdgeBragBeforeItChanges => '変わる前にスクショ。';

  @override
  String get shareEdgeBragMainCharacter => '主人公オーラ。';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount。しばらく調子に乗る。';
  }

  @override
  String get shareEdgeBragBeingCalm => 'これでも落ち着いてる方。';

  @override
  String get shareEdgeBragAllegedly => '大きな数字。小さなエゴ。自称。';

  @override
  String get shareEdgeBragStillAWin => '小さな勝ち。それでも勝ち。';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount。ローマも一日じゃ無理。';
  }

  @override
  String get shareEdgeBragModest => '控えめ。私みたいに。';

  @override
  String get shareEdgeBragHumbled => '一時的に謙虚モード。';

  @override
  String get shareEdgeBragRedPhase => '赤字は一過性。';

  @override
  String shareEdgeBragLessons(String amount) {
    return '$amountの損。教訓付き。';
  }

  @override
  String get shareEdgeBragNotOut => '凹んでも、折れてない。';

  @override
  String get shareEdgeBragGrowth => '損失も投稿。成長。';

  @override
  String get shareEdgeBragHumbleEra => 'ただいま謙虚期。';

  @override
  String get shareEdgeBragOnTheChin => '甘んじて受けた。優雅に。';

  @override
  String get shareEdgeBragNotMyBest => '最高じゃない。最後でもない。';

  @override
  String get shareEdgeBragDignified => '赤字。でも品よく。';

  @override
  String get shareEdgeBragTuition => '損失は授業料。';

  @override
  String get shareEdgeBragNetCalm => '差し引きゼロ。心も平静。';

  @override
  String get shareEdgeBragBalanced => '横ばい。完璧なバランス。';

  @override
  String get shareEdgeBragDidntPanic => '勝たず、負けず、慌てず。';

  @override
  String get shareEdgeBragUndefeated => 'トントンは無敗。';

  @override
  String get shareEdgeBragWithStyle => '横ばい、スタイリッシュに。';

  @override
  String get shareEdgeBragSharedAnyway => '見どころなし。でも共有。';

  @override
  String get shareEdgeBragSteadyHands => 'フラットな線。ぶれない手。';

  @override
  String get shareEdgeBragBlinked => '市場はまばたき。私はしなかった。';

  @override
  String get shareEdgeBragEvenTemper => '平坦。私の性格みたいに。';

  @override
  String get shareEdgeBragNoDrama => 'ドラマゼロ。変化ゼロ。';

  @override
  String get bragEdgeWonToldPolitely => '言ったでしょ。丁寧に。';

  @override
  String get bragEdgeWonNormal => '正解。でも普通にしてる。';

  @override
  String get bragEdgeWonMyFavour => '私の勝ちで確定。';

  @override
  String get bragEdgeWonPaysSometimes => '正解は報われる。たまに。';

  @override
  String get bragEdgeWonAgreed => '市場も同意。ようやく。';

  @override
  String get bragEdgeWonMySide => '選んだ側が勝った。';

  @override
  String get bragEdgeWonThenPayout => '忍耐の先に、入金。';

  @override
  String get bragEdgeWonNoNotes => '言うことなし。';

  @override
  String get bragEdgeWonFutureSelf => '未来の自分へのスクショ。';

  @override
  String get bragEdgeWonEarlyThenRight => '早かった。そして正しかった。';

  @override
  String get bragEdgeWonCollecting => '静かに回収中。';

  @override
  String get bragEdgeWonNotSurprised => '驚いたふりもできる。しないけど。';

  @override
  String get receiptEdgeSentNoHold => '送金完了。保留音なし。';

  @override
  String get receiptEdgeSentBeforeBank => '銀行が開く前に完了。';

  @override
  String get receiptEdgeSentDrama => 'お金は動いた。ドラマは動かず。';

  @override
  String get receiptEdgeSentBusinessDays => '営業日じゃなく、秒。';

  @override
  String get receiptEdgeSentThankLater => '送金完了。お礼はあとで。';

  @override
  String get receiptEdgeSentEfficient => '気前よく、効率よく。';

  @override
  String get receiptEdgeSentOneTap => 'ワンタップ。書類なし。';

  @override
  String get receiptEdgeSentPaidUp => '払い終えた。前を向く。';

  @override
  String get receiptEdgeSentAdult => '精算済み。大人らしく。';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount、数秒で旅立った。';
  }

  @override
  String get receiptEdgeSentSaga => '送金に大長編はいらない。';

  @override
  String get receiptEdgeReceivedCasual => '入金。何でもないふり。';

  @override
  String get receiptEdgeReceivedNoted => '受領。確認。感謝。';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount増えた。動じない。';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'お礼のメッセより先に着金。';

  @override
  String get receiptEdgeReceivedMoodUp => 'お金イン。機嫌アップ。';

  @override
  String get receiptEdgeReceivedGrace => '優雅に受け取った。';

  @override
  String get receiptEdgeReceivedAskTwice => '二度言う必要もなかった。';

  @override
  String get receiptEdgeReceivedUnscheduled => '予定外の給料日。';

  @override
  String get receiptEdgeReceivedNoMiddle => '着金。間に銀行なし。';

  @override
  String get receiptEdgeReceivedCompliments => '褒め言葉と送金、受付中。';

  @override
  String get receiptEdgeIncomingAlmost => 'もうすぐ。張り付かないで。';

  @override
  String get receiptEdgeIncomingLoading => '読み込み中。落ち着いて。';

  @override
  String get receiptEdgeIncomingRefreshing => '向かってる。更新しても無駄。';

  @override
  String get receiptEdgeIncomingNotChecking => '向かってる。確認はしてない。';

  @override
  String get receiptEdgeIncomingPending => '保留中。いいものはだいたいそう。';

  @override
  String get receiptEdgeIncomingPatienceMode => '入金待ち。忍耐モードON。';

  @override
  String get receiptEdgeIncomingSnacks => '移動中。おやつは別売り。';

  @override
  String get receiptEdgeIncomingMinute => 'いいことには少し時間がかかる。';

  @override
  String get receiptEdgeIncomingMotion => 'お金、移動中。';

  @override
  String get receiptEdgeIncomingWatched => '見てると着かない。送金あるある。';

  @override
  String get receiptEdgeMovedFurniture => 'お金の模様替え。';

  @override
  String get receiptEdgeMovedDidntLose => '動かした。なくしてない。';

  @override
  String get receiptEdgeMovedPockets => '右のポケットから左へ。';

  @override
  String get receiptEdgeMovedRelocated => 'お金、引っ越し完了。';

  @override
  String get receiptEdgeMovedNewRoom => '持ち主は同じ。部屋が変わった。';

  @override
  String get receiptEdgeMovedHousekeeping => '家事、ただしお金の。';

  @override
  String get receiptEdgeMovedShuffle => '戦略的シャッフル。';

  @override
  String get receiptEdgeMovedGrownUp => '大人のお金の動かし方。';

  @override
  String get receiptEdgeMovedOrganised => '整理完了。一瞬だけ。';

  @override
  String get receiptEdgeMovedTidying => 'ちょっと片付け中。';

  @override
  String get receiptEdgeMovedAllocating => '配分中。とても冷静に。';

  @override
  String get receiptEdgeBoughtOverthink => '考えすぎなかった。';

  @override
  String get receiptEdgeBoughtPile => '山にまた追加。';

  @override
  String get receiptEdgeBoughtAccumulation => '静かな積み立て。';

  @override
  String get receiptEdgeBoughtToldNoOne => '誰にも言わなかった。今までは。';

  @override
  String get receiptEdgeBoughtNotTiming => 'タイミングは狙わない。買うだけ。';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount分の確信。';
  }

  @override
  String get receiptEdgeBoughtPatience => 'まず買う。あとは待つ。';

  @override
  String get receiptEdgeBoughtNoise => '購入。雑音は無視。';

  @override
  String get receiptEdgeBoughtBackToDay => '買った。日常に戻る。';

  @override
  String get receiptEdgeBoughtShoes => '靴を買う人もいる。';

  @override
  String get receiptEdgeSoldKeptCool => '少し売った。冷静に。';

  @override
  String get receiptEdgeSoldNoRegrets => '換金。後悔なし。今のところ。';

  @override
  String get receiptEdgeSoldDidntCheck => '売った。もう価格は見ない。';

  @override
  String get receiptEdgeSoldLiquidity => '流動性、確保。';

  @override
  String get receiptEdgeSoldLeftDrama => 'お金はもらった。ドラマは置いてきた。';

  @override
  String get receiptEdgeSoldSleeping => '売った。よく眠れる。';

  @override
  String get receiptEdgeSoldCashPosition => '現金もポジションのうち。';

  @override
  String get receiptEdgeSoldDeliberately => '現金へ。意図的に。';

  @override
  String get receiptEdgeSoldPressed => '売りボタン、押した。冷静に。';

  @override
  String get receiptEdgeSoldLittleCash => '現金が少しあっても困らない。';

  @override
  String get receiptEdgePredictedCommitted => '決めた。だいたい。';

  @override
  String get receiptEdgePredictedHardPart => '待つのがいちばん難しい。';

  @override
  String get receiptEdgePredictedSkin => '意見に、本気が乗った。';

  @override
  String get receiptEdgePredictedNails => '予想済み。手汗なし。';

  @override
  String get receiptEdgePredictedTookSide => 'どちらかを選んだ。平常心で。';

  @override
  String get receiptEdgePredictedJustMySide => '助言じゃない。私の予想。';

  @override
  String get receiptEdgePredictedResolution => '確定の日に会おう。';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$sideに$amount。以上。';
  }

  @override
  String get receiptEdgeUpInUpOut => '入る。上がる。出る。';

  @override
  String get receiptEdgeUpEgo => '利益は確定。エゴは置いてきた。';

  @override
  String get receiptEdgeUpWhileGreen => 'プラスのうちに退場。';

  @override
  String get receiptEdgeUpWhenToLeave => '引き際を知るのも技術。';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount。以上、撤収。';
  }

  @override
  String get receiptEdgeUpBooked => '利確した。';

  @override
  String get receiptEdgeUpNoEncore => 'プラスで退場。アンコールなし。';

  @override
  String get receiptEdgeUpGreed => '欲は戦略じゃない。';

  @override
  String get receiptEdgeUpDiscipline => 'プラスで撤退。珍しい自制心。';

  @override
  String get receiptEdgeUpWinIsWin => '勝ちは勝ち。';

  @override
  String get receiptEdgeDownDignity => '損切り。品格は保った。';

  @override
  String get receiptEdgeDownExits => '撤退も技術のうち。';

  @override
  String get receiptEdgeDownQuick => '間違えた。切り替えは早い。';

  @override
  String get receiptEdgeDownLessonKept => '早めに撤退。教訓は残した。';

  @override
  String get receiptEdgeDownStubborn => '意地を張るより、撤退。';

  @override
  String get receiptEdgeDownTookL => '負けを認めた。レシートは残す。';

  @override
  String get receiptEdgeDownNotMyDay => 'クローズ。今日はそういう日。';

  @override
  String get receiptEdgeDownZeroTears => 'マイナス退場。涙はゼロ。';

  @override
  String get receiptEdgeDownHalfSkill => '認めるのが技術の半分。';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount。授業料、納付済み。';
  }

  @override
  String get receiptEdgeFlatRoundTrip => '往復旅行。お土産なし。';

  @override
  String get receiptEdgeFlatWiser => '振り出しに戻った。少し賢く。';

  @override
  String get receiptEdgeFlatZeroStress => '差し引きゼロ。ストレスもゼロ。';

  @override
  String get receiptEdgeFlatNoHarm => '損なし。問題なし。';

  @override
  String get receiptEdgeFlatShrugged => '市場は肩をすくめた。私も。';

  @override
  String get receiptEdgeFlatStory => '最終結果：話のネタ。';

  @override
  String get receiptEdgeLostNextQuestion => '次の問題へ。';

  @override
  String get receiptEdgeLostRudely => '市場は反対した。しかも無礼に。';

  @override
  String get receiptEdgeLostHumour => 'ひとつ外した。ユーモアは残した。';

  @override
  String get receiptEdgeLostCompany => '外れた。でも仲間は多い。';

  @override
  String get receiptEdgeLostOnMe => '今回は私の読み違い。';

  @override
  String get receiptEdgeLostConfidence => '財布は軽く。自信はそのまま。';

  @override
  String get receiptEdgeLostWrongly => '予言した。外れたけど。';

  @override
  String get receiptEdgeLostGraceful => '上手に負けるのも実力。';

  @override
  String get receiptEdgeLostOddsWereOdds => '確率は確率だった。';

  @override
  String get receiptEdgeLostAlreadyMoved => '切り替え済み。もう次。';

  @override
  String get receiptEdgeLostUpLesson => '予想ひとつマイナス。教訓ひとつプラス。';

  @override
  String get receiptEdgePaidResolved => '確定。受領。';

  @override
  String get receiptEdgePaidNormal => '受け取り完了。普通にしてる。';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount、全額受け取り。';
  }

  @override
  String get receiptEdgePaidCourtesy => '正解のおかげで給料日。';

  @override
  String get receiptEdgeOpenedPulse => 'ポジション保有。脈拍は正常。';

  @override
  String get receiptEdgeOpenedCalmly => '冷静に入った。冷静に出る。';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return '$priceで参入。記録済み。';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing => '参入。毎分更新はしない。';

  @override
  String get receiptEdgeOpenedSized => '確信を、責任ある量で。';

  @override
  String get receiptEdgeOpenedJustMine => '助言じゃない。私のトレード。';

  @override
  String get receiptEdgeOpenedUnderstanding => 'チャートとは話がついてる。';

  @override
  String get receiptEdgeOpenedMyProblem => '私のエントリー。私の問題。';

  @override
  String get receiptEdgeOpenedEither => 'どっちに動いても大丈夫。';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$nameさん、私の予想は$titleで$outcome。逆を選ぶか、同じ側に乗るか。$amountは私のおごり：$url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return '私の予想は$titleで$outcome。逆を選ぶか、同じ側に乗るか。$amountは私のおごり：$url';
  }

  @override
  String get claimChallengeOtherSide => '逆の側を選ぶ';

  @override
  String get claimChallengeSameSide => '友達と同じ側';

  @override
  String claimChallengeFriendOn(String outcome) {
    return '友達の予想は$outcome';
  }

  @override
  String get activityLatest => 'Latest';

  @override
  String get activityEarlier => 'Earlier';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader leads · $chance';
  }

  @override
  String get predictAboveTarget => 'above target';

  @override
  String get predictBelowTarget => 'below target';

  @override
  String get sendAPrediction => '予測を送る';

  @override
  String get sendAnInvestment => '投資を送る';

  @override
  String get sendAPredictionSub => 'あなたが選んだ予測が届きます';

  @override
  String get sendAnInvestmentSub => 'あなたが選んだ投資が届きます';

  @override
  String get sendPickOutcomeSub => '相手に送る結果を選んでください';

  @override
  String get sendPickAmountSub => 'いくら送りますか？';

  @override
  String get sendToAFriendLabel => '友達へ';

  @override
  String get sendPickRowSub => '投資も可。マーケットを検索してサイドを選択';

  @override
  String get chartSheetChartType => 'チャートの種類';

  @override
  String get chartGroupTrend => 'トレンド';

  @override
  String get chartGroupMomentum => 'モメンタム';

  @override
  String get chartGroupVolatility => 'ボラティリティ';

  @override
  String get chartGroupDisplay => '表示';

  @override
  String get chartLogScaleNote => '同じ変動率が同じ高さに';

  @override
  String get chartYourTrades => 'あなたの取引';

  @override
  String get chartYourTradesNote => 'この市場での売買';

  @override
  String get chartIndSmaNote => '長期トレンド、転換が遅い';

  @override
  String get chartIndStNote => 'トレンドと共に反転するトレーリングストップ';

  @override
  String get chartIndSrsiNote => '買われ過ぎ・売られ過ぎの素早い振れ';

  @override
  String get chartIndAtrNote => '1本あたりの平均的な値幅';

  @override
  String get chartIndIchimokuNote => 'トレンドと水準を1つの雲で';

  @override
  String get chartIndPivotNote => '前日の値幅から出す今日の水準';

  @override
  String get chartIndAdxNote => 'トレンドの強さ';

  @override
  String get chartIndObvNote => '出来高が値動きを裏付けているか';

  @override
  String get chartIndVp => '出来高プロファイル';

  @override
  String get chartIndVpNote => '最も多く取引された価格帯';

  @override
  String chartPriceLimit(String name) {
    return '$nameをオフにしました：価格上に表示できるのは4つまでです';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$nameの設定';
  }

  @override
  String get chartParamLength => '期間';

  @override
  String get chartParamFast => '短期';

  @override
  String get chartParamSlow => '長期';

  @override
  String get chartParamSignal => 'シグナル';

  @override
  String get chartParamMultiplier => '乗数';

  @override
  String get chartParamRsiLength => 'RSIの期間';

  @override
  String get chartParamStochLength => 'ストキャスティクスの期間';

  @override
  String get chartParamSmoothK => '%Kの平滑化';

  @override
  String get chartParamSmoothD => '%Dの平滑化';

  @override
  String get chartParamRows => '行数';

  @override
  String get chartParamSmoothing => '平滑化';

  @override
  String get chartParamConversion => '転換線';

  @override
  String get chartParamBase => '基準線';

  @override
  String get chartParamSpanB => '先行スパンB';

  @override
  String get chartParamDisplacement => '遅行本数';

  @override
  String get polyPeriodMatch => '試合全体';

  @override
  String get polyPeriodFullGame => '試合全体';

  @override
  String polyPeriodGame(int number) {
    return '第$numberゲーム';
  }

  @override
  String polyPeriodMap(int number) {
    return '第$numberマップ';
  }

  @override
  String polyPeriodSet(int number) {
    return '第$numberセット';
  }

  @override
  String get polyPeriodFirstHalf => '前半';

  @override
  String get polyPeriodSecondHalf => '後半';

  @override
  String polyPeriodQuarter(int number) {
    return '第${number}Q';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '第$numberピリオド';
  }

  @override
  String get polyPeriodFirstFive => '5回まで';

  @override
  String get polyPeriodFirstInning => '1回';

  @override
  String get polyLineSetHandicap => 'セットハンディキャップ';

  @override
  String get polyLineTotalGames => '合計ゲーム数';

  @override
  String get polyLineTotalSets => '合計セット数';

  @override
  String get polyLineTotalKills => '合計キル数';

  @override
  String get polyLineTotalRounds => '合計ラウンド数';

  @override
  String get polyLineDuration => '試合時間';

  @override
  String get polyLineTeamTotals => 'チーム合計';

  @override
  String get polyLinePlayers => '選手';

  @override
  String polyLinesNotTrading(int count) {
    return 'まだ取引なし · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return '確定済み · $count';
  }

  @override
  String get polySideOver => 'オーバー';

  @override
  String get polySideUnder => 'アンダー';

  @override
  String get sendPickCardSub => 'マーケット、サイド、金額を選びます';

  @override
  String get sendPredictionCta => '予測を送る';

  @override
  String get sendInvestmentCta => '投資を送る';

  @override
  String get sendPickYourFriend => '友だち';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$whoに$amount：$market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side（$chance）';
  }

  @override
  String get sendPickHowItWorks => '受け取って、ワンタップで発注できます';

  @override
  String get shareCardPredictionForYou => 'あなたへの予測';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$nameさんへの予測';
  }

  @override
  String get slipShareEnterAmount => '送る金額を入力してください';

  @override
  String slipShareMinimum(String amount) {
    return '$amount以上を入力してください';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return '$outcomeは「はい」だけ送れます。「はい」に切り替えて送ってください。';
  }

  @override
  String get sendPickMarketHow => 'マーケットを探し、サイドと金額を選んでSalをタップすると送れます';

  @override
  String slipSendCta(String amount, String side) {
    return '$amountを送る · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return '$outcomeは「はい」だけ送れます';
  }

  @override
  String get sendPickChipFriend => '友だちに送る';

  @override
  String get sendPickSearchHint => '予測と投資を検索';

  @override
  String get sendPickSheetTitle => 'ギフトを選ぶ';

  @override
  String sendPickSheetTitleNamed(String name) {
    return '$nameさんへのギフトを選ぶ';
  }

  @override
  String sendPickChipForNamed(String name) {
    return '$nameさんへ';
  }

  @override
  String sendPickTradeSide(String side) {
    return '$sideを送る';
  }

  @override
  String get sendPickBarPickOutcome => '結果を選んでください';

  @override
  String sendPickBarBuyingFor(String name) {
    return '$nameさんのために購入します';
  }

  @override
  String get sendPickBarBuyingForFriend => '友だちのために購入します';

  @override
  String get inviteCardCaps => '招待が届きました';

  @override
  String inviteCardDiscount(String discount) {
    return '$discountオフ';
  }

  @override
  String get inviteCardFees => 'Kuteの手数料';

  @override
  String get inviteCardJoin => 'Kuteで一緒に';

  @override
  String get inviteCardUseCode => '登録時に私のコードを使ってね';

  @override
  String get shareEdgeInviteWelcome => '連れてきてあげた。どういたしまして。';

  @override
  String get shareEdgeInviteGroupChat => 'グループチャットに必要だったやつ。';

  @override
  String get shareEdgeInviteSurprised => '紹介されました。驚いたふりをどうぞ。';

  @override
  String get shareEdgeInviteTwice => '二度も言わせないで。';

  @override
  String get shareEdgeInviteChainLetter => 'チェーンメールじゃない。もう少しまし。';

  @override
  String get shareEdgeInviteCut => '私には分け前、君には割引。みんな平和。';

  @override
  String get shareEdgeInviteFees => '手数料は低く。意見の数はそのまま。';

  @override
  String get shareEdgeInviteDog => '割引は本物。犬は動じない。';

  @override
  String get balanceGoalShareMyLevel => 'レベルをシェア';

  @override
  String get goalCardCaps => 'マイレベル';

  @override
  String get shareEdgeGoalNotFlex => '自慢じゃない。ただのレベル。';

  @override
  String get shareEdgeGoalUnimpressed => 'Salが確認。まだ感心してない。';

  @override
  String get shareEdgeGoalNoRush => '一歩ずつ。急がない。';

  @override
  String get shareEdgeGoalNobodyAsked => '誰も聞いてない。でもシェアする。';

  @override
  String get shareEdgeGoalSaysNothing => 'Salは「大したことない」と言う。いつも言う。';

  @override
  String get shareEdgeGoalOnPurpose => 'ゆっくり登る。わざと。';

  @override
  String get shareEdgeGoalNoTrophy => 'トロフィーなし。犬とレベルだけ。';

  @override
  String get shareEdgeGoalYourTurn => '次は君の番。Salは待ってる。';

  @override
  String get receiveArrivesAsBitcoin => 'ビットコインで届きます';

  @override
  String get sendEmailNoLightning => 'メール（Lightningアドレスなし）';

  @override
  String get barNeedLightningAddress => 'Lightningアドレスなし';

  @override
  String get orderNoticePlacingPrediction => '予測を注文しています';

  @override
  String get orderNoticePlacingOrder => '注文を出しています';

  @override
  String get orderNoticeWaitingMoney => 'お金の到着を待っています';

  @override
  String get orderNoticeConverting => 'ドルを変換しています';

  @override
  String get orderNoticeSettingUp => 'アカウントを設定しています';

  @override
  String get orderNoticeSending => '注文を送信しています';

  @override
  String get orderNoticeConfirming => 'プラットフォームと確認しています';

  @override
  String get orderNoticePredictionPlaced => '予測を注文しました';

  @override
  String get orderNoticeOrderPlaced => '注文しました';

  @override
  String get orderNoticePredictionNotPlaced => '予測は注文されませんでした';

  @override
  String get orderNoticeOrderNotPlaced => '注文は出されませんでした';

  @override
  String get orderNoticeNotConfirmed => 'まだ確認されていません';

  @override
  String get orderNoticeOpenToSee => 'Kuteを開いて何が起きたか確認してください。';

  @override
  String get orderNoticeProgressChannel => '処理中の注文';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Kuteがバックグラウンドにある間の予測や注文の進行状況。';

  @override
  String get orderNoticeResultChannel => '注文の結果';

  @override
  String get orderNoticeResultChannelDescription =>
      'Kuteがバックグラウンドにある間に出した予測や注文が通ったかどうか。';

  @override
  String get predictionsInstant => 'インスタント';

  @override
  String get categoryInstantLengths => '5分 · 15分 · 1時間 · 4時間';

  @override
  String get categoryFiveMinuteMarkets => '5分マーケット';

  @override
  String predictRoundNow(String time) {
    return '今 · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'まだ価格なし';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · 獲得 $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset 上昇か下落か · $length';
  }

  @override
  String get standingPlacingPrediction => '予測を発注しています';

  @override
  String get standingPlacingOrder => '注文を発注しています';

  @override
  String get standingPlacingInvestment => '投資を発注しています';

  @override
  String get standingPredictionPlaced => '予測を発注しました';

  @override
  String get standingOrderPlaced => '注文を発注しました';

  @override
  String get standingPredictionFailed => '予測は発注されませんでした。資金は予測に残っており、利用できます。';

  @override
  String get standingOrderFailed => '注文は発注されませんでした。資金は投資に残っており、利用できます。';

  @override
  String get standingPredictionCancelled => 'キャンセルしました。資金は予測に残り、利用できます。';

  @override
  String get standingOrderCancelled => 'キャンセルしました。資金は投資に残り、利用できます。';

  @override
  String standingPriceMoved(String price) {
    return '価格が$priceに変わりました。タップすると新しい価格で発注します。';
  }

  @override
  String get standingStagePlacing => '発注中';

  @override
  String get standingStageApproval => '承認が必要です';

  @override
  String get activityDollarsYield => 'ドルの利回り';

  @override
  String chartHintPointOf(int current, int total) {
    return '$total点中$current点目：チャートをタップしてください。';
  }

  @override
  String get chartHintFinishShape => '終了するには最後の点をもう一度タップしてください。';

  @override
  String get chartToolGroupChannels => 'チャネル';

  @override
  String get chartToolGroupFibonacci => 'フィボナッチ';

  @override
  String get chartToolGroupPositionsMeasure => 'ポジションと計測';

  @override
  String chartToolGroupShowAll(String group) {
    return 'すべてのツール：$group';
  }

  @override
  String get chartLineWidth => '線の太さ';

  @override
  String get chartFillOpacity => '塗りつぶし';

  @override
  String get chartDrawingLabels => 'ラベル';

  @override
  String get chartTextSize => '文字サイズ';

  @override
  String get chartFibLevels => 'レベル';

  @override
  String chartPositionTarget(String price, String change) {
    return '目標 $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'ストップ $price  $change';
  }

  @override
  String chartPositionLong(String price, String ratio) {
    return 'ロング $price · R/R $ratio';
  }

  @override
  String chartPositionShort(String price, String ratio) {
    return 'ショート $price · R/R $ratio';
  }

  @override
  String chartRangeBars(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => '利確注文は出されませんでした。';

  @override
  String get hlAdvSlNotPlaced => '損切り注文は出されませんでした。';

  @override
  String get hlAdvTpSlNotPlaced => '利確注文と損切り注文は出されませんでした。';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return '$total件中$placed件の注文のみ出されました。';
  }

  @override
  String get hlAdvPartlyFilled => '注文の一部が約定';

  @override
  String get hlAdvStillOpen => '未約定';

  @override
  String get hlAdvRestStillOpen => '残りの注文はまだ未約定です。';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP注文は$amount以上が必要です。';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'TWAP注文は$minutes分間実行されます。';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'スケール注文は$min〜$max件です。';
  }

  @override
  String get hlAdvScaleSamePrice => '開始価格と終了価格は異なる必要があります。';

  @override
  String get hlAdvScaleBelowPrice => '両方の価格を現在価格より下にしてください。';

  @override
  String get hlAdvScaleAbovePrice => '両方の価格を現在価格より上にしてください。';

  @override
  String get hlAdvSlPastLiquidation =>
      'この損切りは推定清算価格を超えているため、先にポジションが清算される可能性があります。';

  @override
  String get hlAdvTrailingNotApproved =>
      '注文は約定しましたが、承認されなかったためトレーリングストップは出されませんでした。';

  @override
  String get getAppBannerTitle => 'Kuteアプリを入手';

  @override
  String get getAppBannerSubtitle => 'iPhoneとAndroidで利用できます';

  @override
  String get chartPriceScale => '価格スケール';

  @override
  String get shareOpenInBrowserSafari =>
      'このページは別のアプリ内で開いています。Face IDを使いウォレットを保つには、Safariで開いてください。';

  @override
  String get shareOpenInBrowserChrome =>
      'このページは別のアプリ内で開いています。パスキーを使いウォレットを保つには、Chromeで開いてください。';

  @override
  String get shareOpenInAppBody => 'Kuteアプリをお持ちですか？アプリで開きましょう。';

  @override
  String get shareOpenInApp => 'アプリで開く';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Ledgerで決済しても、このポジションのストップ注文とテイクプロフィット注文は取り消されません。取り消しには毎回Ledgerが必要です。新しいポジションを決済しないよう、注文画面で取り消してください。';

  @override
  String get maxChoiceDollars => 'ドル';

  @override
  String get maxChoiceWallet => 'ドルとビットコイン';

  @override
  String get maxChoiceWalletNote => 'この注文のために、ビットコインはドルに交換されます。';

  @override
  String get passkeyFoundTitleOne => 'ウォレットが見つかりました';

  @override
  String get passkeyFoundTitleMany => '複数のウォレットが見つかりました';

  @override
  String passkeyFoundBodyOne(String method) {
    return '$methodで保存されています。復元するか、新しいウォレットを作成してください。';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return '$methodで保存されています。いずれかを復元するか、新しいウォレットを作成してください。';
  }

  @override
  String get passkeyFoundRestore => '復元';

  @override
  String get passkeyFoundCreateNew => '新しいウォレットを作成';

  @override
  String get passkeyFoundFindOlder => '以前のウォレットを探す';

  @override
  String get passkeyFoundFindNewer => '新しいウォレットを探す';

  @override
  String get passkeyReadyTitle => 'ウォレットを作成';

  @override
  String passkeyReadyBody(String method) {
    return '$methodの準備ができました。これでウォレットを作成しますか？';
  }

  @override
  String get orderWaiting => '待機中';

  @override
  String positionCardStopChip(String price) {
    return 'ストップ $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return '利益確定 $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return '$outcomeを購入 · $price以下';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return '$outcomeを売却 · $price以上';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return '現在 $now · $priceで約定';
  }

  @override
  String waitingFillsAt(String price) {
    return '$priceで約定';
  }

  @override
  String waitingBuyAt(String price) {
    return '$priceで買い';
  }

  @override
  String waitingSellAt(String price) {
    return '$priceで売り';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return '現在 $now · 指定価格より$percent上';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return '現在 $now · 指定価格より$percent下';
  }

  @override
  String waitingNowAtPrice(String now) {
    return '現在 $now · 指定価格と同じ';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent%経過';
  }

  @override
  String get orderScreenYourPrice => '指定価格';

  @override
  String get orderScreenNow => '現在';

  @override
  String orderScreenAbove(String percent) {
    return '$percent上';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent下';
  }

  @override
  String get orderScreenFilledSoFar => 'これまでの約定';

  @override
  String get orderScreenChangePrice => '価格を変更';

  @override
  String get orderScreenChangePriceSub => 'チャート上の価格ラインをドラッグ';

  @override
  String get orderScreenCancel => '注文をキャンセル';

  @override
  String get orderScreenEnded => '待機中ではありません';

  @override
  String get webMovedTitle => 'Kute Moneyは移転しました';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Moneyは$addressに移りました。そちらで$methodを使ってログインしてください。';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Moneyは$addressに移りました。12個の単語を書き留めてから、そちらでその単語を使ってログインしてください。';
  }

  @override
  String webMovedOpen(String address) {
    return '$addressを開く';
  }
}
