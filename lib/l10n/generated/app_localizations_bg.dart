// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Твоите $amount са в Инвестиране. Формулярът отново е за обикновена поръчка 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Твоите $amount са в Долари. Формулярът отново е за обикновена поръчка 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Поръчката ви от Разширени все още е на път. Нова поръчка може да се направи, когато приключи.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Не е направена поръчка. Парите са във вашия инвестиционен баланс.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Тази поръчка не е само за намаляване, затова не може да се мести, докато позицията ви тук използва ливъридж или общ баланс. Откажете я и направете поръчка само за намаляване.';

  @override
  String get slipLiqDependsOnShared =>
      'Зависи от другите позиции, които делят този баланс';

  @override
  String get slipLiqNoteTiers =>
      'Големите позиции се ликвидират по-рано (маржин нивата на платформата).';

  @override
  String get hlExpoReductionNoBracket =>
      'Поръчка, която намалява тази позиция, се изпраща само за намаляване, затова не може да има take profit или stop loss. Премахнете ги, за да я направите.';

  @override
  String get hlLeverageNotAvailable => 'Ливъриджът не е достъпен в момента.';

  @override
  String get hlExpoAboveOffer =>
      'Тази позиция използва повече ливъридж, отколкото се предлага тук, затова можете само да я намалите или затворите.';

  @override
  String get hlExpoCloseFirst =>
      'Тази позиция използва ливъридж или общ баланс. Затворете я, преди да отворите обратната страна.';

  @override
  String get hlLeverageSettingGone =>
      'Позицията или поръчките, за които е изчислена тази поръчка, вече ги няма. Прегледайте поръчката отново.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Позицията ви на този пазар използва $setting. Увеличаването ѝ става от Разширени.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Отворените ви поръчки на този пазар използват $setting. Нови поръчки тук се правят от Разширени.';
  }

  @override
  String get slipLiqNotEstimated => 'Без оценка';

  @override
  String get hlExpoCrossPosition =>
      'Тази позиция използва общ баланс, затова тук можете само да я намалите или затворите.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Този пазар позволява ливъридж до $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Общият баланс не е достъпен за тази поръчка.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Позицията ви на този пазар използва $setting. Поръчка тук трябва да използва същото.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Отворените ви поръчки на този пазар използват $setting. Поръчка тук трябва да използва същото.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Не успяхме да проверим ливъриджа на този пазар. Опитайте отново след малко.';

  @override
  String get hlLeverageSettingChecking =>
      'Проверка на ливъриджа на този пазар.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'При $leverage× движение от около $pct% срещу вас губи цялата сума.';
  }

  @override
  String get hlLeverageSharedLine =>
      'С общ баланс загуба по тази позиция може да вземе и останалите ви пари в Инвестиции, не само тази сума.';

  @override
  String get hlLeverageLockedPosition =>
      'Зададено от отворената ви позиция на този пазар.';

  @override
  String get hlLeverageLockedOrders =>
      'Зададено от отворените ви поръчки на този пазар.';

  @override
  String get hlExpoLeveragedPosition =>
      'Тази позиция използва ливъридж, затова тук можете само да я намалите или затворите.';

  @override
  String get webBiometricOfferBody =>
      'Следващия път отворете Kute, без да въвеждате ПИН. Вашият ПИН продължава да работи.';

  @override
  String get webBiometricOfferFailed =>
      'Не можа да се включи в този браузър. Вашият ПИН все още отваря Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Отваряйте Kute с $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Използвайте същия $method като за портфейла вместо ПИН. Не се създава нов ключ за достъп.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Да се запази ли ключ за достъп за този браузър?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Ако включите това, в мениджъра на пароли ще се запази ключ за достъп за този браузър. Той отваря Kute само тук, а ПИН кодът ви продължава да работи.';

  @override
  String get hlExpoNothingToReduce =>
      'Тук няма позиция, която тази поръчка да намали.';

  @override
  String get hlRejectNoAccount =>
      'Все още няма пари за търговия. Добавете пари, преди да подадете тази поръчка.';

  @override
  String get hlExpoPositionUnknown =>
      'Не успяхме да проверим позицията ви на този пазар. Опитайте отново след малко.';

  @override
  String get hlProtectStopBelowPrice =>
      'Задайте стоп лоса под текущата цена, иначе той веднага затваря позицията.';

  @override
  String get hlProtectStopAbovePrice =>
      'Задайте стоп лоса над текущата цена, иначе той веднага затваря позицията.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Задайте тейк профита над текущата цена, иначе той веднага затваря позицията.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Задайте тейк профита под текущата цена, иначе той веднага затваря позицията.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Задайте лимитната цена равна на или под цената на задействане.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Задайте лимитната цена равна на или над цената на задействане.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Този стоп е отвъд ликвидационната цена: позицията би била ликвидирана, преди той да се задейства.';

  @override
  String get hlProtectLimitFillsNow =>
      'Тази цена е отвъд пазарната: изпълнява се веднага, с по-високата такса за тейкър.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Затварянето на цялата позиция отменя и нейните стоп и тейк профит поръчки ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Отменени защитни поръчки';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Все още отворени защитни поръчки';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Стоп и тейк профит поръчките ѝ не можаха да бъдат отменени. Отменете ги в Поръчки, за да не затворят нова позиция.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Новият стоп лос е пуснат, но старият не можа да бъде отменен. Отменете го в Поръчки.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Тази позиция вече има стоп лос при $price. При замяна старият се отменя едва след като новият е пуснат.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Тази позиция вече има стоп лосове: $count. При замяна старите се отменят едва след като новият е пуснат.';
  }

  @override
  String get hlProtectReplaceStop => 'Замени';

  @override
  String get hlProtectAddStop => 'Добави още един';

  @override
  String get hlProtectCancelAllTitle => 'Да се отменят ли всички поръчки?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Така отменяте всички отворени поръчки ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Така отменяте всички отворени поръчки ($count), включително защитаващи позиция: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Вашите поръчки в Predictions също се отменят.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Остават $left от $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Изпълнени $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Последният ви трейлинг стоп на този пазар още не е потвърден. Проверете отворените си поръчки. Втора поръчка не е изпратена.';

  @override
  String hlProtectStopAt(String price) {
    return 'Стоп при $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Да се отмени ли тази поръчка?';

  @override
  String get totalBalance => 'Общ баланс';

  @override
  String get or => 'или';

  @override
  String get recoverAccount => 'Възстанови акаунт';

  @override
  String get recoverPickWalletOne => 'Да възстановим ли този портфейл?';

  @override
  String get recoverPickWalletMany => 'Избери портфейл за възстановяване';

  @override
  String get setPin => 'Задай PIN';

  @override
  String get unlock => 'Отключи';

  @override
  String get exchange => 'Обмен';

  @override
  String get pay => 'Плати';

  @override
  String get home => 'Начало';

  @override
  String get analytics => 'Анализи';

  @override
  String get currency => 'Валута';

  @override
  String get language => 'Език';

  @override
  String get bitcoinUnit => 'Единица за Bitcoin';

  @override
  String get deleteWallet => 'Изтрий портфейла';

  @override
  String get receiving => 'Получаване';

  @override
  String get sending => 'Изпращане';

  @override
  String get portuguese => 'Португалски';

  @override
  String get english => 'Английски';

  @override
  String get assets => 'Активи';

  @override
  String get comingSoon => 'Очаквайте скоро';

  @override
  String get swap => 'Размяна';

  @override
  String get receive => 'Получи';

  @override
  String get fastest => 'Най-бързо';

  @override
  String get paste => 'Постави';

  @override
  String get flash => 'Светкавица';

  @override
  String get sent => 'Изпратено';

  @override
  String get received => 'Получено';

  @override
  String get fee => 'Такса';

  @override
  String get allTransactions => 'Всички транзакции';

  @override
  String get confirm => 'Потвърди';

  @override
  String get cancel => 'Отказ';

  @override
  String get yes => 'Да';

  @override
  String get outgoing => 'Изходящи';

  @override
  String get incoming => 'Входящи';

  @override
  String get multiple => 'Няколко';

  @override
  String get amount => 'Сума';

  @override
  String get type => 'Тип';

  @override
  String get invoice => 'Фактура';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Удостовери се, за да отвориш приложението';

  @override
  String get invalidAddress => 'Невалиден адрес';

  @override
  String get transactionSent => 'Транзакцията е изпратена';

  @override
  String get transactionReceived => 'Транзакцията е получена';

  @override
  String get unconfirmed => 'Непотвърдена';

  @override
  String get confirmed => 'Потвърдена';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get burn => 'Изгаряне';

  @override
  String get settings => 'Настройки';

  @override
  String get swaps => 'Размени';

  @override
  String get orderId => 'ID на поръчка';

  @override
  String get receivedAt => 'Получено на';

  @override
  String get sendTransaction => 'Изпрати транзакция';

  @override
  String get status => 'Статус';

  @override
  String get confirmations => 'Потвърждения';

  @override
  String get needed => 'Нужни';

  @override
  String get processing => 'Обработва се';

  @override
  String get done => 'Готово';

  @override
  String get error => 'Грешка';

  @override
  String get details => 'Детайли';

  @override
  String get days => 'Дни';

  @override
  String get weeks => 'Седмици';

  @override
  String get amountIsTooSmall => 'Сумата е твърде малка';

  @override
  String get deleted => 'Изтрито';

  @override
  String get delete => 'Изтрий';

  @override
  String get claimed => 'Получено';

  @override
  String get claim => 'Вземи';

  @override
  String get currentBalance => 'Текущ баланс';

  @override
  String get addressCopiedToClipboard => 'Адресът е копиран';

  @override
  String get refund => 'Възстановяване';

  @override
  String get custom => 'Персонализирано';

  @override
  String get spending => 'Разходи';

  @override
  String get income => 'Приходи';

  @override
  String get words => 'думи';

  @override
  String get word => 'Дума';

  @override
  String get backupWallet => 'Архивирай портфейла';

  @override
  String get verify => 'Провери';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Грешен избор. Опитай отново.';

  @override
  String get balance => 'Баланс';

  @override
  String get today => ' днес';

  @override
  String get skip => 'Пропусни';

  @override
  String get send => 'Изпрати';

  @override
  String get change => 'ресто';

  @override
  String get services => 'Услуги';

  @override
  String get wallets => 'Портфейли';

  @override
  String get security => 'Сигурност';

  @override
  String get logout => 'Изход';

  @override
  String get networkFee => 'Мрежова такса';

  @override
  String get failed => 'Неуспешно';

  @override
  String get retry => 'Опитай пак';

  @override
  String get createWallet => 'Създай портфейл';

  @override
  String get dashboards => 'Табла';

  @override
  String get charts => 'Графики';

  @override
  String get history => 'история';

  @override
  String get transactionDetails => 'Детайли за транзакцията';

  @override
  String get date => 'Дата';

  @override
  String get pending => 'Изчакваща';

  @override
  String get origin => 'Източник';

  @override
  String get name => 'Име';

  @override
  String get completed => 'Завършена';

  @override
  String get instant => 'Моментално';

  @override
  String get openSupportChat => 'Отвори чат с поддръжката';

  @override
  String get paymentId => 'ID на плащане';

  @override
  String get welcome => 'Добре дошли,';

  @override
  String get dailyLimit => 'Дневен лимит';

  @override
  String get recover => 'Възстанови';

  @override
  String get affiliate => 'Партньор';

  @override
  String get share => 'Сподели';

  @override
  String get copy => 'Копирай';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Регистриран:';

  @override
  String get submit => 'Изпрати';

  @override
  String get affiliateCode => 'Партньорски код';

  @override
  String get close => 'Затвори';

  @override
  String get insufficientFunds => 'Недостатъчни средства';

  @override
  String get waiting => 'Изчакване';

  @override
  String get amounts => 'Суми';

  @override
  String get fees => 'Такси';

  @override
  String get awaitingPayment => 'Очаква се плащане';

  @override
  String get about => 'Относно ';

  @override
  String get paymentReceived => 'Плащането е получено';

  @override
  String get totalFees => 'Общо такси';

  @override
  String get confirmPin => 'Потвърди PIN';

  @override
  String get pinsDoNotMatch => 'PIN кодовете не съвпадат';

  @override
  String get attemptsRemaining => 'оставащи опита';

  @override
  String get support => 'Поддръжка';

  @override
  String get price => 'Цена: ';

  @override
  String get register => 'Регистрация';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Потребителско име';

  @override
  String get payments => 'плащания';

  @override
  String get migrate => 'Мигрирай';

  @override
  String get invalidInput => 'Невалидни данни';

  @override
  String get warning => 'Внимание';

  @override
  String get information => 'Информация';

  @override
  String get fromAsset => 'От актив';

  @override
  String get toAsset => 'Към актив';

  @override
  String get providerFee => 'Такса на доставчика';

  @override
  String get networkFee2 => 'Мрежова такса';

  @override
  String get minAmount => 'Мин. сума';

  @override
  String get price2 => 'Цена';

  @override
  String get feeRate => 'Ниво на таксата';

  @override
  String get loading => 'Зареждане...';

  @override
  String get buy => 'Купи';

  @override
  String get sell => 'Продай';

  @override
  String get deposit => 'Депозит';

  @override
  String get serviceFee => 'Такса за услуга';

  @override
  String get store => 'Магазин';

  @override
  String get paymentStatus => 'Статус на плащането';

  @override
  String get paid => 'Платено';

  @override
  String get asset => 'Актив';

  @override
  String get recipient => 'Получател';

  @override
  String get confirmation => 'Потвърждение';

  @override
  String get transactionId => 'ID на транзакция';

  @override
  String get copied => 'Копирано';

  @override
  String get blocks => 'блока';

  @override
  String get purchase => 'Покупка';

  @override
  String get purchaseBitcoin => 'Купи Bitcoin';

  @override
  String get next => 'Напред';

  @override
  String get accounts => 'Акаунти';

  @override
  String get searchAction => 'Търси';

  @override
  String get all => 'ВСИЧКИ';

  @override
  String get confirmTransaction => 'Потвърди транзакцията';

  @override
  String get syncing => 'Синхронизиране';

  @override
  String get online => 'Онлайн';

  @override
  String get offline => 'Офлайн';

  @override
  String get transactions => 'Транзакции';

  @override
  String get optional => '(По избор)';

  @override
  String get recipientAddress => 'Адрес на получателя';

  @override
  String get variation => 'Промяна';

  @override
  String get chatWithSupport => 'Чат с поддръжката';

  @override
  String get id => 'ID';

  @override
  String get from => 'От';

  @override
  String get to => 'До';

  @override
  String get paymentMethod => 'Метод на плащане';

  @override
  String get provider => 'Доставчик';

  @override
  String get sync => 'Синхронизирай';

  @override
  String get min => 'Мин.';

  @override
  String get max => 'Макс.';

  @override
  String get amountUseMaximum => 'Използвай максимума';

  @override
  String get serviceFee2 => 'Такса за услуга';

  @override
  String get backupCompleted => 'Архивирането е завършено';

  @override
  String get waitingForDeposit => 'Изчакване на депозит';

  @override
  String get refundInProgress => 'Възстановяването е в процес';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Изтича на';

  @override
  String get coin => 'Монета';

  @override
  String get network => 'Мрежа';

  @override
  String get address => 'Адрес';

  @override
  String get memo => 'Бележка';

  @override
  String get networkFeeUsd => 'Мрежова такса в USD';

  @override
  String get save => 'Запази';

  @override
  String get copiedToClipboard => 'Копирано';

  @override
  String get expired => 'Изтекло';

  @override
  String get receiveAddress => 'Адрес за получаване';

  @override
  String get mandatory => '(Задължително)';

  @override
  String get refreshing => 'Опресняване';

  @override
  String get release => 'Освободи';

  @override
  String get insufficientBalance => 'Недостатъчен баланс';

  @override
  String get welcomeBack => 'Добре дошли отново';

  @override
  String get forgotPin2 => 'Забравен PIN?';

  @override
  String get biometricUnlock => 'Биометрично отключване';

  @override
  String get createAPin => 'Създай PIN';

  @override
  String get confirmYourPin => 'Потвърди своя PIN';

  @override
  String get depositAddress => 'Адрес за депозит';

  @override
  String get rate => 'Курс';

  @override
  String get marketData => 'Пазарни данни';

  @override
  String get swapInitiated => 'Размяната е започната';

  @override
  String get reverse => 'Обърни';

  @override
  String get refunded => 'Възстановено';

  @override
  String get comment => 'Коментар';

  @override
  String get pleaseEnterAValidAmount => 'Въведи валидна сума';

  @override
  String get usernameUpdatedSuccessfully => 'Потребителското име е обновено!';

  @override
  String get editUsername => 'Редактирай потребителското име';

  @override
  String get editLightningAddress => 'Редактирай Lightning адреса';

  @override
  String get pleaseEnterAUsername => 'Въведи потребителско име.';

  @override
  String get saveChanges => 'Запази промените';

  @override
  String get usernameAlreadyExists => 'Потребителското име е заето';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Възникна грешка. Опитай отново.';

  @override
  String get paymentPending => 'Плащането изчаква';

  @override
  String get expires => 'Изтича';

  @override
  String get description => 'Описание';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Хеш на плащането';

  @override
  String get sendTx => 'Изпрати TX';

  @override
  String get verifyBackup => 'Провери архива';

  @override
  String get slow => 'Бавно';

  @override
  String get fast => 'Бързо';

  @override
  String get edit => 'Редактирай';

  @override
  String get transactionIdCopied => 'ID на транзакцията е копиран';

  @override
  String get quoting => 'Изчисляване на оферта';

  @override
  String get valuation => 'Оценка';

  @override
  String get allocation => 'Разпределение';

  @override
  String get checking => 'Проверка...';

  @override
  String get comingSoon2 => 'Очаквайте скоро';

  @override
  String get sendTo => 'Изпрати до';

  @override
  String get quoteExpired => 'Офертата изтече';

  @override
  String get account => 'Акаунт';

  @override
  String get actionRequired => 'Нужно е действие';

  @override
  String get activeWallet => 'Активен портфейл';

  @override
  String get activity => 'Активност';

  @override
  String get addressCopied => 'Адресът е копиран';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Адресите не съвпадат! Адресът на твоя Jade не съвпада.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Адресите не съвпадат! Адресът на твоя Ledger не съвпада.';

  @override
  String get addressVerifiedOnJade => 'Адресът е проверен на Jade';

  @override
  String get addressVerifiedOnLedger => 'Адресът е проверен на Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'След като устройството подпише транзакцията, сканирай подписания QR код, който показва.';

  @override
  String get appPin => 'PIN за приложението';

  @override
  String get appearance => 'Облик';

  @override
  String get available => 'Налично';

  @override
  String get avg => 'Ср.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Назад';

  @override
  String get bitcoinAddress => 'Bitcoin адрес';

  @override
  String get bitcoinNetwork => 'Bitcoin мрежа';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning и Spark';

  @override
  String get blockHeight => 'Височина на блока';

  @override
  String get buys => 'Покупки';

  @override
  String get changeUnlockCode => 'Смени кода за отключване';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Избери кои портфейли да влязат в отчета.';

  @override
  String get claimDeposit => 'Вземи депозита';

  @override
  String get clear => 'Изчисти';

  @override
  String get confirmClaim => 'Потвърди вземането';

  @override
  String get connectSign => 'Свържи и подпиши';

  @override
  String get continueLabel => 'Продължи';

  @override
  String get createdAt => 'Създадено на';

  @override
  String get creatingWallet => 'Създаване на портфейл...';

  @override
  String get currentWallet => 'Текущ портфейл';

  @override
  String get darkMode => 'Тъмен режим';

  @override
  String get deselectAll => 'Премахни всички';

  @override
  String get destinationNetwork => 'Мрежа на получателя';

  @override
  String get displayCurrency => 'Валута за показване';

  @override
  String get electrumNode => 'Bitcoin сървър';

  @override
  String get encrypted => 'Криптирано';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Увери се, че нодът е активен. Грешен нод може да показва грешни баланси.';

  @override
  String get enterAmount => 'Въведи сума.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Въведи $assetCode адрес';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Въведи своя PIN на устройството Jade...';

  @override
  String get errorLoadingUtxos => 'Монетите не можаха да се заредят';

  @override
  String get errorLoadingData => 'Грешка при зареждане на данните';

  @override
  String get errorLoadingPriceData => 'Грешка при зареждане на цените';

  @override
  String get export => 'Експорт';

  @override
  String get exportPeriod => 'Период';

  @override
  String get exportPeriodAllTime => 'За целия период';

  @override
  String get exportPeriodThisYear => 'Тази година';

  @override
  String get exportPeriodLastYear => 'Миналата година';

  @override
  String get exportPeriodLast90Days => 'Последните 90 дни';

  @override
  String get exportOrientationOnly =>
      'Този отчет е само за лична ориентация. Не е данъчен документ и може да е непълен или неточен.';

  @override
  String get exportActivitySubtitle =>
      'PDF отчет или CSV таблица с активността ти в портфейла, Инвестиране и Прогнози';

  @override
  String get exportTransactionsSheetTitle => 'Експорт на транзакции';

  @override
  String get exported => 'Експортирано';

  @override
  String get failedToGetAddress => 'Адресът не можа да се вземе';

  @override
  String get failedToLoadUtxos => 'Монетите не можаха да се заредят';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'По-бързото е по-скъпо. По-бавното е по-евтино, но отнема повече време.';

  @override
  String get feeRate2 => 'Ниво на таксата';

  @override
  String get hlMarketInvestCta => 'Инвестирай';

  @override
  String get financials => 'Финанси';

  @override
  String get createAccount => 'Създай акаунт';

  @override
  String get startTaglineLead => 'Промяната започва от ';

  @override
  String get startTaglineAccent => 'теб.';

  @override
  String get goBack => 'Назад';

  @override
  String get gotIt => 'Разбрах';

  @override
  String get howItWorks2 => 'Как работи';

  @override
  String get importSignedFile => 'Импортирай подписания файл';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Импортирай подписания файл обратно от SD картата.';

  @override
  String get incorrectPin => 'Грешен PIN';

  @override
  String get inputsOutputs => 'Входове / Изходи';

  @override
  String get insufficientBalanceForFees => 'Недостатъчен баланс за таксите';

  @override
  String get invalidAddressOrAmount => 'Невалиден адрес или сума';

  @override
  String get liquidity => 'ЛИКВИДНОСТ';

  @override
  String get lastUpdated => 'Последно обновено';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Последен опит. Портфейлът ще бъде изтрит.';

  @override
  String get lightMode => 'Светъл режим';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Зареди файла на устройството за подписване и одобри транзакцията.';

  @override
  String get mustBe6Digits => 'Трябва да е 6 цифри';

  @override
  String get netFlow => 'Нетен поток';

  @override
  String get networkSpeed => 'Скорост на мрежата';

  @override
  String get feeEstimateUnavailable =>
      'Няма оценка на таксата. Опитай пак или задай своя такса.';

  @override
  String get feeRatesStale =>
      'Текущите нива на таксите не са достъпни в момента. Това са скорошни оценки.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Разширени';

  @override
  String customFeeActive(String rate) {
    return 'Собствена такса: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count избрани монети',
      one: '1 избрана монета',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'За изпращане';

  @override
  String get coinSelectionEstimatedFee => 'Очаквана такса';

  @override
  String get coinSelectionEnough =>
      'Достатъчно за плащането и мрежовата такса.';

  @override
  String get coinSelectionNotEnough => 'Още не стига. Избери още монети.';

  @override
  String get coinSelectionAutomaticHint =>
      'Автоматичният избор подбира монетите вместо теб.';

  @override
  String get coinSelectionDrainHint =>
      'Всяка избрана монета ще бъде изпратена изцяло.';

  @override
  String get noUtxosAvailable => 'Няма налични монети';

  @override
  String get noActiveWalletFound => 'Няма активен портфейл.';

  @override
  String get noPriceDataForThisRange => 'Няма ценови данни за този период';

  @override
  String get noResults => 'Няма резултати';

  @override
  String get noTransactionSelected => 'Няма избрана транзакция';

  @override
  String get noTransactionsToExport => 'Няма транзакции за експорт';

  @override
  String get noWalletSelected => 'Няма избран портфейл';

  @override
  String get nodeId => 'ID на нод';

  @override
  String get notAvailable => 'Не е налично';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Разрешени са само малки латински букви, цифри и \"._-\".';

  @override
  String get out => 'Изх.';

  @override
  String get overview => 'Обзор';

  @override
  String get pasteSignedTransactionHere =>
      'Постави подписаната транзакция тук...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Постави подписаната транзакция по-долу и я изпрати.';

  @override
  String get pleaseEnterAWalletName => 'Въведи име на портфейла';

  @override
  String get pleaseEnterAnAddress => 'Въведи адрес.';

  @override
  String get pleaseSetUpYourPinFirst => 'Първо задай своя PIN';

  @override
  String get popular => 'Популярни';

  @override
  String get preferences => 'Предпочитания';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Лично';

  @override
  String get receiveBitcoin => 'Получи Bitcoin';

  @override
  String get refunding => 'Възстановяване';

  @override
  String get refundingDeposit => 'Възстановяване на депозита';

  @override
  String get rename => 'Преименувай';

  @override
  String get renameWallet => 'Преименувай портфейла';

  @override
  String get requirements => 'Изисквания:';

  @override
  String get scan => 'Сканирай';

  @override
  String get scanSignedQr => 'Сканирай подписания QR';

  @override
  String get seeAll => 'Виж всички';

  @override
  String get selectAll => 'Избери всички';

  @override
  String get selectADateRange => 'Избери период.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Избери правилната дума за всяка позиция';

  @override
  String get sells => 'Продажби';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Подписаната транзакция не съвпада с оригинала. Излъчването е спряно от съображения за сигурност.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Покажи този QR код на устройството за подписване и го остави да сканира всички кадри.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Подпиши транзакцията с външния си инструмент или устройство.';

  @override
  String get sparkTransfer => 'Spark превод';

  @override
  String get split => 'Раздели';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Докосни по-долу, за да се свържеш. Ако е нужно, ще те помолим да отвориш приложението Bitcoin.';

  @override
  String get technicalDetails => 'Технически детайли';

  @override
  String get timestamp => 'Време';

  @override
  String get total => 'Общо';

  @override
  String get totalFee => 'Обща такса';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount налични';
  }

  @override
  String get trackAddress => 'Следи адрес';

  @override
  String get trading => 'Инвестиране';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Включи своя Jade и активирай Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Невзет депозит';

  @override
  String get verifyYourBackup => 'Провери архива си';

  @override
  String get verifyOnJade => 'Провери на Jade';

  @override
  String get verifyOnLedger => 'Провери на Ledger';

  @override
  String get verifying => 'Проверка...';

  @override
  String get viewInMempool => 'Виж в Mempool';

  @override
  String get viewOnSparkScan => 'Виж в Spark Scan';

  @override
  String get volume => 'Обем';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Портфейлът е създаден';

  @override
  String get walletName => 'Име на портфейла';

  @override
  String get watchOnly => 'Само за наблюдение';

  @override
  String get withdraw => 'Изтегли';

  @override
  String get youReceive => 'Получаваш';

  @override
  String get youSend => 'Изпращаш';

  @override
  String get k10Min => '~10 мин';

  @override
  String get k30Min => '~30 мин';

  @override
  String get k60Min => '~60 мин';

  @override
  String get predictions => 'Прогнози';

  @override
  String get enterPinToContinue => 'Въведи PIN, за да продължиш';

  @override
  String get verifyYourIdentity => 'Потвърди самоличността си';

  @override
  String get restoreSecretsTitle => 'Възстанови портфейлите си на този телефон';

  @override
  String get restoreSecretsBody =>
      'За твоя сигурност ключът на портфейла остава на стария ти телефон, затова не е прехвърлен с данните ти. Възстанови всеки портфейл, за да продължиш тук.';

  @override
  String get restoreNeedsRecovery => 'Нужно е възстановяване';

  @override
  String get restoreWalletRestored => 'Възстановен';

  @override
  String get restoreEnterPhrase => 'Въведи фразата за възстановяване';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Тези думи съвпадат с $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Тези думи са на друг портфейл. Провери ги и опитай отново.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName няма запазена проверка. Тези думи държат $amount в Bitcoin мрежата. Да ги използваме ли за този портфейл?';
  }

  @override
  String get restoreBalanceUnknown => 'неизвестна сума';

  @override
  String get restoreAddAsNewWallet => 'Добави като нов портфейл';

  @override
  String get restoreUseLegacyCopy => 'Използвай запазеното копие';

  @override
  String restoreUsePasskey(String account) {
    return 'Използвай своя $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute не успя да възстанови портфейла с твоя $account. Опитай отново.';
  }

  @override
  String get restoreUsePhraseInstead => 'Използвай 12-те думи';

  @override
  String get restoreStartFresh => 'Започни отначало';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Напиши $word, за да премахнеш всички портфейли от този телефон.';
  }

  @override
  String get restoreStartFreshWord => 'ИЗТРИЙ';

  @override
  String get restoreWalletsAction => 'Възстанови портфейлите';

  @override
  String get seedUnavailableBanner =>
      'Този портфейл трябва да бъде възстановен на този телефон.';

  @override
  String get seedUnavailableAction => 'Възстанови';

  @override
  String get storageUnavailableTitle =>
      'Kute няма достъп до защитеното хранилище на телефона в момента.';

  @override
  String get storageUnavailableBody =>
      'Портфейлите ти са в безопасност. Опитай отново след малко.';

  @override
  String get storageUnavailableRetry => 'Опитай отново';

  @override
  String get pinSheetLocked =>
      'Твърде много грешни PIN кодове. Kute е заключено засега.';

  @override
  String get changePinBlocked =>
      'Kute не може да смени PIN кода, докато има портфейл, който не може да се прочете. Опитай по-късно.';

  @override
  String get backupDoneDeviceBound =>
      'С 12-те думи възстановяваш този портфейл на нов телефон. Архивите и прехвърлянето на телефона не пренасят ключа на портфейла.';

  @override
  String get walletsShowQr => 'Покажи QR код';

  @override
  String get seedHiddenWhileRecording =>
      'Фразата за възстановяване е скрита, докато екранът се записва.';

  @override
  String get seedScreenshotWarning =>
      'Засякохме екранна снимка на фразата за възстановяване. Изтрий я от снимките си, за да пазиш портфейла.';

  @override
  String lockedForTime(String time) {
    return 'Заключено за $time';
  }

  @override
  String get customFee => 'Собствена такса';

  @override
  String get setLabel => 'Задай';

  @override
  String get standard => 'Стандартна';

  @override
  String get sendRouteDetails => 'Детайли за маршрута';

  @override
  String get sendRouteDetailsSubtitle => 'Кой прехвърля парите и къде отиват';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset в $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn => 'В коя мрежа е този адрес?';

  @override
  String get sendTapToChoose => 'Докосни, за да избереш';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Този портфейл може да изпраща само Bitcoin.';

  @override
  String get sendWhereTo => 'Накъде?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Мрежова такса: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Този код може да се плати само от портфейла за плащания.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Този адрес е в друга мрежа. Избери коя в следващата стъпка.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Неподписаната транзакция е копирана';

  @override
  String get hwApproveOnLedger => 'Одобри на своя Ledger';

  @override
  String get hwApproveOnJade => 'Одобри на своя Jade';

  @override
  String get hwOtherWaysToSign => 'Други начини за подписване';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Запази файла с неподписаната транзакция на SD картата или в паметта на устройството.';

  @override
  String get hwSaveUnsignedTransaction => 'Запази неподписаната транзакция';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Копирай неподписаната транзакция и я постави в инструмента за подписване.';

  @override
  String get hwCopyUnsignedTransaction => 'Копирай неподписаната транзакция';

  @override
  String get hwNerdFormat => 'Формат';

  @override
  String get hwNerdSize => 'Размер';

  @override
  String hwNerdBytes(String count) {
    return '$count байта';
  }

  @override
  String get hwNerdFingerprint => 'Пръстов отпечатък на портфейла';

  @override
  String get hwNerdUnsignedTransaction => 'Неподписана транзакция';

  @override
  String get qrHavingTroubleScanning => 'Проблем със сканирането?';

  @override
  String get qrCouldNotBuild =>
      'QR кодът за тази транзакция не можа да се създаде.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Транзакцията е твърде голяма за един QR код. Превключи на Анимиран и устройството за подписване само ще сканира всички $count кадъра.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Транзакцията е твърде голяма за един QR код. Използвай Анимиран.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'След това я одобряваш на устройството си';

  @override
  String get sendPreparingTransaction => 'Подготвяне на транзакцията…';

  @override
  String get sendDetectedLightningPayment => 'Lightning плащане';

  @override
  String get sendDetectedLightningAddress => 'Lightning адрес';

  @override
  String get sendVerifiedByBranta => 'Потвърдено от Branta';

  @override
  String get sendBrantaTampered =>
      'Branta съобщава, че този адрес е подменен. Провери го с получателя, преди да изпратиш.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin адрес';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Адрес на портфейла за плащания';

  @override
  String get sendDetectedEthereumStyleAddress => 'Адрес тип Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Solana адрес';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet вече се показва с другите ти портфейли.';
  }

  @override
  String get sendCouldNotSend =>
      'Изпращането не успя. Нищо не е излязло от портфейла ти.';

  @override
  String get sendCouldNotComplete =>
      'Изпращането не можа да завърши. Провери активността си, преди да опиташ отново.';

  @override
  String get sendCouldNotEstimateFee =>
      'Таксата не можа да се изчисли. Опитай отново.';

  @override
  String get sendCouldNotPrepare =>
      'Плащането не можа да се подготви. Провери сумата и адреса и опитай отново.';

  @override
  String get scanCouldNotRead => 'Кодът не можа да се прочете. Опитай отново.';

  @override
  String get scanSecretRefused =>
      'Този код прилича на фраза за възстановяване или частен ключ, а не на адрес. Пазете го в тайна.';

  @override
  String get walletImportCouldNotImport =>
      'Портфейлът не можа да се импортира. Опитай отново.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Тегленето не можа да се вземе. Опитай отново.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Файлът не можа да се прочете. Избери файла с подписаната транзакция и опитай отново.';

  @override
  String get hwCouldNotSignWithJade =>
      'Подписването с Jade не успя. Провери устройството и опитай отново.';

  @override
  String get jadeErrorWrongDevice =>
      'Този Jade не е сдвоеният с този портфейл. Нищо не е подписано. Свържи сдвоения Jade или сдвои този наново, като обновиш главния пръстов отпечатък на портфейла.';

  @override
  String get medium => 'Средна';

  @override
  String get claimFeeWarning =>
      'Таксата е над половината от стойността на депозита';

  @override
  String get claimFeeExceedsDeposit =>
      'Таксата надвишава стойността на депозита';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Нагоре';

  @override
  String get downLabel => 'Надолу';

  @override
  String get backUpBannerTitle => 'Архивирай портфейла си';

  @override
  String get backUpBannerSubtitle => 'Ако изгубиш телефона си';

  @override
  String get backUpBannerAction => 'Архивирай';

  @override
  String get cancelOrder => 'Отмени поръчката';

  @override
  String get requestRefund => 'Поискай възстановяване';

  @override
  String get unspent => 'НЕИЗХАРЧЕНИ';

  @override
  String get scanQrCode => 'Сканирай QR код';

  @override
  String get importFile => 'Импортирай файл';

  @override
  String get confirmImport => 'Потвърди импортирането';

  @override
  String get openBitcoinApp => 'Отвори приложението Bitcoin';

  @override
  String get addWallet => 'Добави акаунт';

  @override
  String get recoveryPhrase => 'Фраза за възстановяване';

  @override
  String get qrError => 'Грешка в QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Метод';

  @override
  String get payout => 'Изплащане';

  @override
  String get maxSlippage => 'Макс. приплъзване';

  @override
  String get tapToRetry => 'Докосни, за да опиташ пак';

  @override
  String get resolved => 'Приключил';

  @override
  String get bid => 'Bid';

  @override
  String get ask => 'Ask';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Грешка: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Твоят Ledger е свързан, но приложението Bitcoin още не е отворено.\\n\\nОтвори приложението Bitcoin на Ledger устройството и докосни Опитай пак.';

  @override
  String get selectWalletType => 'Избери тип портфейл';

  @override
  String get chooseDeviceForXpub =>
      'Избери устройството, което е генерирало този xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Свържи се с $device през Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Сканирай QR код с Bitcoin адрес';

  @override
  String get findBitcoinAddressToTrack =>
      'Намери Bitcoin адреса, който искаш да следиш.';

  @override
  String get tapToScanQrCode => 'Докосни по-долу, за да сканираш QR кода.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Постави Bitcoin адрес от клипборда';

  @override
  String get searchPredictions => 'Търси прогнози...';

  @override
  String get labelOptional => 'Етикет (по избор)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Свържи Jade';

  @override
  String get connectLedger => 'Свържи Ledger';

  @override
  String get target => 'Цел';

  @override
  String get attention => 'Внимание';

  @override
  String get sdCard => 'SD карта';

  @override
  String get utxoDust => 'Прах';

  @override
  String get coinMapAgeTitle => 'Възраст';

  @override
  String get coinMapAgeDay => 'Под ден';

  @override
  String get coinMapAgeMonth => 'Под месец';

  @override
  String get coinMapAgeYear => 'Под година';

  @override
  String get coinMapAgeOlder => 'Над година';

  @override
  String coinMapDustLegend(String sats) {
    return 'Прах под $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Прахови монети';

  @override
  String get coinMapSmallCoins => 'По-малки монети';

  @override
  String coinMapAgeShortHours(int count) {
    return '$countч';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$countд';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$countмес';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$countг';
  }

  @override
  String get pinsDoNotMatchRetry => 'Не съвпада. Въведи го отново.';

  @override
  String get referrerFriendInvitedYou => 'Покани те приятел';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Покани още $count приятели, за да печелиш $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Свържи устройството отново';

  @override
  String get restoreAddAddressAgainRow => 'Добави адреса отново';

  @override
  String get restoreImportWalletAgainRow => 'Импортирай портфейла отново';

  @override
  String removeWalletTitle(String name) {
    return 'Да премахнем ли $name от този телефон?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Твоят bitcoin остава на устройството. Можеш да го добавиш отново по всяко време.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute спира да показва този портфейл. Нищо не се харчи и не се премества.';

  @override
  String get removeWalletTrackedBody =>
      'Kute спира да следи този адрес. Нищо не се харчи и не се премества.';

  @override
  String get removeWalletHotBody =>
      'Можеш да го върнеш само с фразата му за възстановяване. Увери се, че я имаш записана.';

  @override
  String get removeWalletPasskeyBody =>
      'Можеш да го добавиш отново по-късно с акаунта, с който е създаден.';

  @override
  String get removeWalletAction => 'Премахни';

  @override
  String get forgotPinTitle => 'Забрави PIN кода си?';

  @override
  String get forgotPinBody =>
      'Добави го отново с ключа си за достъп или с 12-те думи.';

  @override
  String get forgotPinAction => 'Премахни и започни отначало';

  @override
  String get walletTypeHardware => 'Хардуерен портфейл';

  @override
  String get walletTypeViewOnly => 'Само за преглед';

  @override
  String get walletTypeTracked => 'Следен адрес';

  @override
  String get walletTypeBitcoin => 'Bitcoin портфейл';

  @override
  String get walletTypeKute => 'Kute портфейл';

  @override
  String get walletPublicKey => 'Публичен ключ на портфейла';

  @override
  String get walletPublicKeyShowFull => 'Покажи целия ключ';

  @override
  String get sparkRecoveryNote =>
      'Spark е бърз слой върху Bitcoin, където Kute държи баланса ви. Само вие го контролирате. Обикновен Bitcoin портфейл няма да покаже този баланс от тези думи. Възстановете ги в портфейл с поддръжка на Spark, например Kute, Wallet of Satoshi или Glow на Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Никога не споделяй тези думи. Всеки, който ги има, може да вземе всичко в този портфейл.';

  @override
  String get viewOnlyWalletTitle => 'Портфейл само за преглед';

  @override
  String get seedWordsViewOnlyNote =>
      'Този портфейл е само за преглед. Ключовете му не са на този телефон, затова няма фраза за възстановяване за показване.';

  @override
  String get exportCollectingActivity => 'Събиране на активността ти';

  @override
  String get exportBuildingReport => 'Изготвяне на отчета';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Информация за поддръжка и технически опции';

  @override
  String get settingsServerDefault => 'По подразбиране';

  @override
  String get settingsServerCustom => 'Собствен';

  @override
  String get settingsServerCustomSubtitle => 'Твой собствен сървър';

  @override
  String get settingsMoreServers => 'Още сървъри';

  @override
  String get settingsServerAddress => 'Адрес на сървъра';

  @override
  String get settingsServerAddressExample =>
      'Например electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Въведи адрес на сървър като electrum.example.com:50002 или https адрес.';

  @override
  String get importScanQrDescription => 'Сканирай QR кода на устройството си';

  @override
  String get importFileDescription =>
      'Зареди файла, експортиран от устройството';

  @override
  String get importPasteDescription => 'Постави ключа тук';

  @override
  String get importPasteHint => 'Постави публичния ключ от устройството си';

  @override
  String get importKeyLooksGood => 'Изглежда наред';

  @override
  String get importCustomPath => 'Собствен';

  @override
  String get importWhereIsQr => 'Къде да намеря QR кода?';

  @override
  String get scannerKeepInFrame => 'Дръж кода в рамката';

  @override
  String get trackAddressPasteHint => 'Постави Bitcoin адрес';

  @override
  String get trackAddressWatchOnlyNote =>
      'Можеш да следиш този адрес, но не можеш да изпращаш от него.';

  @override
  String get trackAddressHeroTitle => 'Следи Bitcoin адрес';

  @override
  String get trackAddressHeroSubtitle => 'Виж баланса и активността му в Kute.';

  @override
  String get settingsBackupAndRecovery => 'Архив и възстановяване';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Виж фразата си за възстановяване';

  @override
  String get recoveryPhraseCopied =>
      'Фразата за възстановяване е копирана. Клипбордът се изчиства след 60 секунди.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Фразата за възстановяване на $walletName не можа да се покаже. Опитай отново.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Фразата за възстановяване не можа да се зареди. Опитай отново.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Въведи PIN, за да видиш фразата за възстановяване';

  @override
  String get recoveryPhraseInvalid =>
      'Тези думи не образуват валидна фраза за възстановяване. Провери всяка дума и опитай отново.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Въведи фразата за възстановяване, за да върнеш портфейла си.';

  @override
  String get recoveryPhraseSectionLabel => 'Фраза за възстановяване';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Портфейлът ти не беше намерен. Опитай отново или влез с твоите 12 думи.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Този портфейл не можа да се отвори. Опитай отново или влез с твоите 12 думи.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Не е намерен портфейл. Влез с твоите 12 думи.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Отключване с $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Настрой портфейла си';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute използва $method, за да защити портфейла ти. Няма нищо за записване.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Използвай $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Входът ти е запазен в твоя $account. Пази този акаунт и ще можеш да влезеш отново от нов телефон.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple акаунт';

  @override
  String get passkeyChoiceGoogleAccount => 'Google акаунт';

  @override
  String get passkeyChoiceCancelled =>
      'Настройката е отменена. Нищо не е създадено.';

  @override
  String get passkeyBackupSyncing => 'Синхронизиране на резервното копие…';

  @override
  String get passkeyFinishBackupTitle => 'Довърши запазването на този портфейл';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Запазва се името, не частните ключове';

  @override
  String get passkeyFinishBackupBody =>
      'Потвърди с ключа си за достъп, за да се запази името на този портфейл и нов телефон да може да го намери. Частните ти ключове никога не се споделят.';

  @override
  String get passkeyFinishBackupFailed =>
      'Името на този портфейл не беше запазено. Провери връзката си и опитай отново.';

  @override
  String get passkeyCreateNewTitle => 'Не е намерен ключ за достъп';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Нищо не беше създадено. Да създадем ли нов ключ за достъп за този портфейл с $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Създай нов ключ за достъп';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$method не можа да се настрои. Вместо това портфейлът ти е създаден с думи за възстановяване.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'пръстов отпечатък';

  @override
  String get biometricFaceUnlock => 'отключване с лице';

  @override
  String get confirmationAddressTracked => 'Адресът е добавен';

  @override
  String get errorCopyCreateWallet =>
      'Портфейлът не можа да се създаде. Опитай отново.';

  @override
  String get errorCopySetPin =>
      'PIN кодът не можа да се запази. Опитай отново.';

  @override
  String get errorCopyUnlock => 'Kute не можа да се отключи. Опитай отново.';

  @override
  String get errorCopyRecoverWallet =>
      'Портфейлът не можа да се възстанови. Провери думите и опитай отново.';

  @override
  String get errorCopyImportWallet =>
      'Портфейлът не можа да се добави. Опитай отново.';

  @override
  String get errorCopyTrackAddress =>
      'Адресът не можа да се добави. Опитай отново.';

  @override
  String get errorCopyReadFile =>
      'Файлът не можа да се прочете. Опитай отново.';

  @override
  String get errorCopyExport => 'Отчетът не можа да се изготви. Опитай отново.';

  @override
  String get errorCopyChangePin =>
      'PIN кодът не можа да се обнови. Опитай отново.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute не успя да запази портфейла на този телефон. Нищо не е изтрито. Опитай отново.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Този маршрут временно не е достъпен. Опитай отново по-късно.';

  @override
  String get pleaseSetUpPINFirst => 'Първо задай своя PIN';

  @override
  String connectingToDevice(String device) {
    return 'Свързване с $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Данните на портфейла не можаха да се вземат.';

  @override
  String get enterPINOnJadeDevice => 'Въведи своя PIN на устройството Jade...';

  @override
  String get orderCancelled => 'Поръчката е отменена';

  @override
  String get cannotSellTokenUnavailable =>
      'Не може да се продаде: няма ID на токена';

  @override
  String soldShares(String shares, String outcome) {
    return 'Продадени $shares дяла от $outcome';
  }

  @override
  String get loadingAccount => 'Зареждане на акаунта ти...';

  @override
  String get outcomeNotAvailable => 'Този изход още не е достъпен за търговия.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Поръчката е пусната: $shares дяла от $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Търговията е ограничена в региона, в който изглежда, че е интернет връзката ти. Ако не си там, провери настройките на VPN.';

  @override
  String get ohlcOpen => 'Отваряне: ';

  @override
  String get ohlcHigh => 'Най-висока: ';

  @override
  String get ohlcLow => 'Най-ниска: ';

  @override
  String get ohlcClose => 'Затваряне: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Разкажи ни малко за себе си';

  @override
  String get betaSurveySubtitle =>
      'Това ни помага да направим Kute по-подходящо за хора като теб. Изцяло по избор.';

  @override
  String get betaSurveyGender => 'ПОЛ';

  @override
  String get betaSurveyMale => 'Мъж';

  @override
  String get betaSurveyFemale => 'Жена';

  @override
  String get betaSurveyAge => 'ВЪЗРАСТ';

  @override
  String get betaSurveyContinue => 'Продължи';

  @override
  String get betaSurveySkip => 'Пропусни тази стъпка';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Минимумът е $amount на поръчка.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Максимумът е $amount на поръчка.';
  }

  @override
  String get cashAppWaitingPayment => 'Изчакваме плащането ти';

  @override
  String get cashAppScanInvoice =>
      'Или сканирай фактурата с който и да е Lightning портфейл.';

  @override
  String get cashAppCopyInvoice => 'Копирай фактурата';

  @override
  String get cashAppInvoiceCopied => 'Фактурата е копирана';

  @override
  String get cashAppWaitingForApp => 'Изчакваме Cash App';

  @override
  String get cashAppOpenAgain => 'Отвори Cash App отново';

  @override
  String get cashAppRefundNote =>
      'Ако плащането вече е направено, сумата ще бъде възстановена.';

  @override
  String get cashAppPaymentWindowEnded => 'Времето за плащане изтече';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Времето за плащане изтече. Проверяваме крайния статус.';

  @override
  String get cashAppCheckStatus => 'Провери статуса';

  @override
  String get cashAppCreateNewPurchase => 'Нова покупка';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Предишната покупка остава в Активност. Всяко вече изпратено плащане ще продължи да се следи.';

  @override
  String get cashAppCancelPurchase => 'Отмени покупката';

  @override
  String get cashAppCancelPurchaseTitle => 'Да отменим ли тази покупка?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Фактурата се премахва от Активност и повече не очакваме плащане по нея. Отмени само ако плащането в Cash App не е изпратено. Вече изпратено плащане пак ще пристигне.';

  @override
  String get cashAppKeepPurchase => 'Запази';

  @override
  String get cashAppPurchaseCancelled => 'Покупката е отменена';

  @override
  String get cashAppInvoice => 'Фактура от Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Купен Bitcoin';

  @override
  String get cashAppDollarsPurchased => 'Купени долари';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Не можахме да вземем адрес за получаване за $name. Опитай отново.';
  }

  @override
  String get openCashApp => 'Отвори Cash App';

  @override
  String get purchaseProcessing => 'Обработваме покупката ти...';

  @override
  String get purchaseFailed => 'Покупката не успя';

  @override
  String get tryAgain => 'Опитай отново';

  @override
  String get shareLink => 'Сподели';

  @override
  String get deletePayLink => 'Изтрий';

  @override
  String get receiveInto => 'Получи в';

  @override
  String get receiveScanOrShareSubtitle =>
      'Сканирай или сподели този код, за да ти платят.';

  @override
  String get receiveSyncingWalletCaption =>
      'Портфейлът се синхронизира. Адресът ще се появи след малко.';

  @override
  String get receiveBeneficiary => 'Бенефициент';

  @override
  String get receiveFailedToGetRate => 'Курсът не можа да се вземе';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Мрежова грешка. Докосни, за да опиташ пак.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Акаунтът ти за Прогнози още се настройва. Опитай отново след малко.';

  @override
  String get receiveConnectionFailed => 'Връзката не успя.';

  @override
  String get receiveAuthenticationFailed => 'Удостоверяването не успя.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Адресът не можа да се провери на Jade.';

  @override
  String get receivePickANewHandle =>
      'Избери нов псевдоним, с който хората да ти плащат.';

  @override
  String get receiveQrFormatUnified => 'Обединен';

  @override
  String get receiveQrFormatBitcoinOnly => 'Само Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Само Lightning';

  @override
  String get receiveQrCodeLabel => 'QR код';

  @override
  String get receiveCopyAndPaste => 'Копирай и постави';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Подписването е отменено или не успя.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Провери дали тези детайли съвпадат с показаното на устройството ти.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Изпращане на $amount $unit Bitcoin до $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Използваш QR PIN? Първо отключи своя Jade тук';

  @override
  String get receiveConnecting => 'Свързване...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Провери адреса и сумата на екрана на Jade, преди да потвърдиш.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Провери адреса и сумата на екрана на Ledger, преди да потвърдиш.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Тази заявка за теглене няма наличен баланс.';

  @override
  String get receiveLightningWithdrawal => 'Lightning теглене';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Този линк за теглене вече е използван.';

  @override
  String get receiveWithdrawalLinkExpired => 'Този линк за теглене е изтекъл.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Услугата за теглене не е достъпна. Провери връзката си и опитай отново.';

  @override
  String get receiveNoQrCodeFoundInImage => 'В изображението няма QR код.';

  @override
  String get receiveCameraUnavailable => 'Камерата не е достъпна';

  @override
  String get receiveProcessing => 'Обработване...';

  @override
  String get receiveGallery => 'Галерия';

  @override
  String get walletsSpendingAccountSection => 'Акаунт за плащания';

  @override
  String get walletsHardwareWalletsSection => 'Хардуерни портфейли';

  @override
  String get walletsWatchAnAddressSection => 'Следи адрес';

  @override
  String get walletsBank => 'Банка';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Връзки с банки. Очаквайте скоро.';

  @override
  String get walletsExchange => 'Борса';

  @override
  String get walletsExchangeImportComingSoon =>
      'Импорт от борса. Очаквайте скоро.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon =>
      'WalletConnect. Очаквайте скоро.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Очаквайте скоро.';

  @override
  String get walletsSoon => 'Скоро';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Не успяхме да се свържем с твоя $device.';
  }

  @override
  String get walletsConnectionFailed => 'Връзката не успя';

  @override
  String get walletsAuthenticationFailed => 'Удостоверяването не успя';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Отключи своя Jade и отиди в Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Използваш QR PIN? Първо отключи своя Jade тук';

  @override
  String get walletsJadeQrAppearScan =>
      'На екрана на Jade ще се появи QR код. Докосни по-долу, за да го сканираш.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'На своя $device отиди в Export Xpub и покажи QR кода.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Докосни по-долу, за да сканираш QR кода от устройството.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Включи своя Jade и се увери, че Bluetooth е активен.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Докосни по-долу, за да се свържеш. Въведи PIN, когато Jade го поиска.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Затвори напълно Ledger Live на компютъра и телефона.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Включи и отключи своето Ledger устройство.';

  @override
  String get walletsAdvanced => 'Разширени';

  @override
  String get walletsAddressType => 'Тип адрес';

  @override
  String get walletsAddressTypeHelper =>
      'Повечето съвременни портфейли използват Native SegWit. Промени това само ако устройството ти го изисква.';

  @override
  String get walletsDerivationPath => 'Път на деривация';

  @override
  String get walletsUsingCustomPathWarning =>
      'Използваш собствен път. Увери се, че съвпада с хардуерния ти портфейл.';

  @override
  String get walletsConnect => 'Свържи';

  @override
  String get walletsImportXpubExplainer =>
      'Свържи устройството си, за да импортираш публичния му ключ. Kute може да показва баланси и да получава средства, докато ключовете ти остават на устройството.';

  @override
  String get walletsInvalidKeyHint =>
      'Това още не прилича на валиден публичен ключ';

  @override
  String get walletsInvalidAddressHint =>
      'Това още не прилича на валиден Bitcoin адрес';

  @override
  String get walletsOtherWaysToImport => 'Други начини за импорт';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Включи своя Jade и го отключи с PIN кода си.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Увери се, че Bluetooth е включен и на двете устройства.';

  @override
  String get walletsFixKeepJadeClose => 'Дръж Jade близо до телефона.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Затвори Ledger Live на компютъра и телефона.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Отключи своя Ledger и отвори приложението Bitcoin.';

  @override
  String get walletsTryAgain => 'Опитай отново';

  @override
  String get walletsSupportedModels => 'Поддържани модели';

  @override
  String walletsExportWalletToFile(String device) {
    return 'На своя $device експортирай портфейла във файл (SD карта или памет).';
  }

  @override
  String get walletsTapToImportFile =>
      'Докосни по-долу, за да импортираш файла.';

  @override
  String get walletsTrackedAddress => 'Следен адрес';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Няма запазена фраза за възстановяване за този портфейл.';

  @override
  String get walletsNoAddressStored => 'Няма запазен адрес за този портфейл.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Безопасно за споделяне. Всеки с това може да вижда баланса и историята на портфейла, но не може да харчи.';

  @override
  String get walletsNoXpubStored => 'Няма запазен xpub за този портфейл.';

  @override
  String get walletsXpubSafeToShare =>
      'Безопасно за споделяне с приложения само за наблюдение. Не дава достъп за харчене.';

  @override
  String get accountName => 'Име на акаунта';

  @override
  String get walletsCheckingYourDevice => 'Проверка на устройството…';

  @override
  String get walletsNotAvailableOnDevice => 'Не е достъпно на това устройство.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Няма фраза за възстановяване за управление.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Вместо това ще запишеш фраза за възстановяване от 12 думи.';

  @override
  String get walletsShown12WordsWarning =>
      'Ще ти покажем фраза за възстановяване от 12 думи. Всеки, който я има, има достъп до портфейла ти. Запиши я на сигурно място.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Сподели кода си и печели до $rate от това, което Kute изкарва от поканените от теб приятели.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Сподели кода си и печели дял от това, което Kute изкарва от поканените от теб приятели.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Използвам Kute. Присъедини се с моя линк и вземи $discount отстъпка от таксите на Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Използвам Kute. Присъедини се с моя линк: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Използвам Kute. Присъедини се с моя код $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Използвам Kute. Присъедини се с моя код $code и вземи $discount отстъпка от таксите на Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Потвърди поканата от приятел, за да получиш $discount отстъпка от таксите на Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Потвърди поканата от приятел.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Ако те е поканил приятел, въведи кода му, за да получиш $discount отстъпка от таксите на Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Ако те е поканил приятел, въведи кода му.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Покани приятели и печели дял от това, което Kute изкарва от тях.';

  @override
  String get accountCouldntLoadEarnData =>
      'Данните за дохода ти не можаха да се заредят';

  @override
  String get accountTryAgain => 'Опитай отново';

  @override
  String get accountCopyLink => 'Копирай линка';

  @override
  String get accountLinkCopied => 'Линкът е копиран';

  @override
  String get accountCodeCopied => 'Кодът е копиран';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Използвам Kute. Присъедини се с моя линк и вземи $discount отстъпка от таксите на Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Използвам Kute. Присъедини се с моя код $code и вземи $discount отстъпка от таксите на Kute.';
  }

  @override
  String get accountPendingPayout => 'Предстоящо изплащане';

  @override
  String get accountPaidToDate => 'Изплатено досега';

  @override
  String get accountEarnings => 'Приходи';

  @override
  String get accountNotEnoughDataYet => 'Още няма достатъчно данни';

  @override
  String accountDaysAbbrev(int days) {
    return '$daysд';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate при $count приятели';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Приятелите ти получават $discount отстъпка от таксите на Kute, докато са с теб.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Печели $rate от таксите на приятелите си';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Те получават $discount отстъпка от таксите на Kute';
  }

  @override
  String get referralShareInvite => 'Сподели поканата';

  @override
  String get referralFriendsJoined => 'Присъединили се приятели';

  @override
  String get referralYourRate => 'Твоят процент';

  @override
  String get referralTopRate => 'Имаш най-високия процент';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приятели',
      one: '1 приятел',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Сподели своя линк';

  @override
  String get referralStepShareLine => 'Изпрати линка или кода си на приятели.';

  @override
  String get referralStepJoin => 'Присъединяват се и търгуват';

  @override
  String referralStepEarn(String rate) {
    return 'Печелиш $rate от техните такси';
  }

  @override
  String get accountPayments => 'Плащания';

  @override
  String get accountYourFriends => 'Твоите приятели';

  @override
  String accountUserNumber(int number) {
    return 'Потребител #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Имаш код от приятел?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Въведи го, за да зачетем приятеля ти и да получиш $discount отстъпка от таксите на Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Въведи го, за да зачетем приятеля ти.';

  @override
  String get accountCodeHint => 'КОД';

  @override
  String get accountApplyCode => 'Приложи кода';

  @override
  String accountCodeApplied(String discount) {
    return 'Кодът е приложен. Вече получаваш $discount отстъпка от таксите на Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Кодът е приложен.';

  @override
  String get accountCodeDoesntExist => 'Този код не съществува.';

  @override
  String get accountFriendCodeAlreadySet => 'Вече имаш въведен код от приятел.';

  @override
  String get accountCodeEntryClosed =>
      'Въвеждането на код се затваря след 7 дни.';

  @override
  String get accountCantUseOwnCode =>
      'Не можеш да използваш собствения си код.';

  @override
  String get accountSomethingWentWrong => 'Нещо се обърка. Опитай отново.';

  @override
  String get accountFollowSystemTheme => 'Следвай темата на системата';

  @override
  String get accountThemeMatchesDevice => 'Темата съвпада с устройството ти';

  @override
  String get accountPreparingExport => 'Подготвяне на експорта...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Зареждане на $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Портфейл $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input не е достъпен. Провери хоста и порта или избери готов сървър.';
  }

  @override
  String get accountWallet => 'Портфейл';

  @override
  String get accountHardwareWallets => 'Хардуерни портфейли';

  @override
  String get accountWatchOnly => 'Само за наблюдение';

  @override
  String get accountOpenPositions => 'Отворени позиции';

  @override
  String get accountSpendableBalance => 'Наличен за харчене';

  @override
  String get betCouldNotLoadTopic =>
      'Темата не можа да се зареди. Дръпни, за да опиташ пак.';

  @override
  String get betNoOpenMarketsInTopic =>
      'В момента няма отворени пазари в тази тема.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Минимумът е $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Лимит';

  @override
  String get betLimitPrice => 'Лимитна цена';

  @override
  String betMarketPrice(String price) {
    return 'Пазарна $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Може да се изпълни веднага на твоята цена или по-добра. Неизпълнените дялове остават в Отворени поръчки, докато не бъдат изпълнени или отменени.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Пусни лимит $amount на $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Прогнозирай $side с $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Прогнозирай с $amount';
  }

  @override
  String get betPredictionPlaced => 'Прогнозата е направена';

  @override
  String get betCouldNotPlacePrediction => 'Прогнозата не можа да се направи';

  @override
  String get betFundsSafeRetryOrClose =>
      'Средствата ти са в безопасност. Опитай пак или затвори. Нищо не е блокирано.';

  @override
  String get betPlacingOrder => 'Пускане на поръчка';

  @override
  String get betSendingBitcoin => 'Изпращане на bitcoin';

  @override
  String get betContactingPolymarket => 'Свързване с Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Превключи към портфейла за плащания';

  @override
  String get betAddSpendingWallet => 'Добави портфейл за плащания';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Прогнозите се правят от портфейла за плащания. Текущият ти акаунт е само за подписване и не може да пуска поръчки.';

  @override
  String get betNeedSpendingWallet =>
      'Трябва ти портфейл за плащания, за да правиш прогнози. Хардуерните акаунти, тези само за наблюдение и следените не могат да подписват поръчки.';

  @override
  String get betSwitchWallet => 'Смени портфейла';

  @override
  String get betCreateSpendingWallet => 'Създай портфейл за плащания';

  @override
  String betYesPrice(String price) {
    return 'Да $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Не $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Пускане на поръчка...';

  @override
  String get betCurrentValue => 'Текуща стойност';

  @override
  String betPercentChance(String percent) {
    return '$percent% шанс';
  }

  @override
  String get betShares => 'Дялове';

  @override
  String get betInvested => 'Вложено';

  @override
  String betEndsDate(String date) {
    return 'Приключва на $date';
  }

  @override
  String get betNoHistoryYet => 'Още няма история';

  @override
  String get betClosingConditions => 'Условия за приключване';

  @override
  String get betMarketCategory => 'Пазар';

  @override
  String get betLiveUpper => 'НА ЖИВО';

  @override
  String get betVersus => 'срещу';

  @override
  String get betEndsIn => 'Приключва след';

  @override
  String get betYesChance => 'Шанс за Да';

  @override
  String get betAwaitingLiquidity => 'Още не е отворен';

  @override
  String get betNoPricesYet => 'Още няма цени';

  @override
  String get betTapMarketToPredict => 'Докосни пазар, за да прогнозираш';

  @override
  String get betMarketsSuffix => 'пазара';

  @override
  String get betNo => 'Не';

  @override
  String get betDraw => 'Равен';

  @override
  String get bet24hVolume => 'Обем за 24ч';

  @override
  String get betTotalVolume => 'Общ обем';

  @override
  String get betLiquidity => 'Ликвидност';

  @override
  String get betMarketInfo => 'Информация за пазара';

  @override
  String get betLivestream => 'Излъчване на живо';

  @override
  String get betAbout => 'Относно';

  @override
  String get betResolution => 'Резултат';

  @override
  String get betMarketCreated => 'Пазарът е създаден';

  @override
  String get betTradingIsOpen => 'Търговията е отворена';

  @override
  String get betTradingActive => 'Активна търговия';

  @override
  String get betBuyAndSellShares => 'Купувай и продавай дялове';

  @override
  String get betMarketCloses => 'Пазарът затваря';

  @override
  String get betDateTbd => 'Датата предстои';

  @override
  String get betWinnersPaid => 'Печелившите получават \$1.00 на дял';

  @override
  String get betGroupMoneyline => 'Победител';

  @override
  String get betGroupSpread => 'Хендикап';

  @override
  String get betGroupTotals => 'Над/Под';

  @override
  String get betGroupProps => 'Други прогнози';

  @override
  String get betGroupOther => 'Други';

  @override
  String betLimitSellPlaced(String price) {
    return 'Лимитната продажба е пусната на $price. Следи неизпълнените дялове в Отворени поръчки.';
  }

  @override
  String get betPositionSold => 'Позицията е продадена';

  @override
  String get betCouldNotSell => 'Продажбата не успя';

  @override
  String get betSharesSafeRetryOrClose =>
      'Дяловете ти са в безопасност. Опитай пак или затвори. Нищо не е блокирано.';

  @override
  String get betSellAt => 'Продай на';

  @override
  String betSharesCount(String count) {
    return '$count дяла';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Ср. $avg  ·  Сега $now';
  }

  @override
  String get betSellingEllipsis => 'Продаване...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Продай на $price · лимит';
  }

  @override
  String get betPlaceLimit => 'Задай лимитна цена';

  @override
  String get sellNow => 'Продай сега';

  @override
  String get betPositionCleared => 'Позицията е изчистена';

  @override
  String get predictDustSellError =>
      'Никой вече не купува този изход. Търгува се на практика за \$0, така че тези дялове не могат да се продадат. Когато пазарът приключи, можеш да изчистиш позицията.';

  @override
  String get betAlreadyClaimedRefreshing => 'Вече е взето. Опресняване…';

  @override
  String get betClaimNothingHeld =>
      'Вече е продадено или взето. По тази прогноза няма какво да се вземе.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket още записва този резултат. Твоите $amount ще са готови за вземане след няколко минути.';
  }

  @override
  String get betNoPayout => 'Без изплащане';

  @override
  String betClaimAmount(String amount) {
    return 'Вземи $amount';
  }

  @override
  String get betClearPosition => 'Изчисти позицията';

  @override
  String get betOpenOrders => 'Отворени поръчки';

  @override
  String get betLoadingEllipsis => 'Зареждане…';

  @override
  String get betNoRestingOrders =>
      'Няма чакащи поръчки.\nЛимитните ти поръчки ще се показват тук.';

  @override
  String get betCouldNotCancel => 'Отмяната не успя. Опитай отново.';

  @override
  String get betBuyUpper => 'КУПИ';

  @override
  String get betSellUpper => 'ПРОДАЙ';

  @override
  String get betOrder => 'Поръчка';

  @override
  String get betLimitPending => 'Лимит · изчаква';

  @override
  String betExecutesAt(String price) {
    return 'Изпълнява се на $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Купува, когато цената падне до $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Купува, когато цената достигне $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Продава, когато цената се качи до $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Продава, когато цената достигне $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Купи $count дяла · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Продай $count дяла · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% изпълнени, частично съвпадение';
  }

  @override
  String get betRestingBuyNote =>
      'Чака в книгата с поръчки. Няма да се покаже в позициите ти, докато не се изпълни.';

  @override
  String get betRestingSellNote =>
      'Чака в книгата с поръчки. Дяловете ти остават задържани, докато не се изпълни.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Пренасочване към Bitcoin портфейла ти…';

  @override
  String betEndsCountdown(String time) {
    return 'ПРИКЛЮЧВА $time';
  }

  @override
  String get depositToPickerTitle => 'Депозирай в';

  @override
  String get depositPickHowYouWantToPay => 'Избери как искаш да платиш.';

  @override
  String get homeNavConversionStarted => 'Конвертирането започна';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning или Spark адрес';

  @override
  String get sendAutoSwapFromBitcoin => 'От твоя Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Адресът не е разпознат';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Избери мрежа от списъка, за да продължиш';

  @override
  String get sendOtherCrypto => 'Друга крипто';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Къде да пристигнат парите?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Портфейлът се смени по време на подготовката. Докосни Опитай отново, за да се създаде наново за текущия портфейл.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Сумата е под минимума на мрежата за on-chain транзакция. Опитай с по-голяма сума или избери по-ниска такса.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Балансът не стига за сумата плюс мрежовата такса. Намали сумата или докосни 100%, за да изпратиш всичко.';

  @override
  String get sendFeeChangedTryAgain =>
      'Мрежовата такса се промени след прегледа. Нищо не е излязло от портфейла ти. Опитай отново, за да видиш новата сума.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Адресът на получателя е невалиден.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Този портфейл изпраща on-chain Bitcoin. Превключи към портфейла за плащания, за да платиш с Lightning.';

  @override
  String get sendFromPickerTitle => 'Изпрати от';

  @override
  String get sendHowMuchBitcoin => 'Колко Bitcoin?';

  @override
  String get sendHowMuch => 'Колко?';

  @override
  String get sendWhereShouldItLand => 'Къде да пристигне?';

  @override
  String get sendReview => 'Преглед';

  @override
  String get sendConfirmTheDetails => 'Потвърди детайлите.';

  @override
  String get sendSign => 'Подпиши';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Подпиши транзакцията на устройството си.';

  @override
  String get sendCalculatingEllipsis => 'Изчисляване…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Текуща оферта · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Текуща оферта · $provider · такса $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Налични · $balance';
  }

  @override
  String get sendEstimatedTime => 'Очаквано време';

  @override
  String get sendNetworkSpeed => 'Скорост на мрежата';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Нужни ₿$needed · имаш ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Сумата е твърде малка за on-chain изпращане. Увеличи сумата.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Сумата е под минимума на мрежата. Увеличи сумата.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Адресът на получателя е невалиден.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Такса за маршрутизиране';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Тази заявка за плащане поддържа само Lightning. Превключи към портфейл с Lightning, за да платиш.';

  @override
  String get sendPasteBitcoinAddress => 'Постави Bitcoin адрес';

  @override
  String get sendPasteAddressOrLightning => 'Постави адрес или @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Този портфейл изпраща on-chain Bitcoin. Превключи към портфейла за плащания, за да платиш с Lightning.';

  @override
  String get sendSendingEllipsis => 'Изпращане…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Средствата излизат от портфейла ти веднага';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Създаване на неподписана транзакция…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Транзакцията не можа да се подготви';

  @override
  String get sendUnknownError => 'Неизвестна грешка';

  @override
  String get sendSendFailed => 'Изпращането не успя';

  @override
  String get sendReadyToSend => 'Готово за изпращане';

  @override
  String get sendSteps => 'Стъпки';

  @override
  String get sendProgress => 'Напредък';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Не затваряй приложението, докато това приключи.';

  @override
  String get activityTracked => 'Следен';

  @override
  String get activitySignerDevices => 'Устройства за подписване';

  @override
  String get activityNoAccountsMatchAction => 'Няма акаунти за това действие.';

  @override
  String get activityUtxos => 'Монети';

  @override
  String get activityBitcoinWaiting => 'Bitcoin изчаква';

  @override
  String get activityTapToAddToWallet => 'Докосни, за да добавиш в портфейла';

  @override
  String get activityDepositWaiting => 'Депозит изчаква';

  @override
  String get activityTapToAddToBalance =>
      'Докосни, за да го добавиш към баланса си';

  @override
  String get activityAddingToBalance => 'Добавя се към баланса ти…';

  @override
  String depositStatusConfirming(String current) {
    return 'Потвърждава се · $current от 3';
  }

  @override
  String get depositStatusWaitingFee => 'Изчаква по-ниска такса';

  @override
  String get depositStatusFailed => 'Още не можа да се добави';

  @override
  String get depositAutoAfterConfirmations =>
      'Добавя се автоматично, често до минути и най-късно след 3 потвърждения. След първото потвърждение може да успееш да го вземеш по-рано срещу такса.';

  @override
  String get activityClaimNowAvailable => 'Може да се вземе сега';

  @override
  String get depositReasonFeeHigh =>
      'Таксата за добавянето му в момента е необичайно висока. Добавя се автоматично, щом спадне, или можеш да го вземеш сега.';

  @override
  String get depositReasonFailed => 'Още не можа да се добави. Опитай отново.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Вземи сега · такса $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Такса за вземане сега';

  @override
  String get depositWaitForLowerFee => 'Изчакай по-ниска такса';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount чака да бъде добавен към баланса ти';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Потвърди такса до $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Не можахме да добавим биткойна ти';

  @override
  String get activityAddToWallet => 'Добави в портфейла';

  @override
  String get activityArriving => 'Пристига';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current от 3 потвърждения';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current от 3 потвърждения. Твоят bitcoin е готов за използване до третото, често и по-рано.';
  }

  @override
  String get activityFeeLimit => 'Лимит на таксата';

  @override
  String activityUpToAmount(String amount) {
    return 'До $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Изчислява се при добавяне';

  @override
  String get activityBitcoinAdded => 'Bitcoin е добавен в портфейла ти';

  @override
  String get activityBitcoinAddedPending =>
      'Може да отнеме няколко минути, докато се покаже в баланса ти.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Добавянето на този bitcoin изисква мрежова такса от $amount, над твоя лимит. Вдигни лимита в Разширени и опитай отново.';
  }

  @override
  String get receiveMoreOptions => 'Още опции';

  @override
  String get investingTrailingStop => 'Плъзгащ стоп';

  @override
  String get receiveCreateRequest => 'Създай заявка';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Изпрати USDC в Polygon. Превръща се в bitcoin, щом пристигне.';

  @override
  String get receiveSendUsdcOnPolygon => 'Изпрати USDC в Polygon.';

  @override
  String get receiveBridgedUsdcAccepted => 'Приема се и bridged USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Ресто';

  @override
  String get activityNetworkFee => 'Мрежова такса';

  @override
  String get activityOtherOutputs => 'Други';

  @override
  String get activityNeedsAttention => 'Нужно е внимание';

  @override
  String get activityStatusCode => 'Код на статуса';

  @override
  String get activityNoLongerTracked => 'Вече не се следи';

  @override
  String get activityLegacyOrderNote =>
      'Kute вече не поддържа този доставчик, затова поръчката не се обновява. Детайлите показват последния статус, видян от Kute.';

  @override
  String get activityTrackExchange => 'Следи тази обмяна';

  @override
  String get activityViewOnBlockchain => 'Виж в блокчейна';

  @override
  String get searchIdlePrompt => 'Търси транзакции, Прогнози и Инвестиране';

  @override
  String get searchInvestingMarket => 'Пазар в Инвестиране';

  @override
  String get searchCryptoMarkets => 'Крипто пазари';

  @override
  String get activitySender => 'Подател';

  @override
  String get depositAddFailed =>
      'Bitcoin не можа да се добави в портфейла ти. Опитай отново.';

  @override
  String get receiveRequestFailed =>
      'Заявката за плащане не можа да се създаде. Опитай отново.';

  @override
  String get receiveDepositAddressFailed =>
      'Адресът за депозит не можа да се създаде. Опитай отново.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Другите монети могат да пристигнат само в портфейла за плащания. Превключи към него и опитай отново.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Тази монета и мрежа още не са достъпни за депозити. Избери друга.';

  @override
  String get activityStables => 'Стейбълкойни';

  @override
  String get activityBitcoinWallet => 'Bitcoin портфейл';

  @override
  String get activityNoBalancesYet => 'Още няма баланси';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count монети',
      one: '1 монета',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'линия на живо';

  @override
  String get activityToday => 'Днес';

  @override
  String get activityYesterday => 'Вчера';

  @override
  String activityRowBought(String name) {
    return 'Купено · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Продадено · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Спечелена · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Загубена · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Прогноза · $name';
  }

  @override
  String activityRowLong(String coin) {
    return 'Long $coin';
  }

  @override
  String activityRowShort(String coin) {
    return 'Short $coin';
  }

  @override
  String activityRowReduced(String coin) {
    return 'Намалена · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Ликвидирана · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'към $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'от $name';
  }

  @override
  String get activityRowDeposit => 'Депозит';

  @override
  String get activityRowWithdraw => 'Теглене';

  @override
  String get activityNoTransactionsYet => 'Още няма транзакции';

  @override
  String get activityDollar => 'Долар';

  @override
  String get activityBlock => 'Блок';

  @override
  String get activityTxHash => 'Tx хеш';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Очаква се депозит';

  @override
  String get activityDepositReceived => 'Депозитът е получен';

  @override
  String get activityApproved => 'Одобрено';

  @override
  String get activityProcessingEllipsis => 'Обработване…';

  @override
  String get usdAccountTab => 'Долари';

  @override
  String activityFromAmount(String amount) {
    return 'от $amount';
  }

  @override
  String get activityUnclaimed => 'Невзето';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Твоят портфейл';

  @override
  String get activityReference => 'Референция';

  @override
  String get activityDepositNetwork => 'Мрежа за депозит';

  @override
  String get activityReceiveNetwork => 'Мрежа за получаване';

  @override
  String get activityWithdrawalAddress => 'Адрес за теглене';

  @override
  String get activityExchangeId => 'ID на обмяната';

  @override
  String get activityInvoicePaidByCashApp => 'Фактурата е платена с Cash App';

  @override
  String get activityDeliveredTo => 'Доставено до';

  @override
  String get activityRefundAddress => 'Адрес за възстановяване';

  @override
  String get predictionsCryptoMarkets => 'Крипто пазари';

  @override
  String get activitySettling => 'Уреждане';

  @override
  String get activitySettled => 'Уредена';

  @override
  String activityAmountProfit(String amount) {
    return '$amount печалба';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount загуба';
  }

  @override
  String get activitySharesLowercase => 'дяла';

  @override
  String get activityTrade => 'Сделка';

  @override
  String get activityOutcome => 'Изход';

  @override
  String get activityBacked => 'Подкрепен';

  @override
  String get activityProfit => 'Печалба';

  @override
  String get activityLoss => 'Загуба';

  @override
  String get activityValueThen => 'Стойност тогава';

  @override
  String get activityChangeSince => 'Промяна оттогава';

  @override
  String get activityNerdData => 'Технически данни';

  @override
  String activityInputIndex(String index) {
    return 'Вход #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Изход #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain депозит';

  @override
  String get predictOrderBookUnavailable => 'Книгата с поръчки не е достъпна';

  @override
  String predictTradeYes(String price) {
    return 'Купи Да $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Купи Не $price';
  }

  @override
  String get predictInfoTab => 'Инфо';

  @override
  String get predictNewsTab => 'Новини';

  @override
  String get predictEndDate => 'Крайна дата';

  @override
  String get predictTbd => 'Предстои';

  @override
  String get predictPayoutPerShare => '\$1.00 / дял';

  @override
  String get predictJustNow => 'току-що';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'преди $minutesм';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'преди $hoursч';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'преди $daysд';
  }

  @override
  String get predictNoCommentsYet => 'Още няма коментари';

  @override
  String get predictAnonymousUser => 'Анонимен';

  @override
  String get betPlacedJustNow => 'направена току-що';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'направена преди $minutesм';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'направена преди $hoursч';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'направена преди $daysд';
  }

  @override
  String get polyChartBought => 'Купено';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change за последните $span';
  }

  @override
  String get betTbd => 'Предстои';

  @override
  String get betClosed => 'Затворен';

  @override
  String get betNow => 'Сега';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Портфейлът за Прогнози още не е готов. Опитай отново след малко.';

  @override
  String get homeNavPredictionsBalance => 'Баланс в Прогнози';

  @override
  String get homeNavMasterFingerprint => 'Главен пръстов отпечатък';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Постави 8-символния пръстов отпечатък на хардуерния си портфейл. Ще го намериш в настройките или менюто за самоличност на устройството.';

  @override
  String get homeNavDerivationPath => 'Път на деривация';

  @override
  String get homeNavEnter8HexCharacters => 'Въведи 8 hex символа';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Трябва да е точно 8 hex символа (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Банкова сметка';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Прогнозите не са достъпни тук';

  @override
  String get hwScanningForDevices => 'Търсене на устройства...';

  @override
  String get hwNoDevicesFound => 'Няма намерени устройства';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Намерени са $count устройства',
      one: 'Намерено е 1 устройство',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Търсене на $brand устройства...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Няма намерени $brand устройства';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Увери се, че Jade е включен и Bluetooth е активен.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Увери се, че Ledger е отключен и Bluetooth е активен.';

  @override
  String get hwJadeDevice => 'Устройство Jade';

  @override
  String get hwLedgerDevice => 'Устройство Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Анимиран';

  @override
  String get qrModeStatic => 'Статичен';

  @override
  String get qrSingleCode => 'Един QR код';

  @override
  String qrDensityBytes(int bytes) {
    return 'Плътност: $bytes байта';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR кода';
  }

  @override
  String get milestones => 'Постижения';

  @override
  String get milestoneFirstSatTitle => 'Първият ти sat';

  @override
  String get milestoneFirstSatSubtitle => 'Първият ти bitcoin пристигна.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Балансът ти надмина 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle => 'Балансът ти надмина 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Първо Lightning плащане';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Първото ти плащане през Lightning е направено.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Първи депозит в спестявания';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Първият ти депозит в спестявания е направен.';

  @override
  String get milestoneFirstPredictionTitle => 'Първа прогноза';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Първата ти прогноза е направена.';

  @override
  String get milestoneFirstWinTitle => 'Първа печеливша прогноза';

  @override
  String get milestoneFirstWinSubtitle =>
      'Първата ти прогноза изплати печалба.';

  @override
  String get accountYourCode => 'Твоят код';

  @override
  String get revealYourRecoveryPhrase => 'Покажи фразата за възстановяване';

  @override
  String get recoveryPhraseTitle => 'Фраза за възстановяване';

  @override
  String get writeTheseDown => 'Запиши ги';

  @override
  String wordsInOrderWarning(int count) {
    return '$count думи по ред. Всеки, който ги има, контролира портфейла ти.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Записах фразата си за възстановяване.';

  @override
  String get selectWallet => 'Избери портфейл';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Фразата за възстановяване не можа да се зареди.';

  @override
  String get settingsSupportAndFeedback => 'Поддръжка и обратна връзка';

  @override
  String get settingsRateTheApp => 'Оцени приложението';

  @override
  String get settingsLeaveAReview => 'Остави отзив';

  @override
  String get getHelpFromKuteTeam => 'Получи помощ от екипа на Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Отключване с Face ID или Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Споделяй данни за използването';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Помогни да подобрим Kute с данни за това как използваш приложението';

  @override
  String get settingsPickLightOrDarkBelow => 'Избери светла или тъмна по-долу';

  @override
  String get settingsReferralProgram => 'Програма за покани';

  @override
  String get hubReferrals => 'Покани';

  @override
  String get hubReferralsSubtitle => 'Покани приятели';

  @override
  String get hubSupportSubtitle => 'Получи помощ';

  @override
  String get hubSettingsSubtitle => 'Сигурност и още';

  @override
  String get settingsEarnAShareOfFees =>
      'Печели дял от това, което Kute изкарва от приятелите ти';

  @override
  String get settingsExportTransactions => 'Експорт на транзакции';

  @override
  String get settingsGeneratingReport => 'Изготвяне на отчета';

  @override
  String get settingsDone => 'Готово';

  @override
  String get autoLock => 'Автозаключване';

  @override
  String get autoLockImmediately => 'Веднага';

  @override
  String get autoLockAfterOneMinute => 'След 1 минута';

  @override
  String get autoLockAfterFiveMinutes => 'След 5 минути';

  @override
  String get changePinEnterCurrent => 'Въведи текущия си PIN';

  @override
  String get changePinCreateNew => 'Създай 6-цифрен PIN';

  @override
  String get changePinConfirmNew => 'Потвърди 6-цифрения PIN';

  @override
  String get settingsCustomElectrumNode => 'Собствен Bitcoin сървър';

  @override
  String get maximumClaimFee => 'Максимална такса за вземане';

  @override
  String get maximumClaimFeeExplanation =>
      'Задай колко най-много може да струва това вземане, в sats. Това е лимит на таксата, а не скорост на потвърждение. Ако нужната такса е по-висока, вземането ще спре.';

  @override
  String get depositActionWalletChanged =>
      'Портфейлът се смени. Отвори депозита отново, за да продължиш.';

  @override
  String get depositActionBusy => 'За този депозит вече има действие в процес.';

  @override
  String get depositActionWalletUnavailable =>
      'Портфейлът не е готов. Отключи приложението, изчакай малко и опитай отново.';

  @override
  String get depositActionInvalidDeposit =>
      'Този депозит не можа да се прочете. Опресни и опитай отново.';

  @override
  String get depositActionImmature => 'Този депозит още чака потвърждения.';

  @override
  String get depositActionRefundInProgress =>
      'За този депозит вече има възстановяване в процес.';

  @override
  String get depositActionInvalidFee =>
      'Максималната такса за вземане трябва да е над нула и по-малка от депозита.';

  @override
  String get depositAlreadyReceived =>
      'Този депозит вече е получен. Обновяваме баланса ти.';

  @override
  String get depositNoLongerPending =>
      'Този депозит вече не изчаква. Опресняваме статуса му.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Предложено по последната оферта от $sats sats плюс малък резерв.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Последната оферта за вземане беше $sats sats, което би изразходвало целия депозит. Можеш да изчакаш по-ниски такси или да го възстановиш.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Вземането може вече да е изпратено. Проверяваме статуса на депозита.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin е изпратен';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'До $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Портфейлът е архивиран';

  @override
  String get confirmationPinUpdated => 'PIN кодът е обновен';

  @override
  String get confirmationWalletRecovered => 'Портфейлът е възстановен';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Изпратено до $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Преместено в $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Разменено за $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Поръчката е изпълнена';

  @override
  String get confirmationWinningsClaimed => 'Печалбата е взета';

  @override
  String get guardQuoteRejected =>
      'Не успяхме да проверим този превод, затова нищо не е изпратено. Опитай отново.';

  @override
  String get guardAmountTooSmall =>
      'Този превод би загубил твърде много за такси, затова нищо не е изпратено. Опитай с по-голяма сума.';

  @override
  String get guardQuoteExpired =>
      'Тази цена изтече. Провери обновената сума и потвърди отново.';

  @override
  String get guardDepositTermsRejected =>
      'Депозитите в Инвестиране не са достъпни в момента. Нищо не е изпратено.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Адресът за теглене не можа да се провери, затова нищо не е изтеглено.';

  @override
  String get investingAccountNotReady =>
      'Акаунтът ти в Инвестиране още не е готов. Отвори Инвестиране веднъж и опитай отново.';

  @override
  String get invalidRecipientNothingSent =>
      'Невалиден адрес на получателя. Нищо не е изпратено.';

  @override
  String get walletSessionUnavailable =>
      'Не успяхме да проверим портфейла ти в момента, затова нищо не е изпратено. Опитай отново след малко.';

  @override
  String get ledgerErrorLocked =>
      'Твоят Ledger е заключен. Отключи го и опитай отново.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Отвори приложението $app на своя Ledger и опитай отново.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Инсталирай приложението $app на своя Ledger с Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Обнови приложението $app на своя Ledger с Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Отказа заявката на своя Ledger. Нищо не е изпратено.';

  @override
  String get ledgerErrorDataRejected =>
      'Твоят Ledger отказа тези данни. Провери типа адрес на портфейла или настройките на приложението на Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Тази заявка е твърде голяма за твоя Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Твоят Ledger прекъсна връзката преди одобрението. Нищо не е изпратено.';

  @override
  String get ledgerErrorWrongDevice => 'Този Ledger не съвпада с този акаунт.';

  @override
  String get ledgerErrorWrongSigner =>
      'Подписът от твоя Ledger не съвпада с този акаунт. Нищо не е изпратено.';

  @override
  String get ledgerErrorTimeout =>
      'Твоят Ledger не отговори навреме. Опитай отново.';

  @override
  String get ledgerErrorBusy =>
      'Твоят Ledger още обработва друга заявка. Първо я завърши.';

  @override
  String get ledgerErrorPermission =>
      'Разреши достъп до Bluetooth за Kute в Настройки, за да свържеш своя Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Нещо се обърка с твоя Ledger. Опитай отново.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Нещо се обърка с твоя Ledger (код $code). Опитай отново.';
  }

  @override
  String get ledgerTransportLabel => 'Свържи чрез';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Увери се, че твоят Ledger е отключен и свързан с USB кабел.';

  @override
  String get ledgerVenueIconsLabel => 'Работи с Hyperliquid и Polymarket';

  @override
  String get ledgerConnectTitle => 'Свържи Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Инвестиране';

  @override
  String get ledgerTabInvestingSemantics => 'Инвестиране, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Прогнози';

  @override
  String get ledgerTabPredictionsSemantics => 'Прогнози, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Инвестирай с този Ledger';

  @override
  String get ledgerPartialLoad => 'Някои баланси не можаха да се заредят';

  @override
  String get ledgerRetry => 'Опитай пак';

  @override
  String get ledgerBalanceUnavailable => 'Не е достъпно';

  @override
  String get ledgerInvestCta => 'Свържи Ledger, за да инвестираш';

  @override
  String get ledgerSetupTurnOnCta => 'Включи инвестирането';

  @override
  String get ledgerSetupTurnedOnTitle => 'Инвестирането е включено';

  @override
  String get ledgerSetupBodyPlain =>
      'Твоят Ledger може да държи и акаунтите ти за Инвестиране и Прогнози. Потвърди веднъж на устройството. След това всяка инвестиция и прогноза изисква одобрението ти там.';

  @override
  String get ledgerSetupStepCheck => 'Провери този Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Потвърди на Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Потвърди веднъж на своя Ledger, за да виждаш Инвестиране и Прогнози тук. Всяко действие пак изисква одобрението ти на устройството.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Първо включи инвестирането за този Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Прехвърляй пари между кеша и инвестиционния си баланс.';

  @override
  String get ledgerTransferToInvesting => 'Към инвестиционния баланс';

  @override
  String get ledgerTransferToCash => 'Към кеш';

  @override
  String get ledgerHlCash => 'Кеш';

  @override
  String get ledgerHlInvestingBalance => 'Инвестиционен баланс';

  @override
  String get ledgerActivityMergedShares => 'Обединени дялове';

  @override
  String get ledgerActivitySplitShares => 'Разделени дялове';

  @override
  String get ledgerFeeFree => 'Безплатно';

  @override
  String get ledgerFeeRelayerNote =>
      'Релеят на Kute плаща мрежовата такса в Polygon. Нищо не се удържа от тази сума.';

  @override
  String get ledgerHowThisWorks => 'Как работи';

  @override
  String get ledgerFundIntroLine =>
      'Одобряваш два пъти на своя Ledger. Средствата са готови след потвърждение от мрежата, обикновено до час.';

  @override
  String get ledgerPmFundIntroLine =>
      'Одобряваш два пъти на своя Ledger сега и още веднъж, когато bitcoin пристигне.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Потвърждаваш адреса за получаване и тегленето на своя Ledger. Bitcoin пристига след потвърждение от мрежата.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Потвърди своя Bitcoin адрес за получаване и тегленето на Ledger. Изваждането на пари от инвестиционния баланс може да изисква още едно потвърждение.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin пристига в твоя Ledger след потвърждение от мрежата.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Парите пристигат като кеш в акаунта ти в Инвестиране. Прехвърлянето им в инвестиционния баланс е отделна стъпка.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Пристига след потвърждение от мрежата.';

  @override
  String get ledgerSubmitPendingPlain => 'Изпратено. Още го потвърждаваме.';

  @override
  String get ledgerFundReviewProvider => 'Доставчик';

  @override
  String get ledgerPmFundGasTitlePlain => 'Мрежовите такси са покрити';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute плаща мрежовата такса за тази стъпка. Таксата за конвертиране е показана в офертата, преди да одобриш.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute плаща мрежовата такса за тази стъпка.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin пристига след потвърждение от мрежата. Това може да отнеме до час.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Изпратено. Пристига след потвърждение от мрежата.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger код $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Разширени';

  @override
  String get ledgerActivityEmpty => 'Още няма активност';

  @override
  String get ledgerSetupStepSave => 'Запази акаунта';

  @override
  String get ledgerSetupCompareAddress =>
      'Сравни този адрес с този на екрана на Ledger. Одобри на устройството само ако съвпадат.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Проверките с Bitcoin преди и след потвърждават, че един и същ Ledger и passphrase държат и двата акаунта.';

  @override
  String get ledgerFundBalanceLabel => 'Баланс';

  @override
  String get ledgerPositionsTitle => 'Позиции';

  @override
  String get ledgerInvestingEmpty => 'Още няма инвестиции';

  @override
  String get ledgerSideBuy => 'Купи';

  @override
  String get ledgerSideSell => 'Продай';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size на $price';
  }

  @override
  String get ledgerClaimCta => 'Свържи Ledger, за да вземеш';

  @override
  String get ledgerSellCta => 'Свържи Ledger, за да продадеш';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Този акаунт за Прогнози още не се поддържа в Kute. Можеш да го виждаш тук, но не и да действаш с него.';

  @override
  String get ledgerPmClaimable => 'Готово за вземане';

  @override
  String get polyAwaitingResult => 'Приключи · Резултат след няколко минути';

  @override
  String get polyAwaitingWon => 'Спечели';

  @override
  String get polyAwaitingLost => 'Приключи · Загубена';

  @override
  String get polyAwaitingResultSoon => 'Приключи · Очаква се резултатът';

  @override
  String get polyAwaitingWonSoon => 'Спечели';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Приключи · Резултат след около $minutes мин';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Приключи · Резултат след около $hours ч';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Приключи · Резултат след по-малко от минута';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Спечели · Готово за вземане след около $minutes мин';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Спечели · Готово за вземане след около $hours ч';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Спечели · Готово за вземане след по-малко от минута';

  @override
  String get ledgerSetupTitle => 'Инвестирай със своя Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Опитай отново';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Остави само Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Свързване с твоя Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Отвори приложението Bitcoin на своя Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Проверка на акаунта';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Отвори приложението Ethereum на своя Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Провери адреса на своя Ledger и одобри';

  @override
  String get ledgerSetupStepSaving => 'Запазване';

  @override
  String get ledgerAppAuthReason =>
      'Потвърди, че си ти, за да одобриш със своя Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Свържи своя Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Избери как твоят Ledger да се свърже с този телефон.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB кабел';

  @override
  String get ledgerApprovalScanningTitle => 'Търсим твоя Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Включи своя Ledger, отключи го и го дръж близо до телефона.';

  @override
  String get ledgerApprovalNoDevices => 'Още не е намерен Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Търси отново';

  @override
  String get ledgerApprovalConnectingTitle => 'Свързване';

  @override
  String get ledgerApprovalConnectingBody =>
      'Дръж своя Ledger отключен и наблизо.';

  @override
  String get ledgerUnlockStep => 'Отключи своя Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Въведи PIN кода на Ledger и докосни Опитай отново.';

  @override
  String get ledgerOpenAppStep => 'Отвори приложението Ethereum на своя Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Потвърди на Ledger, ако поиска да отвори приложението.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Отвори приложението Ethereum на своя Ledger и докосни Опитай отново.';

  @override
  String get ledgerInstallAppStep =>
      'Инсталирай приложението Ethereum на своя Ledger с Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Обнови приложението Ethereum на своя Ledger с Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Когато е готово, докосни Опитай отново.';

  @override
  String get ledgerCheckingAccountStep => 'Проверка на акаунта';

  @override
  String get ledgerCheckingAccountBody =>
      'Проверяваме дали този Ledger съвпада с този акаунт.';

  @override
  String get ledgerReviewTitle => 'Преглед';

  @override
  String get ledgerReviewBody =>
      'Провери детайлите. Нищо не се случва, докато не одобриш на своя Ledger.';

  @override
  String get ledgerReadableNote =>
      'Твоят Ledger показва тези детайли. Провери дали съвпадат, преди да одобриш.';

  @override
  String get ledgerOpaqueNote =>
      'Твоят Ledger показва код, а не детайлите. Провери детайлите тук, преди да одобриш.';

  @override
  String get ledgerApproveStep => 'Одобри на Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Провери заявката на своя Ledger и я одобри там.';

  @override
  String get ledgerSubmittingStep => 'Изпращане';

  @override
  String get ledgerSubmittingBody =>
      'Твоят Ledger одобри. Изпращаме заявката сега.';

  @override
  String get ledgerPendingStatus => 'Изпратено. Изчаква потвърждение.';

  @override
  String get ledgerPendingBody =>
      'Можеш да затвориш това. Продължаваме да проверяваме и никога не го изпращаме два пъти.';

  @override
  String get ledgerCheckStatus => 'Провери статуса';

  @override
  String get ledgerApprovalFailedTitle => 'Не е завършено';

  @override
  String get ledgerApproveAgain => 'Одобри отново';

  @override
  String get ledgerApprovalClose => 'Затвори';

  @override
  String get ledgerRejectedAfterSignature =>
      'Отказа заявка на своя Ledger. Провери активността си, преди да опиташ отново.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Твоят Ledger прекъсна връзката след одобрението. Провери активността си, преди да опиташ отново.';

  @override
  String get ledgerErrorCheckActivity =>
      'Нещо се обърка, след като твоят Ledger одобри. Провери активността си, преди да опиташ отново.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Потвърди, че си ти, за да продължиш.';

  @override
  String get ledgerErrorActionBlocked =>
      'Това действие още не е достъпно за Ledger акаунти.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Инвестиране е ограничено в региона, в който изглежда, че е интернет връзката ти. Ако не си там, провери настройките на VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Инвестиране временно не е достъпно. Опитай отново по-късно.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Този акаунт за Прогнози още не се поддържа в Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Детайлите се промениха. Прегледай ги отново, преди да одобриш.';

  @override
  String get ledgerErrorNonceRejected =>
      'Заявката изтече, преди да бъде приета. Одобри отново, за да опиташ пак.';

  @override
  String get ledgerErrorVenueRejected =>
      'Заявката не беше приета. Нищо не се промени в акаунта ти.';

  @override
  String get ledgerPriceUnavailable => 'Няма цена';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Налични: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Действие';

  @override
  String get ledgerSummaryAmount => 'Сума';

  @override
  String get ledgerSummaryMarket => 'Пазар';

  @override
  String get ledgerSummaryOutcome => 'Изход';

  @override
  String get ledgerSummaryShares => 'Дялове';

  @override
  String get ledgerSummaryMinProceeds => 'Получаваш поне';

  @override
  String get ledgerSummaryDestination => 'Дестинация';

  @override
  String get ledgerSummaryFrom => 'От';

  @override
  String get ledgerSummaryTo => 'До';

  @override
  String get ledgerSummarySide => 'Посока';

  @override
  String get ledgerSummarySize => 'Размер';

  @override
  String get ledgerSummaryLeverage => 'Ливъридж';

  @override
  String get ledgerSummaryPriceType => 'Цена';

  @override
  String get ledgerSummaryLimitPrice => 'Най-лоша цена';

  @override
  String get ledgerSummaryFeeRate => 'Ниво на таксата';

  @override
  String get ledgerSummaryBuilder => 'Получател на таксата';

  @override
  String get ledgerSellSlippageNote =>
      'Продава сега на най-добрата налична цена, най-много 5% под текущата най-добра цена купува.';

  @override
  String get ledgerSellTooSmall => 'Тази сума е твърде малка за продажба.';

  @override
  String get ledgerSold => 'Продадено';

  @override
  String get ledgerClaimTitle => 'Вземи печалбата';

  @override
  String get ledgerClaimSubtitle => 'Всяко вземане се одобрява на твоя Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Вземанията се одобряват по един пазар наведнъж.';

  @override
  String get ledgerClaimNotReady =>
      'Този резултат още не е окончателен. Опитай отново по-късно.';

  @override
  String get ledgerClaimRowSubmitted => 'Изпратено';

  @override
  String get ledgerClaimRowPending => 'Изчаква';

  @override
  String get ledgerClaimSubmitted =>
      'Вземането е изпратено. Средствата пристигат след потвърждение от мрежата.';

  @override
  String get ledgerWithdrawTitle => 'Изтегли към Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Изпраща кеша ти от Прогнози към Bitcoin акаунта на твоя Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Bitcoin акаунтът на твоя Ledger';

  @override
  String get ledgerWithdrawCta => 'Свържи Ledger, за да изтеглиш';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Първо направи тези средства достъпни за теглене. Това е отделно одобрение на твоя Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta =>
      'Направи средствата достъпни за теглене';

  @override
  String get ledgerWithdrawNotEnough =>
      'В този акаунт няма достатъчно кеш за тази сума.';

  @override
  String get ledgerUnwrapSummary => 'Направи средствата достъпни за теглене';

  @override
  String get ledgerUnwrapDone => 'Средствата са готови за теглене';

  @override
  String get ledgerTransferTitle => 'Прехвърли средства';

  @override
  String get ledgerMoveCta => 'Свържи Ledger, за да прехвърлиш';

  @override
  String get ledgerTransferDone => 'Средствата са прехвърлени';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Инвестирането с Ledger още не е достъпно. Твоят Ledger би показал код вместо детайлите, затова засега е изключено.';

  @override
  String get depositToTrade => 'Депозирай, за да инвестираш';

  @override
  String get depositToPredict => 'Депозирай, за да прогнозираш';

  @override
  String slipDepositIncoming(String amount) {
    return 'Депозитът пристига · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Парите ти са на път. Бутонът ще се отключи, когато пристигнат.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Другата ти поръчка още се поставя. Ще можеш да поставиш тази, когато приключи.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Другата ти прогноза още се поставя. Ще можеш да поставиш тази, когато приключи.';

  @override
  String get slipDepositAddMore => 'Добави още';

  @override
  String get slipDepositFailedNote =>
      'Депозитът ти не беше извършен. Можеш да депозираш отново.';

  @override
  String get ledgerOrderStepsNote =>
      'Твоят Ledger може да поиска до три одобрения: еднократно одобрение на таксата, ливъриджа и поръчката.';

  @override
  String get ledgerOrderMarketPrice => 'Пазарна';

  @override
  String get ledgerOrderTooSmall =>
      'Тази сума е под минималния размер на поръчка.';

  @override
  String get ledgerOrderFilled => 'Изпълнена';

  @override
  String get ledgerOrderPlaced => 'Поръчката е пусната';

  @override
  String get ledgerOrderCancelled => 'Поръчката е отменена';

  @override
  String get ledgerCancelOrderSummary => 'Отмени поръчката';

  @override
  String get ledgerCancelOrderCta => 'Свържи Ledger, за да отмениш';

  @override
  String get ledgerVerifyAddressTitle => 'Провери адреса на своя Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Твоят bitcoin отива на този адрес в $name. Одобри на своя Ledger само ако показва същия адрес.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Адрес за доставка';

  @override
  String get ledgerVerifyAddressButton => 'Провери на Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Провери своя Ledger. Одобри само ако адресът съвпада.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Адресът на твоя Ledger не съвпада. Нищо не е купено.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Този Ledger акаунт не може да покаже адреса си. Нищо не е купено.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Потвърди адреса на своя Ledger, за да купиш с Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Този превод не е достъпен в момента. Нищо не е изпратено.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Минимумът за този превод е $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Максимумът за този превод е $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Тази сума е под минимума за този превод.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Тази сума е над максимума за този превод.';

  @override
  String get routeAmountLiquidity =>
      'Тази сума е повече, отколкото маршрутът може да поеме в момента. Опитай с по-малка сума.';

  @override
  String get settlementExpiredNothingSent =>
      'Тази цена изтече, преди нещо да бъде изпратено. Нищо не е излязло от акаунта ти.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Цената изтече, докато одобряваше на своя Ledger. Нищо не е изпратено. Прегледай новата цена и одобри отново.';

  @override
  String get settlementRegistering => 'Изпратено. Регистрираме превода ти.';

  @override
  String get settlementFundingUnknownBody =>
      'Не успяхме да потвърдим дали преводът ти е излязъл. Проверяваме и няма да го изпратим отново.';

  @override
  String get withdrawalStillSettlingBody =>
      'Тегленето ти е изпратено и още се урежда. Следим го и няма да го изпратим отново.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'По-ранно теглене още се урежда, затова нищо ново не е изпратено. Опитай отново, когато приключи.';

  @override
  String get settlementBlockedPending =>
      'Предишен превод по този маршрут още се проверява. Опитай отново, когато бъде уреден.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Цената се промени, преди нещо да бъде изпратено. Нищо не е излязло от акаунта ти. Потвърди отново, за да продължиш.';

  @override
  String get ledgerFundInvestingTitle => 'Добави Bitcoin в Инвестиране';

  @override
  String get ledgerFundInvestingSubtitle => 'От твоя Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Твоят Ledger ще те помоли да потвърдиш $count пъти: първо адреса за възстановяване, после Bitcoin транзакцията.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Средствата не могат да се използват, докато Bitcoin мрежата не потвърди транзакцията. Това може да отнеме час или повече.';

  @override
  String get ledgerFundAmountLabel => 'Сума за изпращане';

  @override
  String get ledgerFundConnectCta => 'Свържи Ledger, за да инвестираш';

  @override
  String get ledgerFundApproveCta => 'Одобри на Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Свържи своя Ledger и отвори приложението Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Провери адреса за възстановяване на своя Ledger и го одобри';

  @override
  String get ledgerFundStepQuote => 'Взимане на цена';

  @override
  String get ledgerFundStepPrepare => 'Подготвяне на транзакцията';

  @override
  String get ledgerFundStepSign =>
      'Провери сумата и адреса на своя Ledger и одобри';

  @override
  String get ledgerFundStepBroadcast => 'Изпращане към Bitcoin мрежата';

  @override
  String get ledgerFundReviewRefund => 'Адрес за възстановяване';

  @override
  String get ledgerFundReviewExpires => 'Цената е валидна';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds с';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Провери дали адресът и сумата на твоя Ledger съвпадат с този екран, преди да одобриш.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin е изпратен';

  @override
  String get ledgerFundSentDetail => 'Изчакване на потвърждения.';

  @override
  String get ledgerFundInvalidAmount => 'Въведи валидна сума.';

  @override
  String get ledgerFundGenericError =>
      'Нещо се обърка. Нищо не е изпратено. Опитай отново.';

  @override
  String get ledgerFundQuoteFailed =>
      'Не успяхме да вземем цена. Нищо не е изпратено. Опитай отново.';

  @override
  String get ledgerFundBuildFailed =>
      'Не успяхме да подготвим тази транзакция. Нищо не е изпратено.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Подписаната транзакция не съвпада с прегледаната. Нищо не е изпратено.';

  @override
  String get ledgerFundAddressMismatch =>
      'Адресът на твоя Ledger не съвпада с този акаунт. Нищо не е изпратено.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Импортирай този Ledger отново, преди да прехвърляш средства с него.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Този превод не е достъпен в момента. Нищо не е изпратено.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Не успяхме да потвърдим дали това е изпратено. Провери Ledger акаунта си, преди да опиташ отново.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Изтегли към Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Тегленията към твоя Ledger още не са достъпни.';

  @override
  String get ledgerWithdrawAmountLabel => 'Сума за теглене';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Балансът ти не можа да се зареди.';

  @override
  String get ledgerWithdrawExceedsAvailable => 'Това е повече от наличното ти.';

  @override
  String get ledgerWithdrawConnectCta => 'Свържи Ledger, за да изтеглиш';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Провери адреса за получаване на своя Ledger и го одобри';

  @override
  String get ledgerWithdrawStepSend => 'Одобри превода на своя Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Изтегляш';

  @override
  String get ledgerWithdrawReviewReceive => 'Получаваш около';

  @override
  String get ledgerWithdrawReviewTo => 'Към твоя Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Тегленето е изпратено';

  @override
  String get ledgerPmFundExplainerTitle => 'Добави bitcoin в Прогнози';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Преди да започнеш, ето как работи това с твоя Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count одобрения на твоя Ledger',
      one: '1 одобрение на твоя Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Първо одобряваш bitcoin транзакцията. След като пристигне, одобряваш още веднъж, за да направиш средствата достъпни.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Bitcoin се нуждае от потвърждения';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Твоят bitcoin пристига, след като мрежата го потвърди. Обикновено това отнема от 10 до 60 минути.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Средствата не са използваеми веднага';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Докато не ги направиш достъпни на своя Ledger, средствата не могат да се използват за прогнози.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Създай моя акаунт за Прогнози';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Този Ledger още няма акаунт за Прогнози. Kute създава такъв, свързан с твоя Ledger. Не е нужно одобрение и няма такса.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Отметни полето по-горе, за да продължиш.';

  @override
  String get ledgerPmExplainerContinue => 'Продължи';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Изтегли към своя Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Наличният ти кеш се превръща в bitcoin и се изпраща на Ledger адрес, който потвърждаваш на устройството.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Тегленията към твоя Ledger още не са достъпни.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Отворените прогнози остават';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Може да се изтегли само наличен кеш. Първо продай или вземи прогноза, за да я включиш.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Имаш $count отворени прогнози. Те не могат да се изтеглят. Първо ги продай или вземи.',
      one:
          'Имаш 1 отворена прогноза. Тя не може да се изтегли. Първо я продай или вземи.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count одобрения на твоя Ledger',
      one: '1 одобрение на твоя Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Ако част от кеша ти се използва за прогнози, първо одобряваш освобождаването му. След това одобряваш превода.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Твоят Ledger показва код';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Пристига след потвърждения';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin е изпратен';

  @override
  String get ledgerPmFundSentDetail => 'Изчакване на потвърждения.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Конвертирането е изпратено';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Средствата ти са достъпни след потвърждение от мрежата.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Тегленето е изпратено';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Пристига след потвърждение от Orchestra и мрежата.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Твоят Ledger ще те помоли да одобриш два пъти сега: адреса за възстановяване, после bitcoin транзакцията. След като bitcoin пристигне, одобряваш още веднъж, за да направиш средствата достъпни.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Средствата не могат да се използват за прогнози, докато bitcoin не се потвърди и не ги направиш достъпни.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Първо се създава акаунтът ти за Прогнози. Не е нужно одобрение и няма такса.';

  @override
  String get ledgerPmFundConnectCta => 'Свържи Ledger, за да продължиш';

  @override
  String get ledgerPmFundStepPlan => 'Проверка на акаунта ти за Прогнози';

  @override
  String get ledgerPmFundStepQuote =>
      'Провери адреса за възстановяване на своя Ledger и го одобри. След това взимаме цена.';

  @override
  String get ledgerPmFundReviewAccount => 'Акаунт за Прогнози';

  @override
  String get ledgerPmFundReviewNextStep =>
      'След като bitcoin пристигне, направи средствата достъпни в Прогнози с още едно одобрение на Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Този акаунт за Прогнози не може да получава средства от твоя Ledger. Нищо не е изпратено.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Първо потвърди създаването на акаунта ти за Прогнози. Нищо не е изпратено.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Акаунтът ти за Прогнози още се създава. Опитай отново след минута. Нищо не е изпратено.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Един адрес не съвпадна с този Ledger. Нищо не е изпратено.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Не успяхме да прочетем акаунта ти за Прогнози. Нищо не е изпратено. Опитай отново.';

  @override
  String get ledgerPmMakeAvailableCta => 'Направи средствата достъпни';

  @override
  String get ledgerPmMakeAvailableTitle => 'Направи средствата достъпни';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Използвай пристигналите средства за прогнози';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Някои средства пристигнаха, но още не могат да се използват за прогнози.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Твоят bitcoin пристигна в акаунта ти за Прогнози. Още една стъпка го превръща в кеша, който прогнозите използват.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Твоят Ledger ще те помоли да одобриш веднъж. Показва код, а не детайлите, затова първо провери сумата тук.';

  @override
  String get ledgerPmMakeAvailableAmountLabel =>
      'Сума, която да стане достъпна';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Няма пристигнали средства, които чакат да станат достъпни.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Още проверяваме това конвертиране. Не е нужно да го одобряваш отново.';

  @override
  String get settlementOpenLedgerAccount => 'Отвори Ledger акаунта';

  @override
  String get routePausedBody =>
      'Това действие е на пауза засега. Балансите ти и чакащите преводи не са засегнати.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID не е достъпен в момента. Въведи PIN кода си за Kute, за да продължиш.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Пръстовият отпечатък не е достъпен в момента. Въведи PIN кода си за Kute, за да продължиш.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID на този телефон е променен. Въведи PIN кода си за Kute, за да продължиш.';

  @override
  String get stepUpDetailsChanged =>
      'Сумата, цената или дестинацията се промени след потвърждението ти. Провери детайлите и потвърди отново.';

  @override
  String get stepUpReviewAgain => 'Прегледай отново';

  @override
  String stepUpReasonSend(String amount) {
    return 'Потвърди изпращането на $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Потвърди прогноза за $amount';
  }

  @override
  String get stepUpReasonSell => 'Потвърди продажбата на позицията си';

  @override
  String stepUpReasonOrder(String market) {
    return 'Потвърди поръчката си за $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Потвърди депозита си от $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Потвърди тегленето си от $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Покажи фразата за възстановяване';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Превключи към $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Премахни този портфейл';

  @override
  String get stepUpReasonBiometrics => 'Промени биометричното отключване';

  @override
  String get removeWalletNotBackedUpTitle => 'Този портфейл не е архивиран';

  @override
  String get removeWalletNotBackedUpBody =>
      'Ако го премахнеш без 12-те си думи, не можеш да го върнеш.';

  @override
  String get removeWalletBackUpFirst => 'Първо архивирай';

  @override
  String get removeWalletAnyway => 'Премахни въпреки това';

  @override
  String get pendingIntentExpired =>
      'Поръчката ти в опашката изтече. Потвърди я отново, за да я пуснеш.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Потвърди $count поръчки за портфолиото си',
      one: 'Потвърди поръчката за портфолиото си',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Одобрението ти изтече. Пусни тази поръчка отново.';

  @override
  String get stepUpApprovalExpired =>
      'Одобрението ти изтече. Потвърди отново, за да продължиш.';

  @override
  String get feeUiEstimatedFee => 'Очаквана такса';

  @override
  String get feeUiYouReceiveAtLeast => 'Получаваш поне';

  @override
  String get feeUiShownBeforeYouConfirm => 'Показва се, преди да потвърдиш';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Включена в сумата, която получаваш';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Оценка. Точните такси се показват, преди да потвърдиш.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Удържа се от сумата, която изпращаш.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Такса на Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Включва отстъпката ти от $discount от приятел.';
  }

  @override
  String get feeUiUnavailable => 'Не е достъпно';

  @override
  String get feeUiEnterAnAmount => 'Въведи сума';

  @override
  String get feeUiCalculating => 'Изчисляване…';

  @override
  String get feeUiUnavailableRetry => 'Не е достъпно · Опитай пак';

  @override
  String get feeUiTotalUnavailable => 'Общата сума не е достъпна';

  @override
  String get feeUiExchangeFeeEstimate => 'Оценка на таксата за обмен';

  @override
  String get feeUiKuteFee => 'Такса на Kute';

  @override
  String get feeUiPolymarketFee => 'Такса на Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Очаквани постъпления след такси';

  @override
  String get feeUiConversionFeeEstimate => 'Оценка на таксата за конвертиране';

  @override
  String get feeUiBridgeWithdrawalFee => 'Такса за теглене през bridge';

  @override
  String get feeUiNetworkFee => 'Мрежова такса';

  @override
  String get feeUiBitcoinNetworkFee => 'Такса на Bitcoin мрежата';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Показва се на Ledger преди подписване';

  @override
  String get feeUiCoveredByRelayer => 'Покрита от релея';

  @override
  String get feeUiPaidFee => 'Платена такса';

  @override
  String get feeUiFeeRebate => 'Отстъпка от такса';

  @override
  String get feeUiPaidTradingFee => 'Платена такса за сделка';

  @override
  String get feeUiNotReportedInActivity => 'Не е отчетена в активността';

  @override
  String get feeUiProviderQuote => 'Оферта на доставчика';

  @override
  String get feeUiEntryHistoryUnavailable => 'Историята на входа не е достъпна';

  @override
  String get feeUiEntryCapitalUnavailable => 'Входният капитал не е достъпен';

  @override
  String get feeUiAvailableAfterSelling => 'Достъпно след продажба';

  @override
  String get feeUiVsHoldingBitcoin => 'спрямо държане на Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Позиция спрямо държане на Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Оценка · дневни цени на Bitcoin · преди такси';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Текуща позиция · дневни входни цени на Bitcoin · преди такси';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'По-добре от държане на Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'По-зле от държане на Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Включена в конвертирането. Може да има и мрежови такси и разлика в обменния курс.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'При изпълнение като taker. Таксите за maker може да са по-ниски.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Крайната такса зависи от цената на изпълнение.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Върху стойността на изпълнената сделка. Крайните такси може да варират. Отстъпките не се приспадат.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Таксата на платформата варира според пазара. Таксата на Kute е показана по-долу.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Включва всяка builder такса на Kute.';

  @override
  String get feeUiTransferFee => 'Такса за превод';

  @override
  String get feeUiNotQuotedByVenue => 'Не е посочена от платформата';

  @override
  String get coinLabelHint => 'Дай име на това';

  @override
  String get coinBlockHeight => 'Височина на блока';

  @override
  String get coinsEmptyHint =>
      'Монетите се показват тук, след като портфейлът се синхронизира.';

  @override
  String get coinLabelsLocal =>
      'Етикетите остават на това устройство. Фразата за възстановяване не ги възстановява.';

  @override
  String get coinLabelInheritedHint =>
      'Остави празно, за да се ползва етикетът на транзакцията.';

  @override
  String get coinLabelSaveFailed =>
      'Етикетът не можа да се запази. Опитай отново.';

  @override
  String get coinAddTransactionLabel => 'Етикет на транзакция';

  @override
  String get coinTransactionLabel => 'Етикет на транзакцията';

  @override
  String get coinDetails => 'Детайли за монетата';

  @override
  String get coinAddLabel => 'Етикет на монета';

  @override
  String get coinLabel => 'Етикет на монетата';

  @override
  String get coinOutput => 'Изход';

  @override
  String get coinSelection => 'Избор на монети';

  @override
  String get coinSelectionAutomatic => 'Автоматичен';

  @override
  String get coinSelectionHelp =>
      'Избери монетите за харчене. Не избирай нищо за автоматичен избор.';

  @override
  String get coinSelectionInsufficient =>
      'Избраните монети трябва да покриват плащането и мрежовата такса.';

  @override
  String get feeUiAddFundsToContinue => 'Добави средства, за да продължиш';

  @override
  String get feeUiPriceUnavailable => 'Няма цена';

  @override
  String get feeUiEstimateUnavailable => 'Няма оценка';

  @override
  String get feeUiVariesByMarket => 'Варира според пазара';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Достъпно след настройка на акаунта';

  @override
  String get feeUiChooseALargerAmount => 'Избери по-голяма сума';

  @override
  String get feeUiShownInCashApp => 'Показва се в Cash App';

  @override
  String get feeUiInsufficientBalance => 'Недостатъчен баланс';

  @override
  String get feeUiUpdatingBalance => 'Обновяване на баланса';

  @override
  String get feeUiBalanceUnavailable => 'Балансът не е достъпен';

  @override
  String get walletImportedConfirmation => 'Портфейлът е импортиран';

  @override
  String get errorCopyGeneric => 'Нещо се обърка. Опитай отново.';

  @override
  String get errorCopyOffline =>
      'Изглежда си офлайн. Провери връзката си и опитай отново.';

  @override
  String get errorCopyTimeout => 'Отне твърде дълго. Опитай отново.';

  @override
  String get errorCopyLocked => 'Първо отключи Kute и опитай отново.';

  @override
  String get errorCopyBusy =>
      'Портфейлът ти още се синхронизира. Опитай отново след малко.';

  @override
  String get errorCopyInsufficientFunds =>
      'Няма достатъчно средства за тази сума и мрежовата такса.';

  @override
  String get errorCopyInvalidInput => 'Провери въведеното и опитай отново.';

  @override
  String get sendAmountUnitTitle => 'Сума в';

  @override
  String get sendAmountUnitSubtitle =>
      'Избери единицата, в която да въвеждаш сумата.';

  @override
  String get sendUnitSats => 'Bitcoin, в sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Щатски долар';

  @override
  String get currencyNameEur => 'Евро';

  @override
  String get currencyNameBrl => 'Бразилски реал';

  @override
  String get currencyNameGbp => 'Британска лира';

  @override
  String get currencyNameChf => 'Швейцарски франк';

  @override
  String get chartToolTrendLine => 'Линия на тренда';

  @override
  String get chartToolLevel => 'Хоризонтално ниво';

  @override
  String get chartToolRay => 'Лъч';

  @override
  String get chartToolRectangle => 'Правоъгълник';

  @override
  String get chartToolFibonacci => 'Фибоначи корекция';

  @override
  String get chartToolText => 'Текстова бележка';

  @override
  String get chartToolHorizontalRay => 'Хоризонтален лъч';

  @override
  String get chartToolVerticalLine => 'Вертикална линия';

  @override
  String get chartToolExtendedLine => 'Удължена линия';

  @override
  String get chartToolParallelChannel => 'Паралелен канал';

  @override
  String get chartToolLongPosition => 'Long позиция';

  @override
  String get chartToolShortPosition => 'Short позиция';

  @override
  String get chartToolPriceRange => 'Ценови диапазон';

  @override
  String get chartToolDateRange => 'Период';

  @override
  String get chartToolDateAndPriceRange => 'Период и ценови диапазон';

  @override
  String get chartToolsButton => 'Инструменти';

  @override
  String get chartStyleTitle => 'Стил на графиката';

  @override
  String get hlAdvancedChart => 'Разширена графика';

  @override
  String get optionAdvancedChartSub => 'Чертежи и индикатори';

  @override
  String get optionAboutMarketSub => 'Статистика и книга с поръчки';

  @override
  String get optionAddMarginSub => 'По-далеч от ликвидация';

  @override
  String get optionPositionDetailsSub => 'Размер, вход и funding';

  @override
  String optionEndsOn(String date) {
    return 'Приключва $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Приключи $date';
  }

  @override
  String get optionHowItResolves => 'Как се определя резултатът';

  @override
  String get optionViewMarketSub => 'Графика и шансове';

  @override
  String get optionPredictionDetailsSub => 'Дялове и платена цена';

  @override
  String get optionProtectSellSub => 'Продай на своята цена';

  @override
  String get chartStyleCandles => 'Свещи';

  @override
  String get chartStyleHollow => 'Кухи свещи';

  @override
  String get chartStyleBars => 'Барове';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Линия';

  @override
  String get chartStyleArea => 'Площ';

  @override
  String get chartStyleBaseline => 'Базова линия';

  @override
  String get chartToolGroupLines => 'Линии';

  @override
  String get chartToolGroupShapes => 'Форми';

  @override
  String get chartToolGroupPositions => 'Позиции';

  @override
  String get chartToolGroupMeasure => 'Измерване';

  @override
  String get chartToolGroupNotes => 'Бележки';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Докосни графиката, за да поставиш: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Плъзни по графиката, за да начертаеш: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Плъзни дръжка, за да настроиш. Плъзни линията, за да я преместиш.';

  @override
  String get chartHintPickTool =>
      'Избери инструмент или докосни чертеж, за да го редактираш.';

  @override
  String get chartMoveOrderTitle => 'Премести поръчката';

  @override
  String get chartMoveOrderCta => 'Премести поръчката';

  @override
  String chartOrderMoved(String price) {
    return 'Поръчката е преместена на $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Поръчката не можа да се премести. Тя е там, където беше.';

  @override
  String get chartUndo => 'Отмени';

  @override
  String get chartRedo => 'Върни';

  @override
  String get chartDelete => 'Изтрий чертежа';

  @override
  String get chartMagnet => 'Прилепване към цените на свещите';

  @override
  String get chartNoteHint => 'Добави бележка към тази графика';

  @override
  String get chartEditNote => 'Редактирай бележката';

  @override
  String get chartNeutralColor => 'Неутрален цвят';

  @override
  String get chartUpColor => 'Зелен';

  @override
  String get chartDownColor => 'Червен';

  @override
  String get chartHighlightColor => 'Кехлибарен';

  @override
  String get chartVolume => 'Обем';

  @override
  String get chartLogScale => 'Логаритмична скала';

  @override
  String get chartVwapWindow => 'VWAP за показаните свещи';

  @override
  String get chartIndicators => 'Индикатори';

  @override
  String get chartInterval => 'Интервал';

  @override
  String get chartIntervalMinute => '1 минута';

  @override
  String get chartIntervalMinuteHint => 'Движения на живо';

  @override
  String get chartIntervalFiveMinutes => '5 минути';

  @override
  String get chartIntervalFiveMinutesHint => 'Колебанията днес';

  @override
  String get chartIntervalFifteenMinutes => '15 минути';

  @override
  String get chartIntervalFifteenMinutesHint => 'Последният ден';

  @override
  String get chartIntervalHour => '1 час';

  @override
  String get chartIntervalHourHint => 'Последните няколко дни';

  @override
  String get chartIntervalFourHours => '4 часа';

  @override
  String get chartIntervalFourHoursHint => 'Последните седмици';

  @override
  String get chartIntervalDay => '1 ден';

  @override
  String get chartIntervalDayHint => 'Последните месеци';

  @override
  String get chartIntervalWeek => '1 седмица';

  @override
  String get chartIntervalWeekHint => 'Дългосрочно';

  @override
  String get chartSelectTool => 'Избирай и редактирай чертежи';

  @override
  String get chartStopDrawing => 'Спри чертането';

  @override
  String get chartRemoveAllTitle => 'Премахни всички чертежи';

  @override
  String get chartRemoveAllBody =>
      'Всички чертежи на тази графика се премахват. Отмени ги връща, докато графиката е отворена.';

  @override
  String get chartRemoveAllCta => 'Премахни всички';

  @override
  String get portfolioPerformanceUnavailable => 'Представянето не е достъпно';

  @override
  String get portfolioStatRealized => 'Реализирани печалби';

  @override
  String get portfolioStatAmountPredicted => 'Сума в прогнози';

  @override
  String get portfolioStatCount => 'Прогнози';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares дяла на $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Преглед на прогнозата';

  @override
  String get ledgerBetMaxSpend => 'Максимален разход';

  @override
  String get ledgerBetMinShares => 'Минимум дялове преди такси';

  @override
  String get ledgerBetWorstPrice => 'Максимална цена';

  @override
  String get ledgerBetVerifyCash =>
      'Свържи Ledger, за да провериш баланса си в Прогнози и отворените поръчки.';

  @override
  String get ledgerBetCashUnavailable =>
      'Балансът ти в Прогнози и отворените поръчки не можаха да се проверят. Опитай отново.';

  @override
  String get ledgerBetInsufficientCash =>
      'Тази прогноза надвишава наличния ти кеш. Първо депозирай или направи пристигналите средства достъпни.';

  @override
  String get ledgerBetPending =>
      'Предишна прогноза още се потвърждава. Провери статуса ѝ, преди да направиш нова.';

  @override
  String get ledgerBetSubmitted => 'Прогнозата е изпратена';

  @override
  String get ledgerBetDetailsChanged =>
      'Детайлите на пазара или акаунта се промениха. Прегледай прогнозата отново.';

  @override
  String get ledgerBetUnavailable =>
      'Този Ledger акаунт още не може да прави прогнози.';

  @override
  String get ledgerBetCheckStatus => 'Провери статуса на прогнозата';

  @override
  String get chartPriceDelayed => 'Цената е със закъснение';

  @override
  String get chartMaxLeverage => 'Максимален ливъридж';

  @override
  String get chartInstrument => 'Инструмент';

  @override
  String get chartYourInvestment => 'Твоята инвестиция';

  @override
  String get chartBoughtAt => 'Купено на';

  @override
  String get chartSoldAt => 'Продадено на';

  @override
  String get chartManage => 'Управлявай';

  @override
  String get chartPositionSize => 'Размер на позицията';

  @override
  String get chartLeverage => 'Ливъридж';

  @override
  String get chartLiquidationPrice => 'Цена на ликвидация';

  @override
  String get chartYouHold => 'Държиш';

  @override
  String polyPosIfReaches(String side) {
    return 'Ако $side стигне';
  }

  @override
  String get polyPosWorthNow => 'Стойност сега';

  @override
  String get polyPosWorthThen => 'Стойност тогава';

  @override
  String get polyPosNow => 'Сега';

  @override
  String polyPosIfWins(String side) {
    return 'Ако $side спечели';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Задай продажба при $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'откакто купи при $price';
  }

  @override
  String get polyPosDragHint =>
      'Плъзни стрелката, за да видиш колко би струвало';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent от $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Твоята ср. $price';
  }

  @override
  String get chartNoData => 'Няма данни за графиката';

  @override
  String get ledgerBetPrepared =>
      'Харченето е разрешено. Прегледай прогнозата си, за да продължиш.';

  @override
  String get moveAddPredictions => 'Добави в Прогнози';

  @override
  String get moveAddInvesting => 'Добави в Инвестиране';

  @override
  String get moveWithdrawPredictions => 'Изтегли от Прогнози';

  @override
  String get moveWithdrawInvesting => 'Изтегли от Инвестиране';

  @override
  String get moveBuyBitcoin => 'Купи bitcoin';

  @override
  String get dollarDeposit => 'Депозит в Долари';

  @override
  String get dollarWithdrawal => 'Теглене в долари';

  @override
  String get moveSellBitcoin => 'Продай bitcoin';

  @override
  String get moveTransfer => 'Прехвърли пари';

  @override
  String get moveVerb => 'Премести';

  @override
  String get moveToBitcoin => 'Премести в Bitcoin';

  @override
  String get moveAdd => 'Добави';

  @override
  String get moveWithdraw => 'Изтегли';

  @override
  String get moveBuy => 'Купи';

  @override
  String get moveSell => 'Продай';

  @override
  String get moveFailure =>
      'Прехвърлянето не можа да завърши. Провери статуса му, преди да опиташ отново.';

  @override
  String get moveInvestingBalance => 'Твоят баланс в Инвестиране';

  @override
  String moveAmountArrived(String amount) {
    return '$amount пристигнаха в акаунта ти за плащания';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount изпратени до $name. Изчаква потвърждение.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транзакции',
      one: '1 транзакция',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Разреши харчене за прогнози';

  @override
  String get ledgerSummaryContracts => 'Разрешени договори';

  @override
  String get ledgerPmEnableShareTrading =>
      'Разреши продажба и прибиране на печалби';

  @override
  String get feeBitcoinNetwork => 'Bitcoin мрежа';

  @override
  String get feeLightningNetwork => 'Lightning плащане';

  @override
  String get feePredictions => 'Търговия с прогнози';

  @override
  String get feeConversion => 'Конвертиране на валута';

  @override
  String get feeApp => 'Такса на приложението';

  @override
  String get feeNoHistory => 'Няма такси за този период';

  @override
  String get feeTotalPaid => 'Общо такси';

  @override
  String feeShareOfTotal(String share) {
    return '$share% от общото';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транзакции',
      one: '1 транзакция',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Последните $count минути';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Под минималния размер на поръчката.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Минимумът е $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Всяка поръчка трябва да е поне $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount ще бъдат взети от баланса ти в Инвестиране.';
  }

  @override
  String get investingThinMarket =>
      'Този пазар е с ниска ликвидност в момента. Може да получиш по-лоша цена от показаната.';

  @override
  String get investingFeeApprovalFailed =>
      'Одобрението на таксата не завърши. Опитай отново.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Настройките на таксите в Инвестиране не можаха да се проверят. Опитай отново.';

  @override
  String get investingViewOrders => 'Виж поръчките';

  @override
  String get investingViewPositions => 'Виж позициите';

  @override
  String get investingBought => 'Купено';

  @override
  String get investingSold => 'Продадено';

  @override
  String get investingBalanceUpdating => 'Балансът ти ще се обнови след малко.';

  @override
  String get investingNoFillConfirmed => 'Няма потвърдено изпълнение';

  @override
  String get investingPartiallyClosed => 'Частично затворена';

  @override
  String get investingPositionClosed => 'Позицията е затворена';

  @override
  String get investingAmountClosed => 'Затворена сума';

  @override
  String get investingExitPrice => 'Цена на изход';

  @override
  String get investingProfitBeforeCosts =>
      'Печалба / загуба (преди такси и funding)';

  @override
  String get investingStillOpen => 'Още отворена';

  @override
  String get investingOrderAccepted => 'Поръчката е пусната';

  @override
  String get investingCloseOrderAccepted => 'Поръчката за затваряне е пусната';

  @override
  String get investingOrderPendingFill =>
      'Поръчката ти е приета. Може да се изпълнява постепенно. Можеш да я прегледаш или отмениш в Инвестиране.';

  @override
  String get investingCurrentPrice => 'Текуща цена';

  @override
  String get investingInsufficientBalance =>
      'Балансът не стига за тази сделка.';

  @override
  String get investingTradeRejected =>
      'Платформата отказа тази заявка. Прегледай поръчките си, преди да опиташ отново.';

  @override
  String get investingSubmissionUnknown =>
      'Платформата не е потвърдила резултата. Провери поръчките и баланса си, преди да опиташ отново.';

  @override
  String get betConfirmingWithVenue => 'Потвърждава се с Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Потвърждава се с платформата…';

  @override
  String get investingOrderNotPlaced =>
      'Поръчката не беше изпълнена. Нищо не е направено.';

  @override
  String get investingApprovalExpired =>
      'Одобрението изтече. Прегледай сделката и я одобри отново.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute ограничава ливъриджа до ${max}x в твоя регион.';
  }

  @override
  String get investingMarginMode => 'Режим на маржина';

  @override
  String get investingCrossMargin => 'Общ баланс';

  @override
  String get investingIsolatedMargin => 'Отделен баланс';

  @override
  String get investingReturnOnInvestment => 'Възвръщаемост';

  @override
  String get investingCollateral => 'Обезпечение';

  @override
  String get investingFundingPaid => 'Платен funding';

  @override
  String get investingFundingReceived => 'Получен funding';

  @override
  String get investingDepositsUnavailable =>
      'Депозитите в Инвестиране временно не са достъпни';

  @override
  String get investingWithdrawalsUnavailable =>
      'Тегленията от Инвестиране временно не са достъпни';

  @override
  String get betReceiptCost => 'Цена';

  @override
  String get betReceiptPayout => 'Изплащане при печалба';

  @override
  String get betReceiptUpdating => 'Крайните суми се обновяват.';

  @override
  String get betViewPrediction => 'Виж прогнозата';

  @override
  String get betSaleProceeds => 'Постъпления преди такси';

  @override
  String get betSaleReturn => 'Очаквана печалба / загуба преди такси';

  @override
  String get betAddFundsToPredict => 'Добави средства, за да прогнозираш';

  @override
  String get betMarketNotReady =>
      'Този пазар още не е отворен. Опитай отново след малко.';

  @override
  String get betSaleNoBuyers =>
      'В момента никой не купува този изход. Можеш да изчакаш или да запазиш дяловете си.';

  @override
  String get betSaleTooThin =>
      'Няма достатъчно купувачи на тази цена. Опитай с по-малка сума или изчакай.';

  @override
  String get betSaleBalanceChanged =>
      'Наличните ти дялове се промениха. Опресни позицията си и прегледай отново.';

  @override
  String get betMarketEndedReview =>
      'Този пазар приключи. Опресни позицията си, за да видиш наличните действия.';

  @override
  String get betApprovalRefresh =>
      'Одобрението ти не можа да се провери. Прегледай действието отново.';

  @override
  String get betActionNotCompleted =>
      'Това действие не завърши. Провери баланса и активността си, преди да опиташ отново.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Крипто';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Акции';

  @override
  String get investingCommodities => 'Стоки';

  @override
  String get investingIndices => 'Индекси';

  @override
  String get investingPrelaunch => 'Преди старта';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Ниска ликвидност';

  @override
  String get investingStats => 'Статистика';

  @override
  String investingAboutMarket(String name) {
    return 'За $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Държането на това струва около $amount на ден при текущата ставка.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'При текущата ставка тази позиция получава около $amount на ден, а това може да се превърне в разход.';
  }

  @override
  String get investingCancelled => 'Поръчката е отменена';

  @override
  String get investingAllCancelled => 'Поръчките са отменени';

  @override
  String get investingRecurringStopped => 'Поръчката е спряна';

  @override
  String get investingCancelUnconfirmed =>
      'Отмяната не е потвърдена. Провери отворените си поръчки, преди да опиташ отново.';

  @override
  String get investingOrderType => 'Тип поръчка';

  @override
  String get investingReference => 'Референция на поръчката';

  @override
  String get investingCloseRemainderNote =>
      'Балансът ти ще се обнови след малко. Провери отворените поръчки за оставаща поръчка за затваряне.';

  @override
  String get betSalePending => 'Статусът на продажбата изчаква';

  @override
  String get betSalePendingDetail =>
      'Още няма потвърдено изпълнение. Провери позициите и отворените си поръчки, преди да опиташ отново.';

  @override
  String get betClaimUpdating =>
      'Вземането е потвърдено. Кредитираната сума се обновява.';

  @override
  String get betClaimAdded => 'Добавено към баланса ти в Прогнози.';

  @override
  String get investingCancellationIncomplete =>
      'Някои поръчки не можаха да се разпознаят. Нищо не е отменено. Опресни поръчките си и опитай отново.';

  @override
  String get investingOrderCount => 'Поръчки';

  @override
  String get investingCancellationDetails =>
      'Вече изпълнените суми остават в акаунта ти.';

  @override
  String get betPreviousOrderChecked =>
      'Предишната поръчка е проверена. Прегледай поръчките и баланса си, преди да продължиш.';

  @override
  String get walletPortfolioAction => 'Портфолио';

  @override
  String get seeFullPortfolioAndActivity => 'Виж цялото портфолио и активност';

  @override
  String get walletActionsWalletChanged =>
      'Портфейлът се смени. Отвори менюто с действия отново, за да продължиш.';

  @override
  String get ledgerBuilderReviewEach =>
      'Прегледай всяка прогноза на своя Ledger. Настройка или несигурно изпращане поставя портфолиото на пауза.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Свържи своя Ledger, за да провериш наличните средства.';

  @override
  String get builderRunPaused =>
      'Портфолиото е на пауза. Прегледай статуса по-горе, преди да продължиш.';

  @override
  String get builderRunReviewRemaining => 'Прегледай оставащите прогнози';

  @override
  String get builderRunSummary => 'Изпращания на портфолиото';

  @override
  String get builderOrderStatusPending =>
      'Статусът на поръчката изчаква. Провери го, преди да продължиш.';

  @override
  String get investingTwapPending =>
      'Предишната ти поръчка по време може вече да се изпълнява. Новите поръчки по време са блокирани, докато статусът ѝ не стане ясен. Провери акаунта си в Hyperliquid, преди да продължиш.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Предишната поръчка по време е приета. Не е изпратена нова поръчка. Прегледай акаунта си, преди да пуснеш друга.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Предишната поръчка по време не е приета. Не е изпратена нова поръчка. Прегледай поръчката, преди да опиташ отново.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Прозорецът на предишната поръчка по време приключи и резултатът ѝ така и не беше потвърден. Не е изпратена нова поръчка. Провери акаунта си в Hyperliquid за изпълнения, преди да пуснеш друга.';

  @override
  String get investingTotal => 'Общо в Инвестиране';

  @override
  String get predictionsTotal => 'Общо в Прогнози';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount в отворени поръчки';
  }

  @override
  String get portfolioTabOpen => 'Отворени';

  @override
  String get portfolioTabOrders => 'Поръчки';

  @override
  String get portfolioTabStatistics => 'Статистика';

  @override
  String get portfolioBalanceDollars => 'Долари';

  @override
  String get portfolioRebalance => 'Ребалансиране';

  @override
  String get portfolioRebalanceMoving => 'Прехвърля се в USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Прехвърля се в USDB… отнема няколко минути';

  @override
  String get portfolioRebalanceHeldOrders => 'Задържано от отворени поръчки';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Запазено като маржин за отворени позиции';

  @override
  String get portfolioRebalanceBelowMinimum => 'Под минимума за прехвърляне';

  @override
  String get portfolioRebalanceNotNow =>
      'Не може да се прехвърли сега. Натиснете Ребалансиране, за да опитате отново.';

  @override
  String get sendMoreThanAvailable => 'Това е повече от наличното ти.';

  @override
  String get receiveRequestAmount => 'Поискай сума';

  @override
  String get sendRecentRecipients => 'Скорошни';

  @override
  String get sendClipboardAddressFound =>
      'В клипборда има адрес. Да го използваме ли?';

  @override
  String get useIt => 'Използвай';

  @override
  String get sendFailedTitle => 'Плащането не е изпратено';

  @override
  String get scannerCameraAccessOff =>
      'Достъпът до камерата е изключен. Отвори Настройки, за да го разрешиш.';

  @override
  String get openSettings => 'Отвори Настройки';

  @override
  String get sendChooseAccountFirst =>
      'Избери наличен акаунт, преди да изпратиш.';

  @override
  String get sendWaitForFee =>
      'Изчакай мрежовата такса, после прегледай плащането.';

  @override
  String get sendFeeEstimateFailed => 'Мрежовата такса не можа да се изчисли.';

  @override
  String get lightningInvoiceMemo => 'Плащане към потребител на Kute';

  @override
  String get sendEstimatedNetworkFee => 'Очаквана мрежова такса';

  @override
  String get searchInvestmentsHint => 'Търси инвестиции';

  @override
  String get searchPredictionsHint => 'Търси прогнози';

  @override
  String get assetDollars => 'Долари';

  @override
  String get moveSourceDollarsSubtitle => 'Плати с баланса си в Долари';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Дръж $device наблизо и отключен.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Отключи своя Jade';

  @override
  String get hwSignUnlockJadeBody => 'Въведи PIN кода си на устройството.';

  @override
  String get hwSignReadyTitle => 'Готово за изпращане';

  @override
  String get hwSignReadyBody =>
      'Устройството ти го подписа. Нищо не излиза от портфейла ти, докато не изпратиш.';

  @override
  String get hwSignSendingTitle => 'Изпращане на плащането';

  @override
  String get hwSignSendingBody =>
      'Отнема няколко секунди. Дръж приложението отворено.';

  @override
  String get usdSendTitle => 'Изпрати долари';

  @override
  String get usdSendPickCoin =>
      'Избери какво да получи. Доларите ти се конвертират по пътя.';

  @override
  String get usdSendAddressHint => 'Постави адреса на получателя';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Това не е $network адрес.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Дестинациите още се зареждат. Опитай отново след малко.';

  @override
  String get usdSendDestinationsUnavailable =>
      'В момента няма налични дестинации. Провери връзката си и опитай отново.';

  @override
  String usdSendMinimum(String amount) {
    return 'Най-малкото, което можеш да изпратиш, е $amount.';
  }

  @override
  String get usdSendNotEnough => 'Нямаш толкова долари.';

  @override
  String get usdSendFailed =>
      'Изпращането не успя. Доларите ти не са преместени.';

  @override
  String get receiveOneOffTag => 'еднократно плащане';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Изтича след $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Закъснелите депозити може да получат друга цена.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Грешна монета или мрежа? Парите ти може да се загубят.';

  @override
  String get receiveOneOffNewAddress => 'Вземи нов адрес';

  @override
  String get usdFlowStepCoin => 'Избери монета';

  @override
  String get usdSendAmountSubtitle => 'Колко долара изпращаш?';

  @override
  String get usdReceiveTitle => 'Получи долари';

  @override
  String get usdReceivePickCoin =>
      'Избери какво ти се изпраща. Пристига в доларите ти.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Монетите още се зареждат. Опитай отново след малко.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'В момента няма налични монети. Провери връзката си и опитай отново.';

  @override
  String get usdReceiveShareStep => 'Сподели това';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Изпращай само $asset в $network на този адрес.';
  }

  @override
  String get usdReceiveCreating => 'Настройваме адреса ти.';

  @override
  String get receiveAlsoAccepts => 'Приема също';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Монетите още се зареждат. Опитай отново след малко.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Избери какво ти се изпраща. Пристига като bitcoin.';

  @override
  String get receivePickNetwork => 'Коя мрежа?';

  @override
  String get betAdvancedSale => 'Разширена продажба';

  @override
  String get betSaleStatusChecked => 'Статусът на продажбата е проверен';

  @override
  String get betSaleStatusCheckedDetail =>
      'Прегледай позициите и отворените си поръчки, за да видиш резултата от продажбата.';

  @override
  String get betSoldConfirming => 'Продадено · потвърждава се';

  @override
  String get betSaleNotMatched =>
      'При твоята цена не останаха купувачи, затова нищо не е продадено. Дяловете ти са в безопасност.';

  @override
  String get betSaleFailedOnChain =>
      'Продажбата беше съпоставена, но не премина в мрежата. Дяловете ти все още са твои.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Продадени $sold от $total дяла по $price. $remaining дяла все още се продават на твоята цена.';
  }

  @override
  String get betSaleSettlingNote =>
      'Уреждане в мрежата. Балансът ти ще се обнови след малко.';

  @override
  String get betPlacingPrediction => 'Прогнозата се прави…';

  @override
  String get betMatchedConfirming => 'Съпоставено · потвърждава се';

  @override
  String get betSettingUpWallet => 'Настройване на портфейла ти за прогнози…';

  @override
  String get betSetupSlow =>
      'Акаунтът ти за Прогнози още се настройва. Това може да отнеме минута. Опитай отново след малко.';

  @override
  String get betSetupFailed =>
      'Акаунтът ти за Прогнози не успя да завърши настройката. Парите ти са в безопасност. Опитай отново.';

  @override
  String get betVenueBalanceRefused =>
      'Няма достатъчно наличност или разрешение за този пазар. Парите ти са в безопасност. Опитай с по-малка сума.';

  @override
  String get betVenueSettling =>
      'Polymarket все още уравнява предишна сделка по наличността ти. Парите ти са в безопасност. Опитай отново след малко.';

  @override
  String get betDepositStillConverting =>
      'Депозитът ти още се подготвя за използване. Опитай отново след малко.';

  @override
  String get betPreviousStillPlacing =>
      'Последната ти прогноза още се подава. Провери статуса ѝ след малко.';

  @override
  String get betApprovingSpend => 'Одобряване…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Купени $bought от $total дяла по $price. Нямаше повече продавачи на твоята цена, затова останалото не е купено.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Продадени $sold от $total дяла по $price. Нямаше повече купувачи на твоята цена, затова останалото не е продадено.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Купени $bought от $total дяла по $price. Останалото чака на твоята цена в Отворени поръчки.';
  }

  @override
  String get betBuyNotMatched =>
      'При твоята цена не останаха продавачи, затова нищо не е купено. Парите ти не са похарчени.';

  @override
  String get betBuyFailedOnChain =>
      'Прогнозата беше съпоставена, но не премина в мрежата. Парите ти не са похарчени.';

  @override
  String get sendAlsoSendsTo => 'Изпраща също до';

  @override
  String get ledgerSellOrderType => 'Тип поръчка';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Тези условия са фиксирани. Твоят Ledger преглежда и подписва точно тази поръчка.';

  @override
  String get betSharesToSell => 'Дялове за продажба';

  @override
  String get betPricePerShare => 'Цена на дял';

  @override
  String get betOrderDuration => 'Продължителност';

  @override
  String get betUntilCanceled => 'До отмяна';

  @override
  String get advancedFillsNow => 'Изпълнява се сега';

  @override
  String get advancedRests => 'Чака в книгата';

  @override
  String get betLimitOrderFilled => 'Лимитната поръчка е изпълнена';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Купени $shares дяла от $outcome на $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Изберете цена на стъпки от $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Изберете цена от $low до $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Най-малката поръчка тук е $count дяла.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count дяла в отворени поръчки';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Само $count дяла са свободни за продажба. Останалите са в отворените ви поръчки.';
  }

  @override
  String get ordersCancelAllTitle => 'Да се отменят ли всички поръчки?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Това премахва $count отворени поръчки:',
      one: 'Това премахва 1 отворена поръчка:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Запази поръчките';

  @override
  String get betOrderTypeRow => 'Вид поръчка';

  @override
  String get betReservedRow => 'Резервирано';

  @override
  String get betProceedsToPredictions => 'Към Прогнози';

  @override
  String get betYourPosition => 'Твоята позиция';

  @override
  String get betAdvancedSaleSellingAll => 'Продаваш цялата си позиция';

  @override
  String get moveWithdrawDestinationHint =>
      'Избери какво да пристигне в акаунта ти за плащания.';

  @override
  String get moveDestDollarsSubtitle => 'Към баланса ти в Долари';

  @override
  String get moveConversionOngoing => 'Конвертирането е в процес';

  @override
  String get quotedReceiveExpired =>
      'Този адрес е изтекъл. Не изпращай друго плащане. Провери Активност, ако плащането вече е направено.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Очаква се да получиш $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Акаунтът ти се смени. Затвори това и започни отначало.';

  @override
  String get onetimeRefundAddressTitle => 'Адрес за връщане';

  @override
  String get optionalLabel => 'По избор';

  @override
  String get quotedReceiveReturnsTo => 'Връща се към';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Върнато на $address в $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Потвърди теглене на $amount с мрежова такса до $fee. Максимално дебитиране: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Таксата за активиране в мрежата не можа да се провери. Опитай отново.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Таксата за активиране в мрежата се промени. Прегледай това теглене отново.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Остави 1 USDC налични за таксата за активиране в мрежата и опитай отново.';

  @override
  String get salProgressPreparing => 'Подготвям отговора ти…';

  @override
  String get salProgressReading => 'Чета въпроса ти…';

  @override
  String get salProgressConnecting => 'Свързвам детайлите…';

  @override
  String get salProgressWriting => 'Подреждам думите…';

  @override
  String get salProgressChecking => 'Проверявам детайлите…';

  @override
  String get receiveOwnRefundAddress =>
      'За възстановявания използвай адрес на собствен портфейл, който не изисква бележка или таг.';

  @override
  String get standingDepositsRefund => 'Поискай възстановяване';

  @override
  String get standingDepositsRefundRequested =>
      'Възстановяването е поискано. Още не е изпратено.';

  @override
  String get standingDepositsRefundNote =>
      'Върни този депозит на адрес, който контролираш, в изходната мрежа. Може да има мрежови такси.';

  @override
  String get standingDepositsOperatorRefund =>
      'За връщането на този депозит е нужна помощ от доставчика.';

  @override
  String get standingDepositsUnknownRefund =>
      'Статусът на възстановяването се проверява. Не изпращай нова заявка.';

  @override
  String get activityNeedsReturn => 'Нужно е връщане';

  @override
  String get activityReturnRequested => 'Връщането е поискано';

  @override
  String get betOrderAcceptedPendingFill =>
      'Поръчката е приета. Провери позициите и отворените си поръчки за изпълнението.';

  @override
  String get betAccountUnavailable =>
      'Акаунтът ти за Прогнози не можа да се провери. Опресни Прогнози и опитай отново.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket не е достъпен. Провери връзката си и опитай отново.';

  @override
  String get betConnectionSlowNotSent =>
      'Връзката ти е бавна и тази поръчка не беше изпратена.';

  @override
  String get betFeesUnavailable =>
      'Таксите за търговия не можаха да се проверят. Опресни оценката и опитай отново.';

  @override
  String get betMarketUnavailable =>
      'Този пазар не е готов да приеме тази поръчка. Опресни пазара и опитай отново.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket отказа формата на поръчката. Не е пусната поръчка.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Няма достатъчно налични дялове на тази цена. Опитай с по-малка сума или изчакай.';

  @override
  String get betSideMismatchStopped =>
      'Поръчката не съвпадна с избраната от вас страна, затова нищо не беше направено. Проверете избора си и опитайте отново.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'В момента при тази цена може да се изпълни до $amount. Нищо не е купено. Опитайте с тази сума или по-малко.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Цената се премести на $price, над вашия лимит от $limit, затова нищо не е купено. Опитайте отново на новата цена.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'До $price за дял';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Опитай пак при $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Цената се премести на $price, под вашия лимит от $limit, затова нищо не е продадено. Опитайте отново на новата цена.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Инвестиране и Прогнози';

  @override
  String get walletsEvmKey => 'Ключ за Инвестиране и Прогнози';

  @override
  String get walletsInvestingAccount => 'Акаунт за Инвестиране';

  @override
  String get walletsInvestingAccountNote =>
      'Средствата ти в Инвестиране в Hyperliquid са на този адрес. Това е адресът на ключа ти за Инвестиране и Прогнози. Безопасно е за споделяне. Не дава достъп до средствата ти.';

  @override
  String get walletsPredictionsWallet => 'Портфейл за Прогнози';

  @override
  String get walletsPredictionsWalletNote =>
      'Средствата ти в Прогнози са в този смарт портфейл в Polymarket, контролиран от ключа ти за Инвестиране и Прогнози. Безопасно е за споделяне. Не дава достъп до средствата ти.';

  @override
  String get walletsEvmNotSetUp => 'Още не е настроен';

  @override
  String get walletsEvmFormatStandard => 'Стандартен формат';

  @override
  String get walletsEvmFormatLegacy => 'По-стар формат';

  @override
  String get walletsPrivateKey => 'Частен ключ';

  @override
  String get walletsPrivateKeyWarning =>
      'Всеки с този ключ контролира средствата ти в Инвестиране и Прогнози. Никога не го споделяй.';

  @override
  String get walletsShowPrivateKey => 'Покажи ключа';

  @override
  String get walletsPrivateKeyCopied =>
      'Ключът е копиран. Клипбордът се изчиства след 60 секунди.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Ключът не можа да се прочете. Опитай отново.';

  @override
  String get settingsNotifications => 'Известия';

  @override
  String get settingsNotificationsOn => 'Вкл.';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Изкл. · Докосни, за да включиш';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Изкл. · Включи ги в Настройки на устройството';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Включи известията за Kute в приложението Настройки на устройството си.';

  @override
  String get buyUnavailableTitle => 'Покупката не е достъпна';

  @override
  String get buyUnavailableBody =>
      'В момента няма налични доставчици за покупка.';

  @override
  String get capabilityComingSoon => 'Очаквайте скоро.';

  @override
  String get capabilityRegionRestricted =>
      'Тази функция е ограничена в региона, в който изглежда, че е интернет връзката ти. Ако не си там, провери настройките на VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Обнови Kute до последната версия, за да използваш тази функция.';

  @override
  String get capabilityDeviceRestricted =>
      'Тази функция не е достъпна на това устройство.';

  @override
  String get capabilityAccountRestricted =>
      'Тази функция още не е достъпна за твоя акаунт.';

  @override
  String get capabilityCountryUnknown =>
      'Kute не можа да провери региона ти. Опитай отново.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute не можа да провери наличността. Опитай отново.';

  @override
  String get capabilityOfflineGrace =>
      'В момента Kute не може да бъде достигнат. Това все още е налично според последната ви проверка.';

  @override
  String get capabilityUnavailable =>
      'Тази функция в момента не е достъпна в Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Ливъридж над ${maxLeverage}x не е достъпен в твоя регион.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider е ограничен в региона, в който изглежда, че е интернет връзката ти. Ако не си там, провери настройките на VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Наличността при $provider не можа да се провери. Опитай отново.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Търговията не е достъпна в твоя регион.';

  @override
  String get gateNotAvailableFromConnection => 'Не е достъпно от тази връзка';

  @override
  String get gatePredictionsUnavailable => 'Прогнозите не са достъпни';

  @override
  String get gateInvestingUnavailable => 'Инвестиране не е достъпно';

  @override
  String get capabilityRegionTitle => 'Не е достъпно в твоя регион';

  @override
  String get capabilityNotAvailableNow => 'В момента не е достъпно';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Не е достъпно в $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ако не си там, провери настройките на VPN.';

  @override
  String get checkConnection => 'Провери връзката';

  @override
  String get gateUnavailableTitle => 'Не е достъпно';

  @override
  String get ledgerInvestingUnavailable =>
      'Инвестирането с Ledger в момента не е достъпно.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Прогнозите с Ledger в момента не са достъпни.';

  @override
  String get salActionUnavailable => 'Това действие не е достъпно.';

  @override
  String get salPredictionMarketUnavailable =>
      'Този пазар за прогнози не е достъпен.';

  @override
  String get salMarketUnavailable => 'Този пазар не е достъпен.';

  @override
  String get salOpenFromOrder =>
      'Отвори Питай Sal от поръчката, за да използваш тази функция.';

  @override
  String get salCouldNotOpenMarket =>
      'Пазарът не можа да се отвори. Опитай отново.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Неподдържан или невалиден формат на адреса';

  @override
  String get errorCopyDepositTermsChanged =>
      'Условията за депозит се промениха. Опитай отново.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Условията за многократен депозит се промениха. Използвай еднократен адрес за депозит.';

  @override
  String get errorCopyFeesUnavailable =>
      'Таксите не можаха да се заредят. Опитай отново.';

  @override
  String get errorCopyWalletNameLength =>
      'Въведи име на портфейла до 60 символа.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Избери поддържан тип Bitcoin адрес.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Въведи валидна фраза за възстановяване от 12 думи.';

  @override
  String get feeUiEstimatedFees => 'Очаквани такси';

  @override
  String get feeUiNetworkActivation => 'Активиране в мрежата';

  @override
  String get feeUiNetworkActivationUpTo => 'Активиране в мрежата (до)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Настройките на таксите не са достъпни';

  @override
  String get fillExecutionPrice => 'Цена на изпълнение';

  @override
  String get fillDirection => 'Посока';

  @override
  String get fillId => 'ID на изпълнението';

  @override
  String get ledgerTotalWithdrawal => 'Общо теглене';

  @override
  String get hlFillLiquidated => 'Позицията е ликвидирана';

  @override
  String get hlFillBoughtAsset => 'Купен актив';

  @override
  String get hlFillSoldAsset => 'Продаден актив';

  @override
  String get hlFillOpened => 'Отворена позиция';

  @override
  String get hlFillClosed => 'Затворена позиция';

  @override
  String get hlFillReversed => 'Обърната позиция';

  @override
  String get hlFillAdded => 'Добавено към позицията';

  @override
  String get hlFillReduced => 'Намалена позиция';

  @override
  String get hlFillTradeFilled => 'Сделката е изпълнена';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нови известия',
      one: '1 ново известие',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Твоите известия';

  @override
  String get notificationsLoadFailedRetry =>
      'Известията не можаха да се заредят. Опитай пак';

  @override
  String get notificationsEmpty =>
      'Тук се показват приключилите прогнози и затварящите сделки.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Сделките не можаха да се опреснят. Опитай пак';

  @override
  String poweredByProvider(String provider) {
    return 'С технологията на $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Работим усилено, за да донесем $title в Kute. Очаквай скоро!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount пристигат · депозитът се обработва';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount излизат · тегленето се обработва';
  }

  @override
  String get btcPredictPriceToBeat => 'Цена за надминаване';

  @override
  String get liveBadge => 'На живо';

  @override
  String get addWalletCreateNew => 'Създай нов портфейл';

  @override
  String get addWalletCreateNewSubtitle =>
      'Мигновена настройка за ежедневни плащания.';

  @override
  String get addWalletRecover => 'Възстанови портфейл';

  @override
  String get addWalletRecoverSubtitle => 'Възстановяване с 12/24 seed думи.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Air-gapped устройство за подписване, направи си сам';

  @override
  String get addWalletKruxSubtitle =>
      'Air-gapped устройство за подписване с отворен код';

  @override
  String get addWalletOther => 'Друг портфейл';

  @override
  String get addWalletOtherSubtitle => 'QR код, файл или поставяне';

  @override
  String get addWalletTrackSubtitle =>
      'Следи всеки Bitcoin адрес (само преглед).';

  @override
  String addWalletImportDevice(String device) {
    return 'Импортирай $device';
  }

  @override
  String get addWalletImportWallet => 'Импортирай портфейл';

  @override
  String get btcSetupSubtitle =>
      'Създай нов портфейл или възстанови такъв, който вече имаш.';

  @override
  String get btcSetupCreateSubtitle =>
      'Отделен портфейл с нова фраза за възстановяване от 12 думи.';

  @override
  String get btcSetupRecoverTitle => 'Възстанови с 12 думи';

  @override
  String get btcSetupRecoverSubtitle =>
      'Възстанови Bitcoin портфейла си с неговата фраза за възстановяване.';

  @override
  String get btcSetupUnlockFirst => 'Отключи Kute, преди да добавиш портфейл.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoin портфейлът не можа да се създаде. Провери името и опитай отново.';

  @override
  String get btcSetupCreateTitle => 'Създай Bitcoin портфейл';

  @override
  String get btcSetupCreateBody =>
      'Изпращай и получавай Bitcoin с отделна фраза за възстановяване от 12 думи.';

  @override
  String get btcSetupBackupTitle => 'Архивирай своите 12 думи';

  @override
  String get btcSetupBackupBody =>
      'Запиши ги на сигурно място. Трябват ти, за да възстановиш този портфейл.';

  @override
  String get btcSetupCreateOrRecover => 'Създай или възстанови с 12 думи';

  @override
  String get kuteTagline01 =>
      'Старата система не е създадена за теб. Затова създадохме нова.';

  @override
  String get kuteTagline02 =>
      'Те направиха парите сложни. Ние ги направихме прости.';

  @override
  String get kuteTagline03 =>
      'Не ти трябва разрешение, за да градиш богатство.';

  @override
  String get kuteTagline04 => 'Твоите пари. Твоето бъдеще. Твоите правила.';

  @override
  String get kuteTagline05 =>
      'Притежавай малко днес. Притежавай бъдещето си утре.';

  @override
  String get kuteTagline06 =>
      'Спри да наемаш бъдещето си. Започни да го притежаваш.';

  @override
  String get kuteTagline07 => 'Бъдещето принадлежи на тези, които го градят.';

  @override
  String get kuteTagline08 => 'Не изоставаш. Тепърва започваш.';

  @override
  String get kuteTagline09 => 'Големите неща започват от малко.';

  @override
  String get kuteTagline10 => 'Най-трудното е да започнеш. Ти вече го направи.';

  @override
  String get kuteTagline11 =>
      'По-светлите дни няма да дойдат сами. Ти ги градиш.';

  @override
  String get kuteTagline12 =>
      'Най-доброто време да започнеш беше вчера. Второто най-добро е сега.';

  @override
  String get splashTagline => 'Промяната започва от теб';

  @override
  String get shareCodeTitle => 'Покани приятели и печелете заедно';

  @override
  String get shareCodeStartUsing => 'Започни да използваш Kute';

  @override
  String get shareCodeSettingUp => 'Настройваме кода ти…';

  @override
  String get shareCodeTimedOut =>
      'Кодът ти се създава. Можеш да го намериш по всяко време в Настройки → Програма за покани.';

  @override
  String get referrerCaptureInvalid =>
      'Не успяхме да проверим кода ти за покана. Въведи го ръчно, ако имаш такъв.';

  @override
  String get referrerCodeNotFound =>
      'Не открихме този код. Провери отново с приятеля си.';

  @override
  String get referrerCodeNetwork =>
      'Кодът не можа да се провери. Провери връзката си и опитай отново.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Покана от партньор $tier';
  }

  @override
  String get referrerGotCode => 'Имаш код от приятел?';

  @override
  String get referrerCodeAdded => 'Кодът е добавен';

  @override
  String get referrerAddLater =>
      'Можеш да го добавиш и по-късно от Настройки → Програма за покани (до 7 дни).';

  @override
  String get referrerSkip => 'Пропусни, нямам код';

  @override
  String get recoverBtcFailed =>
      'Bitcoin портфейлът не можа да се възстанови. Провери 12-те думи и опитай отново.';

  @override
  String get recoverOriginalAddressType => 'Оригинален тип адрес';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Избери типа, използван от портфейла, който възстановяваш.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Адресите започват с $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Създаден на $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Открит на това устройство. Провери дали балансът изглежда правилно, преди да възстановиш.';

  @override
  String get recoverOlderVersionSection => 'От по-стара версия на този телефон';

  @override
  String get recoverOlderVersionWallet => 'Портфейл от по-стара версия';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Отваря се с ПИН кода, използван от тази версия';

  @override
  String get recoverOlderVersionIcloud => 'Запазено в iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Въведете ПИН кода, използван от тази версия';

  @override
  String get recoverOlderVersionFailed =>
      'Това копие не можа да бъде възстановено.';

  @override
  String get restoreRescueOfferBody =>
      'Копия на портфейлите ви от по-стара версия на Kute все още са на този телефон. Да ги използваме вместо да започнем отначало?';

  @override
  String get restoreRescueOfferConfirm => 'Използвай запазените копия';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Потвърди, за да отвориш $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Създай нов портфейл';

  @override
  String get btcSetupWalletNameHint => 'Име на портфейла';

  @override
  String get salControlUnavailable =>
      'Тази функция не е достъпна на този екран.';

  @override
  String get salChatWith => 'Чат със Sal';

  @override
  String get salUnavailable => 'Sal не е достъпен в момента.';

  @override
  String get salDisclaimer =>
      'Фактическа информация от AI. Не е инвестиционен съвет.';

  @override
  String get salAskQuestionHint => 'Задай въпрос';

  @override
  String get salStopResponse => 'Спри отговора';

  @override
  String get salSendQuestion => 'Изпрати въпроса';

  @override
  String get salPrivateDetailsRemoved => 'Личните данни са премахнати';

  @override
  String get salPrivateInputBlocked =>
      'Премахни личните данни, като адреси на портфейли, фрази за възстановяване, имейл адреси или суми от личните ти акаунти, и задай общ въпрос.';

  @override
  String get salAlreadyAccepted =>
      'Този въпрос вече е приет. Не е използван още един въпрос от дневния ти лимит.';

  @override
  String get salResponseStopped => 'Отговорът е спрян.';

  @override
  String get salResponseStoppedEarly => 'Отговорът е спрян преди края.';

  @override
  String get salResetNextDaily => 'при следващото дневно нулиране';

  @override
  String salResetAt(String time, String day, String month) {
    return 'в $time на $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Използва въпросите си за днес. Лимитът ти се нулира $reset. Все още можеш да търсиш пазари.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'след около $minutes минути';
  }

  @override
  String get salRetryInAMinute => 'след около минута';

  @override
  String get salRetryInAMoment => 'след малко';

  @override
  String salRateLimited(String when) {
    return 'Засега достигна лимита си за въпроси. Попитай отново $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Съжалявам, не успях да събера отговора точно сега. Можеш ли да го зададеш по друг начин?';

  @override
  String get salStubReceiveLightning =>
      'В Kute докосни Получи и избери портфейла за плащания. Можеш да споделиш Lightning адреса му или QR кода. За да поискаш конкретна сума, отвори „Още опции“, избери „Поискай конкретна сума“, въведи сумата и докосни „Създай заявка“. Сподели заявката или QR кода с подателя. Обикновен Bitcoin акаунт, хардуерен акаунт или акаунт само за наблюдение получава on-chain. Избери портфейла за плащания, за да получаваш през Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'В Kute докосни Получи и избери акаунта, който да получи Bitcoin. Сподели Bitcoin адреса му или QR кода с подателя. Портфейлът за плащания поддържа и Lightning. Обикновен Bitcoin акаунт получава директно on-chain.';

  @override
  String get salStubSendBuy =>
      'В Kute докосни Получи, за да получиш Bitcoin от друг портфейл. За да купиш, докосни Покупка в Начало и следвай стъпките за покупка с Cash App. За да изпратиш, докосни Изпрати, избери акаунта източник, въведи сумата, после сканирай или постави получателя в „Изпрати до“. Прегледай дестинацията и таксата и потвърди плащането. Обикновените Bitcoin акаунти изпращат on-chain. Портфейлът за плащания поддържа и Lightning. Отварянето на позиция в bitcoin в Инвестиране не поставя Bitcoin в портфейл.';

  @override
  String get salStubWallets =>
      'Kute има портфейл за плащания за Bitcoin и Lightning. В Добави акаунт „Bitcoin портфейл“ създава отделен on-chain акаунт с нова фраза за възстановяване от 12 думи или възстановява съществуваща фраза. Архивът му се показва отделно във фразите за възстановяване. Акаунтите само за наблюдение следят Bitcoin, без да пазят ключове за подписване. Пази всички думи за възстановяване в тайна и ги въвеждай само в екрана за възстановяване на портфейла, никога в Sal.';

  @override
  String get salStubLimitOrder =>
      'Лимитната поръчка задава най-високата цена, която ще платиш при покупка, или най-ниската, която ще приемеш при продажба. Може да се изпълни частично или да остане неизпълнена, ако пазарът не достигне тази цена.';

  @override
  String get salStubLeverage =>
      'Ливъриджът създава експозиция, по-голяма от маржина, който поддържа позицията. Той увеличава и печалбите, и загубите. Ликвидация може да настъпи, когато маржинът вече не покрива изискването за поддържане на пазара.';

  @override
  String get salStubFunding =>
      'Безсрочните договори (perps) нямат падеж. Плащанията по funding между long и short позициите помагат цената на договора да остава близо до референтната цена. Ставката и кой плаща може да се променят.';

  @override
  String get salStubRecoveryPhrase =>
      'Фразата за възстановяване може да върне достъпа до портфейл. Всеки, който я има, може да контролира портфейла. Пази я в тайна и никога не я поставяй в Sal или в чат с поддръжката.';

  @override
  String get salStubApy =>
      'APY описва годишна доходност, която включва сложна лихва. Показаната ставка може да се промени и не гарантира бъдеща доходност.';

  @override
  String get salStubPredictionMarket =>
      'Пазарът за прогнози търгува договори, свързани с определено събитие. Публикуваните правила на пазара определят резултата. Цените отразяват търговската активност и не са гаранция за изхода.';

  @override
  String get salStubStocksPerps =>
      'Акцията представлява собственост в компания. Безсрочният договор е дериватив без падеж и може да носи риск от funding и ликвидация. Безсрочен договор, свързан с акция, не дава собственост върху акциите на компанията.';

  @override
  String get salStubOffline =>
      'Sal не може да вземе текуща публична информация в момента. Опитай отново след малко. Все още можеш да зададеш общ въпрос за типовете поръчки, ливъриджа или пазарите за прогнози.';

  @override
  String get salStubLiveUnavailable => 'Информацията на живо не е достъпна.';

  @override
  String searchNoResultsFor(String query) {
    return 'Няма резултати за „$query“';
  }

  @override
  String get searchTypeToSearchMarkets => 'Пиши, за да търсиш пазари';

  @override
  String get searchMarketsHint => 'Търси пазари';

  @override
  String get searchYourWallet => 'Търси в портфейла си';

  @override
  String get searchNoMatchingActivity => 'Няма съвпадаща активност';

  @override
  String searchYourPosition(String outcome) {
    return 'Твоята позиция · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count начина да търгуваш $ticker',
      one: 'Още 1 начин да търгуваш $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Търсене на пазари…';

  @override
  String get searchFilterAll => 'Всички';

  @override
  String get searchSearching => 'Търсене…';

  @override
  String get salViewMarket => 'Виж пазара';

  @override
  String get salPredictionsMarket => 'Пазар в Прогнози';

  @override
  String get salMarket => 'Пазар';

  @override
  String get salStockLinkedInvestingMarket =>
      'Пазар в Инвестиране, свързан с акция';

  @override
  String get salCryptoInvestingMarket => 'Крипто пазар в Инвестиране';

  @override
  String get salSpotMarket => 'Spot пазар';

  @override
  String get salStockLinkedSpotMarket => 'Spot пазар, свързан с акция';

  @override
  String get salInvestingMarket => 'Пазар в Инвестиране';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Публична активност';

  @override
  String get salMarkPrice => 'Маркова цена';

  @override
  String get salResolutionRules => 'Правила за резултата';

  @override
  String get salStockLinkedDisclaimer =>
      'Продукт, свързан с акция, а не собственост върху самите акции.';

  @override
  String salAsOf(String date) {
    return 'Към $date';
  }

  @override
  String get salShowLess => 'Покажи по-малко';

  @override
  String salShowMore(int count) {
    return 'Покажи още $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Транзакция: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Оповестено: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Източникът не можа да се отвори.';

  @override
  String get tnPredictionWon => 'Спечелена прогноза';

  @override
  String get tnPredictionLost => 'Загубена прогноза';

  @override
  String get tnPredictionSettled => 'Уредена прогноза';

  @override
  String get tnPredictionBought => 'Купена прогноза';

  @override
  String get tnPredictionSold => 'Продадена прогноза';

  @override
  String get tnTradeClosedProfit => 'Сделката е затворена на печалба';

  @override
  String get tnTradeClosed => 'Сделката е затворена';

  @override
  String get tnClosingFill => 'Затварящо изпълнение';

  @override
  String get tnSettlementPayout => 'Изплащане при уреждане';

  @override
  String get tnPositionCostBasis => 'Себестойност на позицията';

  @override
  String get tnReturnLessCost => 'Възвръщаемост минус себестойност';

  @override
  String get tnProfitDetails => 'Детайли за печалбата';

  @override
  String get tnFeesMayAffect =>
      'Допълнителни такси може да повлияят на нетната печалба';

  @override
  String get tnResult => 'Резултат';

  @override
  String get tnCheckClaimStatus =>
      'Отвори Позиции, за да провериш статуса на вземането';

  @override
  String get tnNetProfit => 'Нетна печалба';

  @override
  String get tnTradingPnl => 'Печалби от търговията';

  @override
  String get tnAllTradingFees => 'Всички такси за търговия';

  @override
  String get tnFunding => 'Получен / платен funding';

  @override
  String get tnIncludes => 'Включва';

  @override
  String get tnIncludesAllCloses =>
      'Отваряне, частични затваряния и окончателно затваряне';

  @override
  String get tnClosedPnlExchange => 'Затворени печалби (платформа)';

  @override
  String get tnFillFee => 'Такса за изпълнение';

  @override
  String get tnFilledSize => 'Изпълнен размер';

  @override
  String get tnFillPrice => 'Цена на изпълнение';

  @override
  String get tnAccounting => 'Счетоводство';

  @override
  String get tnSeeTradeHistory =>
      'Виж историята на сделките за всички такси и funding';

  @override
  String get tnClaimCredited => 'Вземането е кредитирано';

  @override
  String get tnAverageFillPrice => 'Средна цена на изпълнение';

  @override
  String get tnTransaction => 'Транзакция';

  @override
  String get tnFullPosition => 'Цялата позиция';

  @override
  String get tnPrediction => 'Прогноза';

  @override
  String txValueAtTx(String value, String change) {
    return 'Стойност при транзакцията: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Токен';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain теглене';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Неизвестно';

  @override
  String get openInvestPlacementFailed => 'Пускането не успя';

  @override
  String get openInvestUpdatingPosition => 'Обновяване на позицията…';

  @override
  String get openInvestOpenPredictions => 'Отворени прогнози';

  @override
  String get openInvestPositionsUnavailable => 'Позициите не са достъпни';

  @override
  String get openInvestNoOpenPredictions => 'Няма отворени прогнози';

  @override
  String get openInvestNoOpenInvestments => 'Няма отворени инвестиции';

  @override
  String openInvestHeld(String amount) {
    return '$amount държани';
  }

  @override
  String get walletNotFound => 'Портфейлът не е намерен';

  @override
  String get settingsSupportInfo => 'Информация за поддръжка';

  @override
  String get settingsAppVersion => 'Версия на приложението';

  @override
  String get settingsAffiliateId => 'Потребителски номер';

  @override
  String get settingsAffiliateIdNotRegistered => 'Още не е регистриран';

  @override
  String get feeVendorLightningRouting => 'Lightning маршрутизиране';

  @override
  String liveSince(String time) {
    return 'от $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Разрешението за Bluetooth е отказано. Разреши го в Настройки.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth не е достъпен. Включи Bluetooth и опитай отново.';

  @override
  String get jadeScanFailed =>
      'Търсенето през Bluetooth не успя. Опитай отново.';

  @override
  String get jadeDisconnected =>
      'Jade прекъсна връзката. Свържи се отново и опитай пак.';

  @override
  String get jadePinAuthFailed =>
      'Удостоверяването с PIN не успя. Опитай отново.';

  @override
  String get jadeNotConnected => 'Jade не е свързан или удостоверен';

  @override
  String get jadeCancelledOnDevice =>
      'Операцията е отменена на устройството Jade.';

  @override
  String get jadeBadParams =>
      'До Jade са изпратени невалидни параметри. Опитай отново.';

  @override
  String get jadeCommunicationError =>
      'Грешка в комуникацията с Jade. Свържи се отново.';

  @override
  String get jadeLocked => 'Jade не е отключен. Въведи PIN кода си.';

  @override
  String get jadeWrongPin =>
      'Въведен е грешен PIN. Внимание: 3 неуспешни опита ще нулират устройството.';

  @override
  String get jadeNotAJade =>
      'Устройството не е Blockstream Jade. Провери устройството си.';

  @override
  String get jadeNotFound =>
      'Не е намерен Jade. Провери:\n1. Jade е включен\n2. Bluetooth е активен на Jade и на телефона ти\n\nСъвет: Можеш да използваш и QR режим, за да сканираш своя xpub.';

  @override
  String get jadePinServerUnreachable =>
      'PIN сървърът не е достъпен. Провери интернета си или използвай QR режим.';

  @override
  String get jadePinServerEmpty =>
      'PIN сървърът върна празен отговор. Провери интернет връзката си или опитай QR режим.';

  @override
  String get jadePinServerBlockstream =>
      'PIN сървърът на Blockstream не е достъпен. Провери интернет връзката си или използвай QR режим.';

  @override
  String get betConfirmedAppearing => 'Потвърдено. Появява се в прогнозите ти…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Депозитът ти пристигна. Цените се промениха след потвърждението ти. Отвори поръчката отново, за да я пуснеш.';

  @override
  String get hlFundsTimeout =>
      'Средствата не пристигнаха навреме. Опитай отново.';

  @override
  String get betAutofireFundsTimeout =>
      'Средствата ти са в безопасност в баланса ти в Polymarket, но прогнозата не можа да се направи автоматично. Отвори Прогнози и докосни, за да я направиш отново. Трябва да е мигновено.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarket не е достъпен, за да се направи прогнозата. Средствата ти са в безопасност в баланса ти в Polymarket. Опитай отново.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Депозитите в Инвестиране временно не са достъпни.';

  @override
  String get movePredictionsWalletNotReady =>
      'Портфейлът за Прогнози още не е готов.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Прогнозите не са достъпни в момента. Нищо не беше изпратено. Проверете връзката си и опитайте отново.';

  @override
  String get moveDepositRouteUnavailable =>
      'Този маршрут за депозит временно не е достъпен. Опитай отново по-късно.';

  @override
  String get moveWalletNotReady =>
      'Портфейлът още не е готов. Опитай отново след малко.';

  @override
  String get moveSelectCurrency => 'Избери валута';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Отвори Прогнози и избери Направи средствата достъпни, за да потвърдиш на своя Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Очаквана цена на конвертирането';

  @override
  String get moveNotQuoted => 'Без оферта';

  @override
  String get moveCashAppMayCharge =>
      'Cash App може да начисли допълнителни такси.';

  @override
  String get moveAvailableCaption => 'налични';

  @override
  String moveFeeAbout(String amount) {
    return 'Такса около $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount от $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount към $destination';
  }

  @override
  String get moveBankComingSoon => 'Банковите преводи идват скоро.';

  @override
  String get moveShownBeforeSigning => 'Показва се преди подписване';

  @override
  String get movePurchaseFee => 'Такса за покупка';

  @override
  String get moveAddFunds => 'Добави средства';

  @override
  String get moveHintAWallet => 'портфейл';

  @override
  String moveHintTwo(String first, String second) {
    return '$first или $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Избери откъде идват парите: $list.';
  }

  @override
  String get moveBuyFrom => 'Купи от';

  @override
  String get moveMoveFrom => 'Прехвърли от';

  @override
  String get moveMoveTo => 'Прехвърли към';

  @override
  String get moveSelectedBadge => 'ИЗБРАНО';

  @override
  String durationShortMinutes(int count) {
    return '$countм';
  }

  @override
  String get predictLiveRound => 'Рунд на живо';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset нагоре или надолу $minutesм';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Цел $price';
  }

  @override
  String get predictPastRounds => 'Предишни рундове';

  @override
  String get predictNoOpenMarketsCategory =>
      'В момента няма отворени пазари в тази категория';

  @override
  String predictSharesCount(String count) {
    return '$count дяла';
  }

  @override
  String predictStartsIn(String time) {
    return 'Започва след $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'На живо · Приключва след $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Приключва след $time';
  }

  @override
  String get predictYesChance => 'Шанс за Да';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome води';
  }

  @override
  String get betSlipBalanceUpdating => 'Обновяване на баланса…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Налични $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Разширена прогноза';

  @override
  String betSlipLimitAt(String price) {
    return 'Лимит · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Чака на твоята цена, докато се изпълни или я отмениш. Може никога да не се изпълни.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Изпълнява се веднага по текущата пазарна цена, като плаща до $slippage% повече, ако цената се промени преди изпълнението.';
  }

  @override
  String get slipExpertSettings => 'Експертни настройки';

  @override
  String get betSlipEstimatedShares => 'Очаквани дялове';

  @override
  String get betSlipFromPredictions => 'От Прогнози';

  @override
  String marketCardStartsIn(String time) {
    return 'Започва след $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Започва на $date';
  }

  @override
  String get marketCardSoon => 'скоро';

  @override
  String get pmOrdersConnectLedger =>
      'Свържи търговията в Прогнози за този Ledger, за да заредиш поръчките.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Не всички поръчки можаха да се отменят. Опитай отново.';

  @override
  String get ordersCancelAll => 'Отмени всички';

  @override
  String get betHistoryTitle => 'История на прогнозите';

  @override
  String get betHistoryEmpty => 'Още няма прогнози';

  @override
  String get betHistoryEmptyBody =>
      'Тук ще се показват направените, спечелените и загубените ти прогнози.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Няма резултати в $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Търси в $title';
  }

  @override
  String get clearRulesTitle => 'Правила на пазара';

  @override
  String get clearRulesUnavailable =>
      'Пълните правила за резултата не можаха да се заредят в момента. Все още можеш да изчистиш тази позиция.';

  @override
  String get marketResolved => 'Пазарът приключи';

  @override
  String get slipDependsOnPosition => 'Зависи от отворената ти позиция';

  @override
  String get slipEnterLimitPrice => 'Въведи лимитна цена.';

  @override
  String get slipEnterStartEndPrices => 'Въведи начална и крайна цена.';

  @override
  String get slipScaleMinOrders =>
      'Стъпаловидната поръчка изисква поне 2 поръчки.';

  @override
  String get slipTwapDurationRange =>
      'Продължителността трябва да е между 5 минути и 7 дни.';

  @override
  String get slipEnterTriggerPrice => 'Въведи цена за задействане.';

  @override
  String get slipTpAboveEntry => 'Take-profit трябва да е над входната цена.';

  @override
  String get slipTpBelowEntry => 'Take-profit трябва да е под входната цена.';

  @override
  String get slipSlBelowEntry => 'Stop-loss трябва да е под входната цена.';

  @override
  String get slipSlAboveEntry => 'Stop-loss трябва да е над входната цена.';

  @override
  String get slipTrailingBelow100 => 'Въведи плъзгащо разстояние под 100%.';

  @override
  String get slipEnterTrailingDistance => 'Въведи плъзгащо разстояние.';

  @override
  String get slipEnterActivationPrice => 'Въведи цена за активиране.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Държиш $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Нямаш $coin за продажба.';
  }

  @override
  String get slipWaitingForPrice => 'Изчакване на цена…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Разширени';
  }

  @override
  String get slipMarketOrder => 'Пазарна поръчка';

  @override
  String get slipLimitOrder => 'Лимитна поръчка';

  @override
  String get slipReduceOnly => 'Само намаляване';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Само maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% макс. приплъзване';
  }

  @override
  String get slipScaleOrder => 'Стъпаловидна поръчка';

  @override
  String get slipStopLimit => 'Стоп лимит';

  @override
  String get slipStopMarket => 'Стоп пазарна';

  @override
  String get slipTakeLimit => 'Take лимит';

  @override
  String get slipTakeMarket => 'Take пазарна';

  @override
  String get slipTwapOrder => 'TWAP поръчка';

  @override
  String get slipScale => 'Стъпаловидна';

  @override
  String get slipProtectPosition => 'Защити тази позиция';

  @override
  String get slipAttachTrailing => 'Добави плъзгащ стоп';

  @override
  String get slipTrailingExplainLong =>
      'Следва върха и продава позицията, когато цената падне с твоето разстояние. Пуска се веднага щом поръчката се изпълни.';

  @override
  String get slipTrailingExplainShort =>
      'Следва дъното и купува обратно позицията, когато цената се качи с твоето разстояние. Пуска се веднага щом поръчката се изпълни.';

  @override
  String get slipPercent => 'Процент';

  @override
  String get slipDistancePercent => 'Разстояние (%)';

  @override
  String get slipDistance => 'Разстояние';

  @override
  String get slipActivationPrice => 'Цена за активиране';

  @override
  String get slipStartFollowingAtPrice => 'Започни да следваш от цена';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Поръчката се изпълни, но плъзгащият стоп не беше пуснат: $reason';
  }

  @override
  String get slipCross => 'Общ';

  @override
  String get slipIsolated => 'Изолиран';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Макс. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Само изолиран маржин. Този пазар не поддържа общ маржин.';

  @override
  String slipHeld(String amount) {
    return 'Държиш: $amount';
  }

  @override
  String get slipTotalMargin => 'Общ маржин';

  @override
  String get slipStartPrice => 'Начална цена';

  @override
  String get slipEndPrice => 'Крайна цена';

  @override
  String get slipNumberOfOrders => 'Брой поръчки';

  @override
  String get slipTwapMinutes => 'Продължителност (минути, мин. 5)';

  @override
  String get slipRandomizeTiming => 'Случайно време на подпоръчките';

  @override
  String get slipTriggerPrice => 'Цена за задействане';

  @override
  String get slipPostOnlyOption => 'Само maker (post-only, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Само намаляване (никога не отваря нова позиция)';

  @override
  String get slipTimeInForce => 'Валидност';

  @override
  String get slipAttachTpSl => 'Добави take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Цена за take-profit';

  @override
  String get slipStopLossPrice => 'Цена за stop-loss';

  @override
  String get slipVerbBuys => 'купува';

  @override
  String get slipVerbSells => 'продава';

  @override
  String get slipVerbGoesLong => 'заема long позиция в';

  @override
  String get slipVerbGoesShort => 'заема short позиция в';

  @override
  String get slipMarginCross => 'общ';

  @override
  String get slipMarginIsolated => 'изолиран';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' с ${leverage}x ливъридж и $mode маржин';
  }

  @override
  String get slipReduceSentence =>
      ' Може само да намали позицията ти, никога да отвори нова.';

  @override
  String get slipTpSlSentence =>
      ' Добавени са take-profit и stop-loss, които затварят позицията при достигане.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb част от $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Изпълнява се сега на най-добрата налична цена, до $slippage% от текущата цена. Поръчката $action.$extra';
  }

  @override
  String get slipTifIoc => ' Всичко, което не се изпълни веднага, се отменя.';

  @override
  String get slipTifAlo =>
      ' Винаги чака в книгата с поръчки (post-only), затова плаща maker такса.';

  @override
  String get slipTifGtc =>
      ' Чака в книгата с поръчки, докато се изпълни или отмени.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Чака на $price и се изпълнява само на тази цена или по-добра. Поръчката $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Пуска $count лимитни поръчки, разпределени между $start и $end. Всяка $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Разделя поръчката на малки пазарни поръчки за $minutes минути, за да следва средната цена. Поръчката $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Изчаква $coin да се търгува на $trigger, после изпраща пазарна поръчка, която $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Изчаква $coin да се търгува на $trigger, после пуска лимитна поръчка на $limit, която $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Взима печалба: щом $coin достигне $trigger, пазарна поръчка $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Взима печалба: щом $coin достигне $trigger, лимитна поръчка на $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Стойност на позицията';

  @override
  String get slipEstLiquidation => 'Очаквана ликвидация';

  @override
  String get slipNotional => 'Номинал';

  @override
  String get slipEstEntry => 'Очакван вход';

  @override
  String get slipRange => 'Диапазон';

  @override
  String slipLegsCount(int count) {
    return '$count части';
  }

  @override
  String get slipOver => 'За';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes мин';
  }

  @override
  String get slipTrigger => 'Задействане';

  @override
  String get slipLiqNoteCross =>
      'Изчислено от собствения капитал в акаунта ти, ливъриджа ти и поддържащия маржин на Hyperliquid (половината от началния маржин при максимален ливъридж). Другите позиции, таксите и funding я променят. Платформата определя крайната стойност след изпълнението.';

  @override
  String get slipLiqNoteIsolated =>
      'Изчислено от маржина ти, ливъриджа ти и поддържащия маржин на Hyperliquid (половината от началния маржин при максимален ливъридж). Таксите, funding и нивата за големи позиции я променят. Платформата определя крайната стойност след изпълнението.';

  @override
  String slipWideSpread(String percent) {
    return 'Голям спред: $percent%. Пазарните поръчки тук може да се изпълнят осезаемо далеч от средната цена.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Пусни лимит $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Пусни $count стъпаловидни $side поръчки';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Стартирай TWAP · $minutesм';
  }

  @override
  String get slipCtaStop => 'Пусни стоп поръчка';

  @override
  String get slipCtaTakeProfit => 'Пусни take-profit';

  @override
  String get closeMarketUnavailable =>
      'Пазарът не е достъпен. Опитай отново по-късно.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Детайлите за поръчки не са достъпни за този пазар.';

  @override
  String closeTitle(String coin) {
    return 'Затвори $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Затвори $percent% сега';
  }

  @override
  String get closeMarketCta => 'Затвори по пазарна цена';

  @override
  String get closeLimitCta => 'Затвори с лимит';

  @override
  String get closeStopMarketCta => 'Затвори със стоп пазарна';

  @override
  String get closeStopLimitCta => 'Затвори със стоп лимит';

  @override
  String get closeTakeMarketCta => 'Затвори с take пазарна';

  @override
  String get closeTakeLimitCta => 'Затвори с take лимит';

  @override
  String get closeTwapCta => 'Затвори с TWAP';

  @override
  String get closeTwapMinutes => 'Продължителност (минути, 5–10080)';

  @override
  String get trailingClose => 'Затвори';

  @override
  String get trailingFollowsLowBuys =>
      'Следва дъното, после купува, когато цената се качи с плъзгащото разстояние.';

  @override
  String get trailingFollowsHighSells =>
      'Следва върха, после продава, когато цената падне с плъзгащото разстояние.';

  @override
  String get trailingDistance => 'Плъзгащо разстояние';

  @override
  String get trailingDistanceUsd => 'Разстояние (USD)';

  @override
  String get trailingActivationPriceUsd => 'Цена за активиране (USD)';

  @override
  String get trailingPlace => 'Пусни плъзгащ стоп';

  @override
  String get hlOrdersEmpty =>
      'Няма чакащи поръчки.\nПоръчките, които не се изпълнят веднага, се показват тук.';

  @override
  String get hlOrdersStop => 'Стоп';

  @override
  String get hlOrdersReduceOnly => 'Само намаляване';

  @override
  String get hlOrdersTrailingStopMarket => 'Плъзгащ стоп пазарна';

  @override
  String get hlNoHistoryYet => 'Още няма история';

  @override
  String get hlClosePosition => 'Затвори позицията';

  @override
  String get hlLongsPayShorts => 'Long плащат на short';

  @override
  String get hlShortsPayLongs => 'Short плащат на long';

  @override
  String get hlChartEntry => 'Вход';

  @override
  String get hlChartLiq => 'Ликв.';

  @override
  String hlChartYourEntry(String price) {
    return 'Твоят вход $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Ликвидация $price';
  }

  @override
  String get hlPositionYouPutIn => 'Вложено';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Ливъридж ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Без ливъридж';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Струва $amount сега';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Печалба $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Загуба $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Плъзг.';

  @override
  String get hlChartStop => 'Стоп';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Лимит купува';

  @override
  String get hlSellLimit => 'Лимит продава';

  @override
  String get hlOrderBookUnavailable => 'Книгата с поръчки не е достъпна';

  @override
  String get hlOrderBook => 'Книга с поръчки';

  @override
  String get hlEmptyBook => 'Празна книга';

  @override
  String get hlSpread => 'Спред';

  @override
  String get hlRecentTrades => 'Скорошни сделки';

  @override
  String get hlWaitingNextTrade => 'Изчакване на следващата сделка';

  @override
  String get hlMark => 'Маркова';

  @override
  String get hlOpenInterest => 'Отворен интерес';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Купени $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Продадени $size';
  }

  @override
  String get hlChartYouTraded => 'Тук търгува';

  @override
  String get hlChartYouBought => 'Тук купи';

  @override
  String get hlChartYouSold => 'Тук продаде';

  @override
  String hlChartOpenedLong(String size) {
    return 'Отворена long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Отворена short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Добавено към long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Добавено към short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Намалена long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Намалена short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Затворена long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Затворена short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Обърната към long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Обърната към short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Ликвидирана $size';
  }

  @override
  String get hlChartYouWentLong => 'Тук отвори long';

  @override
  String get hlChartYouWentShort => 'Тук отвори short';

  @override
  String get hlChartYouClosedHere => 'Тук затвори';

  @override
  String get hlWithdrawalsUnavailable =>
      'Тегленията временно не са достъпни. Опитай отново по-късно.';

  @override
  String get hlNoMarketsNow => 'В момента няма пазари за показване';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin на $price';
  }

  @override
  String get ledgerSummaryOrder => 'Поръчка';

  @override
  String get ledgerSummaryReduceOnly => 'Само намаляване';

  @override
  String get ledgerSummaryTrailingDistance => 'Плъзгащо разстояние';

  @override
  String get ledgerSummaryActivation => 'Активиране';

  @override
  String get ledgerSummaryImmediately => 'Веднага';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Такса за активиране в мрежата (максимум)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Направи средствата достъпни за теглене';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Изтегли към Bitcoin портфейла на своя Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Плъзгащ стоп · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-минутни пазари';

  @override
  String get builderSetAmount => 'Задай сума';

  @override
  String get builderOrderNotPlaced => 'Поръчката не можа да се пусне.';

  @override
  String get builderBetNotPlaced => 'Прогнозата не можа да се направи.';

  @override
  String get builderMarketGone => 'Този пазар вече не е достъпен.';

  @override
  String get builderStepBuild => 'Създай портфолио';

  @override
  String get builderStepAmounts => 'Задай суми';

  @override
  String get builderStepReview => 'Прегледай и пусни';

  @override
  String get builderClearSearch => 'Изчисти търсенето';

  @override
  String get builderSearchCoinsStocks => 'Търси монети и акции';

  @override
  String get builderNoMarketsNow => 'В момента няма пазари.';

  @override
  String get builderNoMarketsFound => 'Не са намерени пазари.';

  @override
  String get builderMarketsLoadFailed =>
      'Пазарите не можаха да се заредят. Опитай отново по-късно.';

  @override
  String get builderSelectMarkets => 'Избери пазари';

  @override
  String builderContinueSelected(int count) {
    return 'Продължи · $count избрани';
  }

  @override
  String get builderChooseMarkets =>
      'Избери пазари, за да създадеш портфолиото си.';

  @override
  String get builderReviewPortfolio => 'Прегледай портфолиото';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Редактирай сумата, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Купи $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Премахни пазара';

  @override
  String builderFailedCount(int count) {
    return '$count неуспешни. Виж детайлите по-горе.';
  }

  @override
  String get builderAllPlaced => 'Всичко е пуснато.';

  @override
  String builderAddToContinue(String amount) {
    return 'Добави $amount, за да продължиш.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Пускане на $done от $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done от $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Депозирай в $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Направи $count прогнози',
      one: 'Направи 1 прогноза',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пусни $count поръчки',
      one: 'Пусни 1 поръчка',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount налични в $pool';
  }

  @override
  String get importEnterXpub => 'Въведи xPub';

  @override
  String get importInvalidXpub =>
      'Невалиден формат на разширения публичен ключ';

  @override
  String importAlreadyImported(String name) {
    return 'Този портфейл вече е импортиран като \"$name\"';
  }

  @override
  String get importEnterAddress => 'Въведи Bitcoin адрес';

  @override
  String get importInvalidAddress => 'Невалиден формат на Bitcoin адреса';

  @override
  String get pdfNotTaxShort =>
      'Не е данъчен документ. Само за лична ориентация.';

  @override
  String pdfPage(String number) {
    return 'Страница $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Страница $number от $count';
  }

  @override
  String get pdfTotalReceived => 'Общо получено';

  @override
  String get pdfTotalSent => 'Общо изпратено';

  @override
  String get pdfNetFlow => 'Нетен поток';

  @override
  String get pdfOpeningBalance => 'Начален баланс';

  @override
  String pdfBefore(String date) {
    return 'Преди $date';
  }

  @override
  String get pdfStartOfHistory => 'Начало на историята';

  @override
  String get pdfClosingBalance => 'Краен баланс';

  @override
  String get pdfOpeningPlusNet => 'Начален баланс плюс нетен поток';

  @override
  String get pdfFeesPaid => 'Платени такси';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Плюс $amount такси на платформите';
  }

  @override
  String get pdfInvestingRealizedPnl =>
      'Реализирана печалба/загуба в Инвестиране';

  @override
  String get pdfPredictionsNet => 'Нетно в Прогнози';

  @override
  String get pdfSellsClaimsMinusBets => 'Продажби и вземания минус прогнози';

  @override
  String get pdfPredictionsClaimed => 'Взети прогнози';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount в прогнози';
  }

  @override
  String get pdfLargestTransaction => 'Най-голяма транзакция';

  @override
  String get pdfSummary => 'Обобщение';

  @override
  String get pdfSummaryDesc =>
      'Общи суми за периода, баланси, такси и реализирани резултати';

  @override
  String get pdfYearlyBreakdown => 'Разбивка по години';

  @override
  String get pdfYearlyDesc => 'Годишни и тримесечни суми по категории';

  @override
  String get pdfPortfolioOverview => 'Обзор на портфолиото';

  @override
  String get pdfPortfolioDesc =>
      'Разпределение по портфейли и типове транзакции';

  @override
  String get pdfActivityAnalysis => 'Анализ на активността';

  @override
  String get pdfActivityDesc => 'Модели на обема и ключови показатели';

  @override
  String get pdfActivityLedger => 'Регистър на активността';

  @override
  String get pdfLedgerDesc => 'Таблици по платформа с всеки запис за периода';

  @override
  String get pdfActivityReport => 'Отчет за активността';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from до $to';
  }

  @override
  String get pdfGenerated => 'Създаден';

  @override
  String get pdfWallets => 'Портфейли';

  @override
  String get pdfTransactions => 'Транзакции';

  @override
  String get pdfDays => 'Дни';

  @override
  String get pdfBtcPrice => 'Цена на BTC';

  @override
  String get pdfExecutiveSummary => 'Резюме';

  @override
  String get pdfContents => 'Съдържание';

  @override
  String pdfCoversOne(String venue) {
    return 'Обхваща $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Обхваща $list и $last.';
  }

  @override
  String get pdfYear => 'Година';

  @override
  String get pdfReceived => 'Получено';

  @override
  String get pdfReceivedUsd => 'Получено (USD)';

  @override
  String get pdfSent => 'Изпратено';

  @override
  String get pdfSentUsd => 'Изпратено (USD)';

  @override
  String get pdfTxs => 'Транз.';

  @override
  String get pdfCategory => 'Категория';

  @override
  String get pdfValueUsd => 'Стойност (USD)';

  @override
  String get pdfShare => 'Дял';

  @override
  String get pdfAnnualSummary => 'Годишно обобщение';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Разбивка по тримесечия ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Разбивка по категории';

  @override
  String get pdfNotTaxTitle => 'Не е данъчен документ';

  @override
  String get pdfTaxAdvice =>
      'Консултирай се с квалифициран данъчен специалист относно изискванията за деклариране в твоята юрисдикция. Показаните стойности на транзакциите може да не отразяват точната фиат стойност към момента на всяка транзакция.';

  @override
  String get pdfNoActivity => 'Няма активност';

  @override
  String get pdfNet => 'Нетно';

  @override
  String get pdfWallet => 'Портфейл';

  @override
  String pdfAsOf(String date) {
    return 'Към $date';
  }

  @override
  String get pdfWalletAllocation => 'Разпределение по портфейли';

  @override
  String get pdfTransactionTypes => 'Типове транзакции';

  @override
  String get pdfWalletBreakdown => 'Разбивка по портфейли';

  @override
  String get pdfType => 'Тип';

  @override
  String get pdfBalance => 'Баланс';

  @override
  String get pdfAllocation => 'Разпределение';

  @override
  String get pdfWalletTracked => 'Следен';

  @override
  String get pdfWalletHardware => 'Хардуерен';

  @override
  String get pdfWalletWatchOnly => 'Само наблюдение';

  @override
  String get pdfWalletStandard => 'Стандартен';

  @override
  String get pdfKeyMetrics => 'Ключови показатели';

  @override
  String get pdfMostActiveWallet => 'Най-активен портфейл';

  @override
  String get pdfMostActiveMonth => 'Най-активен месец';

  @override
  String get pdfLargestReceive => 'Най-голямо получаване';

  @override
  String get pdfLargestSend => 'Най-голямо изпращане';

  @override
  String get pdfMedianTx => 'Медиана на транзакциите';

  @override
  String get pdfActiveMonths => 'Активни месеци';

  @override
  String get pdfActivityByDay => 'Активност по дни';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from до $to. Поръчките за размяна и банковите поръчки показват и двата актива. Преводите по уреждането им се показват отделно.';
  }

  @override
  String get pdfLedgerContinued => 'Регистър на активността (продължение)';

  @override
  String get pdfDate => 'Дата';

  @override
  String get pdfMarket => 'Пазар';

  @override
  String get pdfDetails => 'Детайли';

  @override
  String get pdfAmountUsd => 'Сума (USD)';

  @override
  String get pdfAmount => 'Сума';

  @override
  String get pdfRealizedPnl => 'Реализирана печалба/загуба';

  @override
  String get pdfFiatUsd => 'Фиат (USD)';

  @override
  String get pdfFee => 'Такса';

  @override
  String get pdfStatus => 'Статус';

  @override
  String get pdfNoBalanceData => 'Няма данни за баланса';

  @override
  String get pdfWeekdaysShort => 'Пн,Вт,Ср,Чт,Пт,Сб,Нд';

  @override
  String get pdfVenueInvesting => 'Инвестиране (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Прогнози (Polymarket)';

  @override
  String get pdfOther => 'Други';

  @override
  String pdfRowSent(String rail) {
    return '$rail изпращане';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail получаване';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider покупка';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider размяна';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Невзет депозит';

  @override
  String get pdfRowBankPurchase => 'Банкова покупка';

  @override
  String get pdfRowBankWithdrawal => 'Банково теглене';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin депозит';

  @override
  String get pdfRowPredictionsReceived => 'Получено в Прогнози';

  @override
  String get pdfRowPredictionsDeposit => 'Депозит в Прогнози';

  @override
  String get pdfRowPredictionsWithdrawal => 'Теглене от Прогнози';

  @override
  String get pdfRowPredictionsBuy => 'Покупка в Прогнози';

  @override
  String get pdfRowPredictionsSell => 'Продажба в Прогнози';

  @override
  String get pdfRowPredictionsClaim => 'Вземане в Прогнози';

  @override
  String get pdfCatExchange => 'Обмен';

  @override
  String get pdfStatusConfirmed => 'Потвърдена';

  @override
  String get pdfStatusPending => 'Изчаква';

  @override
  String get pdfStatusUnclaimed => 'Невзета';

  @override
  String get pdfStatusCompleted => 'Завършена';

  @override
  String get pdfStatusFilled => 'Изпълнена';

  @override
  String get pdfStatusFailed => 'Неуспешна';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изпълнения',
      one: '1 изпълнение',
    );
    return '$_temp0, $fees такси';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записа',
      one: '1 запис',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Цена на BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транз.',
      one: '1 транз.',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, нетно $net';
  }

  @override
  String get pdfDisclaimer =>
      'Този отчет е само за лична ориентация. Не е данъчен документ и може да е непълен или неточен.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Отчет за активността в kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Макс.';

  @override
  String get hlBookPrice => 'Цена';

  @override
  String get hlBookSize => 'Размер';

  @override
  String get hl24hHigh => 'Най-висока 24ч';

  @override
  String get hl24hLow => 'Най-ниска 24ч';

  @override
  String get hl24hVolume => 'Обем 24ч';

  @override
  String hlFundingIn(int minutes) {
    return 'след $minutesм';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/ч (≈ $annual годишно)';
  }

  @override
  String get chartIndFundingNote => 'Плащания между long и short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/ч (≈ $annual годишно) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Натрупано $value';
  }

  @override
  String get chartFundingEmpty => 'Няма финансиране за тези дати';

  @override
  String get chartFundingError => 'Финансирането не се зареди';

  @override
  String get hlWideSpreadAck =>
      'Разбирам, че този пазар в момента има много голям спред.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size за $minutesм';
  }

  @override
  String get ledgerNoPositionsYet => 'Още няма позиции';

  @override
  String get pdfFooterTagline =>
      'kute. Bitcoin портфейл със самостоятелно попечителство.';

  @override
  String get psbtShareText => 'Подпиши тази транзакция';

  @override
  String get usdSendAddressUnsupported =>
      'Долари не могат да се изпращат на този адрес.';

  @override
  String get usdSendConvertedFromDollars => 'Конвертирано от доларите ти';

  @override
  String get polyPillTrending => 'Популярни';

  @override
  String get polyPillBreaking => 'Горещи';

  @override
  String get polyPillNew => 'Нови';

  @override
  String get polyPillLive => 'На живо';

  @override
  String get polyPillPolitics => 'Политика';

  @override
  String get polyPillSports => 'Спорт';

  @override
  String get polyPillCrypto => 'Крипто';

  @override
  String get polyPillEconomy => 'Икономика';

  @override
  String get polyPillWorld => 'Свят';

  @override
  String get polyPillMore => 'Още';

  @override
  String get polySubAll => 'Всички';

  @override
  String get polySub5m => '5 мин';

  @override
  String get polySub15m => '15 мин';

  @override
  String get polySub1h => '1 час';

  @override
  String get polySub4h => '4 часа';

  @override
  String get polySubDaily => 'Дневни';

  @override
  String get polySubWeekly => 'Седмични';

  @override
  String get polySubMonthly => 'Месечни';

  @override
  String get polySubYearly => 'Годишни';

  @override
  String get polySubPreMarket => 'Преди пазара';

  @override
  String get polySubFutures => 'Фючърси';

  @override
  String get polySubFinance => 'Финанси';

  @override
  String get polyPillEsports => 'Електронни спортове';

  @override
  String get polyPillGeopolitics => 'Геополитика';

  @override
  String get polyPillTech => 'Технологии';

  @override
  String get polyPillCulture => 'Култура';

  @override
  String get polyPillWeather => 'Времето';

  @override
  String get polyPillMentions => 'Споменавания';

  @override
  String get polyPillElections => 'Избори';

  @override
  String get polyPillArt => 'Изкуство';

  @override
  String get polySubTargets => 'Цели';

  @override
  String get polySubInstitutions => 'Институции';

  @override
  String get polySubIndustry => 'Индустрия';

  @override
  String get polySubProtocolMetrics => 'Метрики на протоколи';

  @override
  String get polySubStocks => 'Акции';

  @override
  String get polySubEarnings => 'Финансови резултати';

  @override
  String get polySubIndices => 'Индекси';

  @override
  String get polySubCommodities => 'Стоки';

  @override
  String get polySubForex => 'Валути';

  @override
  String get polySubPrivates => 'Частни компании';

  @override
  String get polySubAcquisitions => 'Придобивания';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Лихви на Fed';

  @override
  String get polySubPredictionMarkets => 'Пазари за прогнози';

  @override
  String get polySubTreasuries => 'Държавни облигации';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Температура';

  @override
  String get polySubPrecipitation => 'Валежи';

  @override
  String get polySubDrought => 'Суша';

  @override
  String get polySubGlobal => 'Глобални';

  @override
  String get polySubTornadoes => 'Торнадо';

  @override
  String get polySubHurricanes => 'Урагани';

  @override
  String get polySubEarthquakes => 'Земетресения';

  @override
  String get polySubVolcanoes => 'Вулкани';

  @override
  String get polySubPandemics => 'Пандемии';

  @override
  String get polySportSoccer => 'Футбол';

  @override
  String get polySportTennis => 'Тенис';

  @override
  String get polySportCricket => 'Крикет';

  @override
  String get polySportBasketball => 'Баскетбол';

  @override
  String get polySportBaseball => 'Бейзбол';

  @override
  String get polySportFootball => 'Американски футбол';

  @override
  String get polySportHockey => 'Хокей';

  @override
  String get polySportRugby => 'Ръгби';

  @override
  String get polySportTableTennis => 'Тенис на маса';

  @override
  String get polySportDarts => 'Дартс';

  @override
  String get polySportVolleyball => 'Волейбол';

  @override
  String get polySportHandball => 'Хандбал';

  @override
  String get polySportGolf => 'Голф';

  @override
  String get polySportCombat => 'Бойни спортове';

  @override
  String get polySportMotorsports => 'Моторни спортове';

  @override
  String get polySportCycling => 'Колоездене';

  @override
  String get polySportChess => 'Шах';

  @override
  String get polyDayTomorrow => 'Утре';

  @override
  String get polyMoreTitle => 'Всички категории';

  @override
  String get polyStatsTitle => 'Статистика';

  @override
  String get polyStatEnds => 'Приключва';

  @override
  String get polyStatEnded => 'Приключил';

  @override
  String get polyRulesAndResolution => 'Правила и резултат';

  @override
  String polyCardMoveToday(String move) {
    return '$move днес';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count още';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count пазара';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount обем';
  }

  @override
  String get polyCountSoFar => 'Брой досега';

  @override
  String get polyCountNow => 'Сега';

  @override
  String get polyMapRepublican => 'Републиканци';

  @override
  String get polyMapDemocratic => 'Демократи';

  @override
  String get polyMapIndependent => 'Независими';

  @override
  String get polyMapNotRepublican => 'Не републиканци';

  @override
  String get polyMapNotDemocratic => 'Не демократи';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Републиканците водят в $count от $total щата';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Демократите водят в $count от $total щата';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Да“ води в $count от $total щата';
  }

  @override
  String get polyMapNoMarket => 'Няма отворен пазар';

  @override
  String get polyMapChanceOfYes => 'Шанс за „Да“';

  @override
  String get polyMapTapToBuild => 'Докосни щатите, за да направиш своята карта';

  @override
  String get polyMapMostLikely => 'Най-вероятна карта';

  @override
  String get polyMapYourMap => 'Твоята карта';

  @override
  String get polyMapNoSuchMap => 'Няма пазар за тази карта';

  @override
  String get polyMapBackToMostLikely => 'Обратно към най-вероятната карта';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side на твоята карта';
  }

  @override
  String get polyPillWatchlist => 'Наблюдавани';

  @override
  String get polyWatchlistAdd => 'Добави в наблюдавани';

  @override
  String get polyWatchlistRemove => 'Премахни от наблюдавани';

  @override
  String get hlWatchlistCreate => 'Създай списък с наблюдавани';

  @override
  String get hlWatchlistCreateHint =>
      'Изберете пазарите, които следите. Инвестиране ще се отваря с тях.';

  @override
  String get livestreamInMiniPlayer => 'Пуска се в мини плейъра';

  @override
  String polyLivePossession(String team) {
    return '$team владее топката';
  }

  @override
  String get polyMomentumTitle => 'Инерция';

  @override
  String polyPressureLabel(String team) {
    return 'Натиск: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Само по пазарните цени: шансът за победа е нараснал с $points пункта за $minutes мин без промяна в резултата.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Само по пазарните цени: шансът за победа е нараснал с $points пункта за $minutes мин без промяна в резултата, а цената на Над също расте.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Предишни карти $score';
  }

  @override
  String get polyGameMoneyline => 'Победител';

  @override
  String get polyGameSpread => 'Хендикап';

  @override
  String get polyGameTotal => 'Общо';

  @override
  String get polyMoreMarkets => 'Още пазари';

  @override
  String get polyGroupHalves => 'Полувремена';

  @override
  String get polyGroupQuarters => 'Четвъртини';

  @override
  String get polySubStreams => 'Излъчвания';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Докато мачът е на живо, поръчките изчакват $secondsс, преди да стигнат до книгата.';
  }

  @override
  String get polyMarkerGoal => 'Гол';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Точка';

  @override
  String get polyMarkerCorrection => 'Коригиран резултат';

  @override
  String get polyMarkerFinal => 'Край';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Край · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Днес $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Утре $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Приключва днес в $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Приключва утре в $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Започва след $minutes мин';
  }

  @override
  String get polyMarkerHalfTime => 'Полувреме';

  @override
  String get polyMarkerSecondHalf => '2-ро полувреме';

  @override
  String get polyMarkerFullTime => 'Край на мача';

  @override
  String polyMarkerSet(String number) {
    return 'Сет $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Карта $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Карта $number спечелена';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Карта $number за $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (приблизително време)';
  }

  @override
  String get livestreamMiniPlayer => 'Мини плейър';

  @override
  String livestreamOnHost(String host) {
    return 'На живо в $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Сега: $title';
  }

  @override
  String get hlPillTrending => 'Популярни';

  @override
  String get hlKindAll => 'Всички';

  @override
  String get comboCombineTitle => 'Обедини в една прогноза';

  @override
  String get comboCombineSubtitle =>
      'Една сума. Всяка част трябва да спечели, за по-голямо изплащане.';

  @override
  String get comboStake => 'Сума';

  @override
  String get comboGettingPrice => 'Взимане на цена';

  @override
  String get comboPaysIfAllWin => 'Изплаща, ако всички части спечелят';

  @override
  String get comboMultiplier => 'Множител';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Цената е валидна $secondsс';
  }

  @override
  String get comboRefreshingPrice => 'Опресняване на цената';

  @override
  String get comboGetNewPrice => 'Вземи нова цена';

  @override
  String get comboNoPrice =>
      'В момента няма цена за тази комбинация. Опитай с друга сума или други части.';

  @override
  String get comboPriceFailed => 'Не успяхме да вземем цена. Опитай отново.';

  @override
  String get comboTooManyPrices =>
      'Твърде много заявки за цена. Изчакай минута и опитай отново.';

  @override
  String get comboPlace => 'Направи комбинация';

  @override
  String get comboPlaced => 'Комбинацията е направена';

  @override
  String comboPlacedBody(String amount) {
    return 'Изплаща $amount, ако всички части спечелят.';
  }

  @override
  String get comboSettling =>
      'Комбинацията ти се урежда. Ще продължим да проверяваме.';

  @override
  String get comboDeclined =>
      'Цената беше оттеглена, преди комбинацията да се изпълни. Нищо не е похарчено.';

  @override
  String get comboPriceChanged =>
      'Цената се промени. Провери новата цена и потвърди отново.';

  @override
  String get comboStillSettling =>
      'По-ранна комбинация още се урежда. Опитай отново след малко.';

  @override
  String comboLegsLabel(int count) {
    return 'Комбинация · $count части';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Потвърди комбинацията си от $count части';
  }

  @override
  String get stepUpReasonComboClose => 'Потвърди затварянето на комбинацията';

  @override
  String get combosTitle => 'Комбинации';

  @override
  String get comboPotentialPayout => 'Възможно изплащане';

  @override
  String get comboEstimatedValue => 'Очаквана стойност';

  @override
  String get comboEstimateNote =>
      'Оценка по цените на частите. Точната цена се показва при затваряне.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled от $total части са уредени';
  }

  @override
  String get comboLegWon => 'Спечелена';

  @override
  String get comboLegLost => 'Загубена';

  @override
  String get comboLegOpen => 'Отворена';

  @override
  String get comboLegVoid => 'Анулирана';

  @override
  String get comboLegs => 'Части';

  @override
  String get comboChartEstimate => 'Очаквана стойност във времето';

  @override
  String get comboChartUnavailable => 'Още няма графика за тази комбинация';

  @override
  String get comboClose => 'Затвори комбинацията';

  @override
  String comboCloseFor(String amount) {
    return 'Получаваш $amount';
  }

  @override
  String get comboCloseExact => 'Точна сума след такси';

  @override
  String comboClosed(String amount) {
    return 'Комбинацията е затворена за $amount';
  }

  @override
  String get comboNoBuyers =>
      'В момента никой не купува тази комбинация. Опитай отново по-късно.';

  @override
  String comboClaim(String amount) {
    return 'Вземи $amount';
  }

  @override
  String get comboLost => 'Тази комбинация загуби';

  @override
  String get hlOrdersEndedTitle => 'Прекратени от Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Отменена: нямаше достатъчно маржин, за да остане отворена.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Отменена: можеше само да намали позиция, която вече не съществува.';

  @override
  String get hlOrderEndedSibling =>
      'Отменена: свързаната take-profit или stop-loss поръчка беше изпълнена.';

  @override
  String get hlOrderEndedOiCap =>
      'Отменена: този пазар достигна лимита си за отворен интерес.';

  @override
  String get hlOrderEndedDelisted => 'Отменена: този пазар беше премахнат.';

  @override
  String get hlOrderEndedLiquidated => 'Отменена: позицията беше ликвидирана.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Отменена: щеше да се изпълни срещу друга твоя поръчка.';

  @override
  String get hlOrderEndedScheduled => 'Отменена от планирана отмяна.';

  @override
  String get hlOrderEndedTriggered =>
      'Задействана: цената беше достигната и поръчката беше изпратена.';

  @override
  String get hlOrderEndedRejected => 'Отказана от Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Прекратена от Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Поръчката за $coin е изпълнена';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit за $coin е задействан';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss за $coin е задействан';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Условната поръчка за $coin е изпратена';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Позицията ти в $coin беше ликвидирана';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin е на $distance от цената си на ликвидация ($price). Добави маржин или намали позицията.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Funding за $coin е висок: позицията ти плаща около $amount на ден.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Поръчка за $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Следващ funding след $time: плащаш около $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Следващ funding след $time: получаваш около $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count мин';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin е на $distance от твоята take-profit цена ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin е на $distance от твоята stop-loss цена ($price).';
  }

  @override
  String get hlLayerPressure => 'Натиск купува/продава';

  @override
  String get hlLayerPressureNote =>
      'Дял купено и продадено за последните 5 минути';

  @override
  String get hlLayerBigTrades => 'Големи сделки';

  @override
  String get hlLayerBigTradesNote =>
      'Необичайно големи сделки, откакто отвори графиката';

  @override
  String get hlLayerOi => 'Сигнал за отворен интерес';

  @override
  String get hlLayerOiNote =>
      'Показва се след 10 минути на графиката, когато се движи рязко';

  @override
  String get hlLayerCrowd => 'Нива от Прогнози';

  @override
  String get hlLayerCrowdNote => 'Шансове за достигане на цена, от Прогнози';

  @override
  String get hlLayerMacro => 'Дати на Fed и инфлацията';

  @override
  String get hlLayerMacroNote =>
      'Следващо решение на Fed и отчет за инфлацията в САЩ';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent до $date';
  }

  @override
  String get hlChartFedDecision => 'Решение на Fed';

  @override
  String get hlChartUsInflation => 'Инфлация в САЩ';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Отвореният интерес расте: $percent за $minutes мин';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Отвореният интерес пада: $percent за $minutes мин';
  }

  @override
  String get hlMarginAdd => 'Добави маржин';

  @override
  String get hlMarginRemove => 'Премахни маржин';

  @override
  String get hlMarginAddExplain =>
      'Повече маржин отдалечава цената на ликвидация. Взима се от наличния ти кеш.';

  @override
  String get hlMarginRemoveExplain =>
      'По-малко маржин приближава цената на ликвидация. Връща се в наличния ти кеш.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Налични: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Може да се премахне: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Ливъридж след това';

  @override
  String get hlMarginTooMuch => 'Това е повече, отколкото можеш да преместиш.';

  @override
  String get hlMarginAdded => 'Маржинът е добавен';

  @override
  String get hlMarginRemoved => 'Маржинът е премахнат';

  @override
  String hlMarginStepUp(String coin) {
    return 'Промени маржина за $coin';
  }

  @override
  String get hlPositionMoney => 'Твоите пари в позицията';

  @override
  String get hlIfYouCloseNow => 'Ако затвориш сега';

  @override
  String get hlMargin => 'Маржин';

  @override
  String get hlPositionSizeExplain =>
      'Размерът на позицията е сумата, която контролираш с ливъридж, а не парите ти. При затваряне получаваш обратно маржина плюс печалбата или загубата.';

  @override
  String get hlLiquidation => 'Ликвидация';

  @override
  String hlLiqAway(String percent) {
    return 'на $percent разстояние';
  }

  @override
  String get hlNoLiquidationPrice => 'Няма цена на ликвидация';

  @override
  String get hlMarginModeAdd => 'Добави';

  @override
  String get hlMarginModeRemove => 'Премахни';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Добави маржин към $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Премахни маржин от $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Добавя $amount от баланса ти в Инвестиране към тази позиция.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Изважда $amount от тази позиция обратно в баланса ти в Инвестиране.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Цената на ликвидация се мести от $from на $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Балансът ти в Инвестиране се променя от $from на $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Това променя и ливъриджа и режима на маржина на отворената ти позиция в $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin е на лимита си за отворен интерес. Поръчки, които увеличават позиция, може да бъдат отказани. Намаляването или затварянето работи.';
  }

  @override
  String get hlRejectTick =>
      'Цената не съответства на ценовите стъпки на този пазар. Опитай с по-кръгла цена.';

  @override
  String get hlRejectMinNotional =>
      'Поръчките трябва да са на стойност поне \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Тази поръчка може само да намали позицията ти, а щеше да я увеличи. Позицията може вече да е затворена.';

  @override
  String get hlRejectPostOnly =>
      'Post-only поръчка не може да се изпълни веднага. Отдалечи цената от пазара.';

  @override
  String get hlRejectNoLiquidity =>
      'Нямаше с кого да се търгува на тази цена. Опитай отново или позволи по-голямо приплъзване.';

  @override
  String get hlRejectTpsl =>
      'Цената за take-profit или stop-loss е от грешната страна на текущата цена.';

  @override
  String get hlRejectOiCap =>
      'Този пазар е на лимита си за отворен интерес, затова увеличаването на позиции е на пауза. Все още можеш да намалиш или затвориш.';

  @override
  String get hlRejectOracle => 'Тази цена е твърде далеч от пазарната.';

  @override
  String amountMinimumInline(String amount) {
    return 'Минимум $amount';
  }

  @override
  String get salSource => 'Източник';

  @override
  String get portfolioStatVolume => 'Търгуван обем';

  @override
  String get portfolioStatTrades => 'Сделки';

  @override
  String get investingDeposit => 'Депозит в Инвестиране';

  @override
  String get predictionsDeposit => 'Депозит в Прогнози';

  @override
  String get walletActionsTitle => 'Финансов център';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent от общото';
  }

  @override
  String get shareHeaderLabel => 'Изпрати на приятел';

  @override
  String get bragPositionAction => 'Похвали се с тази позиция';

  @override
  String get bragPositionActionSub => 'Карта с твоя резултат';

  @override
  String get bragPortfolioAction => 'Похвали се с портфолиото си';

  @override
  String get bragBarLabel => 'Сподели и се похвали';

  @override
  String get bragPortfolioBarLabel => 'Сподели портфолиото';

  @override
  String get bragPnlBarLabel => 'Сподели печалбите';

  @override
  String get bragMyPnl => 'Моите печалби';

  @override
  String bragShareText(String title, String link) {
    return '$title в Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Моето портфолио';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count още',
      one: '+$count още',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Код';

  @override
  String get bragSinceYouBought => 'От покупката';

  @override
  String get bragAboutIt => 'Похвали се';

  @override
  String get positionShareCardSub =>
      'Изпрати пазара или се похвали с резултата си';

  @override
  String get recoverYourAccountTitle => 'Възстанови акаунта си';

  @override
  String get barNeedAmount => 'Въведи сума';

  @override
  String get barNeedLowerAmount => 'Намали сумата';

  @override
  String get barNeedRaiseAmount => 'Увеличи сумата';

  @override
  String get barNeedRecipient => 'Добави получател';

  @override
  String get barNeedNetwork => 'Избери мрежа';

  @override
  String get barNeedCoin => 'Избери монета';

  @override
  String get barNeedAddress => 'Постави адрес';

  @override
  String get barNeedValidAddress => 'Провери адреса';

  @override
  String get barNeedTick => 'Отметни полето, за да продължиш';

  @override
  String get barNeedPin => 'Въведи 6-цифрения си PIN';

  @override
  String get barNeedPinAgain => 'Въведи PIN отново';

  @override
  String get barNeedPinCreate => 'Създай';

  @override
  String get barNeedName => 'Въведи име';

  @override
  String get barNeedCode => 'Въведи код';

  @override
  String get barNeedPhrase => 'Въведи 12-те си думи';

  @override
  String get passkeyChoiceHaveWallet => 'Вече имам портфейл';

  @override
  String get startLogIn => 'Вход';

  @override
  String get logInChoiceDescription => 'Избери как да отвориш портфейла си.';

  @override
  String get logInWithWords => 'Използвай своите 12 думи';

  @override
  String get barNeedPublicKey => 'Постави публичен ключ';

  @override
  String get barNeedNote => 'Напиши бележка';

  @override
  String get barNeedFee => 'Избери такса';

  @override
  String get barNeedPrice => 'Взимаме цена…';

  @override
  String get barNeedOption => 'Избери опция';

  @override
  String get barNeedWallet => 'Избери портфейл';

  @override
  String get barNeedCheckAmount => 'Провери сумата';

  @override
  String get barNeedWait => 'Един момент…';

  @override
  String get searchPredictionsOrManageAi =>
      'Търси прогнози или управлявай с AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Търси инвестиции или управлявай с AI';

  @override
  String get searchOrManageAi => 'Търси или управлявай с AI';

  @override
  String get connectOwnAiTitle => 'Свържи своя AI';

  @override
  String get connectOwnAiSubtitle =>
      'Нека Claude, ChatGPT или Grok управляват портфейла ти';

  @override
  String get financialHubAndSettings => 'Финансов център и настройки';

  @override
  String get portfolioStatsActive => 'Активни';

  @override
  String get portfolioStatsHistoric => 'Исторически';

  @override
  String get portfolioStatAtStake => 'Заложена сума';

  @override
  String get portfolioProfitLoss => 'Печалби';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Увеличи long позицията · $amount',
        'other': 'Увеличи short позицията · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Намали long позицията · $amount',
        'other': 'Намали short позицията · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Затвори long позицията',
        'other': 'Затвори short позицията',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Обърни в long · $amount',
        'other': 'Обърни в short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Държите long позиция от $size $coin — това я увеличава',
        'other': 'Държите short позиция от $size $coin — това я увеличава',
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
        'long':
            'Държите long позиция от $size $coin — това я намалява до $remaining $coin',
        'other':
            'Държите short позиция от $size $coin — това я намалява до $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Държите long позиция от $size $coin — това я затваря',
        'other': 'Държите short позиция от $size $coin — това я затваря',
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
        'long':
            'Държите long позиция от $size $coin — това я затваря и отваря short позиция от $remainder $coin',
        'other':
            'Държите short позиция от $size $coin — това я затваря и отваря long позиция от $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Увеличена long позиция',
        'other': 'Увеличена short позиция',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Намалена long позиция · $size $coin',
        'other': 'Намалена short позиция · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Затворена long позиция',
        'other': 'Затворена short позиция',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Обърната в long · $size $coin',
        'other': 'Обърната в short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Общо инвестиции';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount се прехвърлят към $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount се връщат от $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount недостъпни до края на балансирането';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Входящи $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Добави $amount към Долари';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side минимум в $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Прогнозирай минимума за $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount за $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Добави $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Не достигат $amount до минимума';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Добавя към твоя Long',
        'other': 'Добавя към твоя Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · изплаща $amount при печалба';
  }

  @override
  String get slipMoveFee => 'Такса за прехвърляне';

  @override
  String get slipMoveFromDollars => 'Преместване от Долари';

  @override
  String get slipMoveFromBitcoin => 'Преместване от Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Преместване от Инвестиране';

  @override
  String get slipMoveFromPredictions => 'Преместване от Прогнози';

  @override
  String get addMoneyToInvestments => 'Добави пари в Долари';

  @override
  String get depositFromSpendingWallet => 'Вашият портфейл за харчене';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Вашият портфейл за харчене · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Вземете адрес, на който да изпратите долари';

  @override
  String get portfolioStatOpenPnl => 'Отворени печалби';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Изпрати $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Прехвърли $amount към $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered доставени · $remaining остават';
  }

  @override
  String get activityPartlyDone => 'Частично изпълнено';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount все още е в $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Вашите $amount са в $balance. Докоснете, за да ги преместите в Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Вашите $amount са в $balance. Изпращането не беше извършено';
  }

  @override
  String get usdReceiveDepositNow => 'Депозирай сега';

  @override
  String get usdReceiveFromYourWallet => 'От твоя портфейл';

  @override
  String get usdReceiveFromAnotherWallet => 'От друг портфейл или борса';

  @override
  String get receiveAnotherCrypto => 'Друга крипто';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins и още';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first и $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Към твоя портфейл';

  @override
  String get usdWithdrawToAnotherWallet => 'Към друг портфейл или борса';

  @override
  String get usdWithdrawNow => 'Изтегли сега';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Добавяне на $amount към Долари';
  }

  @override
  String get slipStepPreparingPrediction => 'Подготвяме прогнозата ти';

  @override
  String get slipStepPreparingOrder => 'Подготвяме поръчката ти';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Залагане на $amount за $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Отваряне на $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Отнема повече време от очакваното. Изчакайте малко, почти готово.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Твоите $amount са в Долари. Докосни, за да заложиш.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Добавянето към Долари не мина. Биткойнът ти се връща.';

  @override
  String get slipFundingPriceMoved => 'Цената се промени твърде бързо.';

  @override
  String get slipFundingRoundClosed =>
      'Този рунд приключи, преди парите ти да пристигнат.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Цената се промени на $price, докато парите ти пътуваха.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Този рунд приключи, докато парите ти пътуваха. Твоите $amount са в Прогнози.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Твоите $amount са в Прогнози. Докосни, за да опиташ пак.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Твоите $amount са в Инвестиране. Докосни, за да опиташ пак.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Добавяне на $amount маржин към $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Твоите $amount са в Долари. Докосни, за да добавиш маржин.';
  }

  @override
  String get positionProtectIt => 'Защити я';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Ако $market падне до $price, тази позиция се затваря и губиш $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Ако $market се покачи до $price, тази позиция се затваря и губиш $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Ако $outcome загуби, губиш $cost; ако спечели, получаваш $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Прехвърляне на $amount от $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount прехвърлени от $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Прехвърляне на $amount от $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount прехвърлени от $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount от $source не бяха прехвърлени';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Маршрутът през $source е зает, минаваме през $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'От $source минаваме през $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Маршрутът през $source не е наличен, минаваме през $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Сумата е твърде малка за директен път от $source, минаваме през $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Вашите $amount са в $balance. Поръчката не беше изпълнена';
  }

  @override
  String get moneyStepConverting => 'Конвертиране в pUSD';

  @override
  String get moneyStepConverted => 'Конвертирано в pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изчакване всичко да пристигне',
      two: 'Изчакване и двете да пристигнат',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всичко пристигна',
      two: 'И двете пристигнаха',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Преместване на $amount1 от $source1 и $amount2 от $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Преместване на $amount от $count салда';
  }

  @override
  String get moneyStepApproving => 'Одобряване на разхода';

  @override
  String get moneyStepApproved => 'Разходът е одобрен';

  @override
  String get moneyStepConfirming => 'Потвърждаване на баланса';

  @override
  String get moneyStepConfirmed => 'Балансът е потвърден';

  @override
  String get moneyStepCrediting => 'Кредитиране към баланса за търговия';

  @override
  String get moneyStepCredited => 'Кредитирано към баланса за търговия';

  @override
  String moneyStepBuying(String amount) {
    return 'Прехвърляне на $amount към Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount прехвърлени към Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Пристига в Bitcoin';

  @override
  String get moneyStepArrived => 'Пристигна в Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Изпращане на $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Изпратени $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'В $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count от $total пристигнаха';
  }

  @override
  String get moneyJourneyPlaced => 'Поставено!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Възстановено на твоя адрес в $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'За да го преместиш, използвай портфейл като MetaMask със същата фраза за възстановяване.';

  @override
  String get cctpRefundContactSupport =>
      'За да го преместиш, свържи се с поддръжката.';

  @override
  String get portfolioSectionPnlCharts => 'Печалби';

  @override
  String get portfolioSectionBalances => 'Позиции';

  @override
  String balanceChangePastWeek(String change) {
    return '$change за последната седмица';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change за последния месец';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change за последните 3 месеца';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change за последната година';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change за цялото време';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change от $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Без промяна за последната седмица';

  @override
  String get balanceNoChangePastMonth => 'Без промяна за последния месец';

  @override
  String get balanceNoChangePast3Months => 'Без промяна за последните 3 месеца';

  @override
  String get balanceNoChangePastYear => 'Без промяна за последната година';

  @override
  String balanceNoChangeSince(String date) {
    return 'Без промяна от $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Без промяна, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Салдото ви във времето ще се показва тук, щом имате биткойн';

  @override
  String get balanceChartEmptyDollars =>
      'Салдото ви във времето ще се показва тук, щом имате долари';

  @override
  String get chartPeriodPastDay => 'Последният ден';

  @override
  String get chartPeriodPastWeek => 'Последната седмица';

  @override
  String get chartPeriodPastMonth => 'Последния месец';

  @override
  String get chartPeriodPast3Months => 'Последните 3 месеца';

  @override
  String get chartPeriodPastYear => 'Последната година';

  @override
  String get chartPeriodAllTime => 'За целия период';

  @override
  String get chartNoChange => 'Без промяна';

  @override
  String get pnlChartNoHistory =>
      'Печалбите ти се показват след първата ти позиция.';

  @override
  String get balanceChartNoHistory =>
      'Историята на баланса ти започва с първата ти транзакция.';

  @override
  String get pnlChartEmpty =>
      'Печалбите ви ще се показват тук, щом търгувате или прогнозирате';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count позиции',
      one: '1 позиция',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Налично за инвестиране';

  @override
  String get portfolioNoOpenPositions => 'Няма отворени позиции';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares дяла · ср. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'вход $price';
  }

  @override
  String get activityOnItsWay => 'На път';

  @override
  String get investingTradfi => 'Традиционни';

  @override
  String get purchaseShort => 'Купи';

  @override
  String get categoryGroupDiscover => 'Открий';

  @override
  String get categoryGroupMarkets => 'Пазари';

  @override
  String get categoryGroupTopics => 'Теми';

  @override
  String get categoryGroupTrendingNow => 'Актуално сега';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пазара',
      one: '1 пазар',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Най-активни';

  @override
  String get categoryStatToday => 'днес';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount обем днес';
  }

  @override
  String categoryAllOf(String group) {
    return 'Всичко в $group';
  }

  @override
  String get searchHomeMovingNow => 'Движат се сега';

  @override
  String get searchHomeTrendingPredictions => 'Популярни прогнози';

  @override
  String get barPickMarketGroup => 'Избери група пазари';

  @override
  String get barPickMarketGroupSub => 'или помоли Sal да намери';

  @override
  String get barShareWithFriends => 'Изпрати на приятел';

  @override
  String get barShareMarketSub => 'Изпрати пазара или прогноза';

  @override
  String get barSharePositionSub => 'Изпрати пазара или позицията си';

  @override
  String get shareTheMarket => 'Изпрати пазара';

  @override
  String get shareTheMarketSub => 'Получават линк, за да го разгледат';

  @override
  String get shareThisPosition => 'Изпрати тази позиция';

  @override
  String get shareThisPositionSub => 'Пазарът и как се справяш';

  @override
  String get sendThisPrediction => 'Изпрати тази прогноза';

  @override
  String get sendThisInvestment => 'Изпрати тази инвестиция';

  @override
  String get sendThisPickSub => 'Получават избора ти, готов за поставяне';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome за $title';
  }

  @override
  String get portfolioInvestedLabel => 'Вложено';

  @override
  String get portfolioAvailableLabel => 'Налично';

  @override
  String get balanceNoHistoryTitle => 'Още няма история на баланса';

  @override
  String get balanceNoHistorySub => 'Тя започва с първата ти транзакция.';

  @override
  String balanceGoalLevel(int level) {
    return 'Ниво $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Дрямка';

  @override
  String get balanceLevelName1 => 'Kute Монета';

  @override
  String get balanceLevelName2 => 'Kute Купчинка';

  @override
  String get balanceLevelName3 => 'Kute Подиум';

  @override
  String get balanceLevelName4 => 'Kute Куфарче';

  @override
  String get balanceLevelName5 => 'Kute Трезор';

  @override
  String get balanceLevelName6 => 'Kute Кула';

  @override
  String get balanceLevelName7 => 'Kute Кюлчета';

  @override
  String get balanceLevelName8 => 'Kute Купчина';

  @override
  String get balanceLevelName9 => 'Kute Корона';

  @override
  String get balanceLevelName10 => 'Kute Легенда';

  @override
  String get balanceLevelName11 => 'Извън графиките на Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% до $goal';
  }

  @override
  String get balanceGoalsHeading => 'Цели';

  @override
  String get balanceGoalsTab => 'Цели';

  @override
  String get balanceLadderTitle => 'Нива';

  @override
  String balanceLadderFrom(String amount) {
    return 'От $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Под $amount';
  }

  @override
  String get balanceGoalNext => 'Следваща цел';

  @override
  String balanceGoalToGo(String amount) {
    return 'Остават $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Следваща: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Премести $amount в Долари';
  }

  @override
  String get balanceGoalMovePlain => 'Премести в Долари';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Мина $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Биткойн и долари заедно. Сал се прави, че не е нищо.';

  @override
  String get pnlNoHistoryTitle => 'Още няма печалби';

  @override
  String get pnlByVenue => 'По платформа';

  @override
  String get portfolioPnlAllVenues => 'Всички';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count позиции не са в графиката (няма история)',
      one: '1 позиция не е в графиката (няма история)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Нагоре с $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Надолу с $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Печелиш $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Губиш $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'От затворени позиции';

  @override
  String get portfolioPnlOnOpen => 'От отворени позиции';

  @override
  String get portfolioPnlByProduct => 'По продукт';

  @override
  String get portfolioClosedPositions => 'Затворени позиции';

  @override
  String get portfolioBrowseInvesting => 'Разгледай Инвестиране';

  @override
  String get dollarsStartInvesting => 'Започни да инвестираш';

  @override
  String get activityFilterTrades => 'Сделки';

  @override
  String get activityFilterPayouts => 'Изплащания';

  @override
  String get activityFilterTransfers => 'Преводи';

  @override
  String activityRowClosedLong(String coin) {
    return 'Затворена · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Затворена · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Реализирана за цялото време';

  @override
  String get pnlStatUnrealisedAllTime => 'Нереализирана за цялото време';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Инвестирано в $venue';
  }

  @override
  String get pnlStatWinRate => 'Успеваемост';

  @override
  String get portfolioAllTime => 'За целия период';

  @override
  String get barWhatIsThis => 'Какво е това?';

  @override
  String get barReceiveExplainSub => 'Sal обяснява как работи получаването';

  @override
  String get barReceiveQuestion =>
      'Обясни ми този екран за получаване: QR кода, Lightning адреса, Обединен vs Само Bitcoin vs Само Lightning и какво означава „Приема също“';

  @override
  String get barScannerLabel => 'Какво мога да сканирам?';

  @override
  String get barScannerQuestion =>
      'Какво мога да сканирам със скенера на Kute: адреси, фактури, QR кодове, и какво става след сканиране?';

  @override
  String get barBackupLabel => 'Защо резервно копие?';

  @override
  String get barBackupQuestion =>
      'Защо трябва да направя резервно копие на портфейла си, какво е фразата за възстановяване и как да я пазя на сигурно място?';

  @override
  String get barReceiptLabel => 'Какво се случи тук?';

  @override
  String get barReceiptQuestion =>
      'Обясни ми тази разписка за транзакция: какво е преместено, таксите, статуса и какво означава всеки ред';

  @override
  String get barAskSalSub => 'Питай Sal за този екран';

  @override
  String get barMoveMoney => 'Прехвърли пари';

  @override
  String get barMoveMoneySub => 'питай Sal къде да отидат';

  @override
  String get barAskWhatNext => 'Питай Sal какво следва';

  @override
  String get barAskAboutKute => 'Питай Sal за Kute';

  @override
  String get searchHomeRecent => 'Скорошни';

  @override
  String get searchHomeClear => 'Изчисти';

  @override
  String get searchScopeTitle => 'Търси в';

  @override
  String get searchShowMore => 'Покажи още';

  @override
  String get shareSendToAnyone => 'Изпрати на всеки';

  @override
  String get shareSendToAnyoneSubtitle => 'Линк, който вземат с Kute';

  @override
  String get shareWhoIsItFor => 'За кого е?';

  @override
  String get shareFirstNameHint => 'Име (по избор)';

  @override
  String get shareCreateLink => 'Създай линк';

  @override
  String get shareCreatingLink => 'Създаване на линк';

  @override
  String get shareCreateFailed =>
      'Линкът не можа да се създаде. Опитай отново.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount в Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, изпратих ти $amount с Kute. Вземи тук: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Изпратих ти $amount с Kute. Вземи тук: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, изпратих ти прогноза в Kute: $outcome за $title, $amount. Вземи я: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Изпратих ти прогноза в Kute: $outcome за $title, $amount. Вземи я: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, изпратих ти инвестиция в Kute: $outcome за $title, $amount. Вземи я: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Изпратих ти инвестиция в Kute: $outcome за $title, $amount. Вземи я: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Линкът е изпратен · чака $name да го вземе';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Линкът е изпратен · чака да бъде взет';

  @override
  String get shareLinkClaimedReady => 'Взето · готово за изпращане';

  @override
  String get shareLinkPaid => 'Изпратено';

  @override
  String get shareLinkCancelled => 'Отменено';

  @override
  String get shareLinkExpired => 'Изтекло';

  @override
  String get shareLinkCancel => 'Отмени линка';

  @override
  String get shareLinkCancelFailed =>
      'Линкът не можа да се отмени. Опитай отново.';

  @override
  String get shareLinkShareAgain => 'Сподели отново';

  @override
  String get sharePendingLinksTitle => 'Изпратени линкове';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name взе твоите $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Твоите $amount са взети';
  }

  @override
  String get shareClaimedPromptBody =>
      'Изпрати сега, за да завършиш. Средствата напускат портфейла ти само когато потвърдиш.';

  @override
  String get shareSendNow => 'Изпрати сега';

  @override
  String get shareLater => 'По-късно';

  @override
  String get storageWarningBackupTitle => 'Запиши своите 12 думи';

  @override
  String get storageWarningBackupBody =>
      'Този портфейл е в този браузър. Браузърът може да изтрие данните на сайта, ако не го отваряш 7 дни. Твоите 12 думи са единственият начин да си го върнеш.';

  @override
  String get storageWarningHomeScreenTitle => 'Добави Kute към началния екран';

  @override
  String get storageWarningHomeScreenBody =>
      'На началния екран Kute пази данните си, дори ако не го отваряш известно време. Отвори менюто Сподели и избери Добавяне към началния екран. Там Kute започва празен: докосни Вход и въведи своите 12 думи.';

  @override
  String get storageWarningDockTitle => 'Добави Kute в Dock';

  @override
  String get storageWarningDockBody =>
      'В Safari избери Файл, после Добавяне в Dock. Така Kute се отваря от Dock като отделно приложение, извън Safari. Започва празен: избери Вход и въведи своите 12 думи.';

  @override
  String get shareSendFailed =>
      'Изпращането не успя. Kute ще попита отново при следващото отваряне.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ти изпрати $amount';
  }

  @override
  String get claimSomeone => 'Някой';

  @override
  String claimMarketLine(String market) {
    return 'за прогноза за $market';
  }

  @override
  String get claimButton => 'Вземи';

  @override
  String get claimClaiming => 'Взимане';

  @override
  String get claimOnItsWay => 'На път е';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Пристига, когато $sender отвори Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ти изпрати прогноза';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ти изпрати инвестиция';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Чака се $sender да го изпрати';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount са в твоите Долари';
  }

  @override
  String get claimPlacePrediction => 'Направи прогнозата';

  @override
  String get claimPlaceInvestment => 'Направи инвестицията';

  @override
  String get claimOpenMarket => 'Отвори пазара';

  @override
  String get claimAlreadyClaimed => 'Този линк вече е взет.';

  @override
  String get claimExpired => 'Този линк е изтекъл.';

  @override
  String get claimUnavailable => 'Този линк не е наличен.';

  @override
  String get claimFailed => 'Взимането не успя. Опитай отново.';

  @override
  String get claimNeedsWallet =>
      'Портфейлът ти още се подготвя. Опитай отново след малко.';

  @override
  String get shareMarketShareLink => 'Изпрати линка';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Виж това в Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% шанс';
  }

  @override
  String get sendRecipientSearchHint => 'Име, телефон или крипто адрес';

  @override
  String get sendRecipientSearchHintNoPhone => 'Име или крипто адрес';

  @override
  String get sendMoveToYourDollars => 'Премести в твоите Долари';

  @override
  String get sendMoveToYourBitcoin => 'Премести в твоя Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Изпрати на $name';
  }

  @override
  String get sendWhatSubtitle => 'Какво изпращаш?';

  @override
  String get sendWhatGift => 'Прогноза или инвестиция';

  @override
  String get sendDollarsTitle => 'Изпрати долари';

  @override
  String sendCoinTitle(String coin) {
    return 'Изпрати $coin';
  }

  @override
  String get sendContacts => 'Контакти';

  @override
  String get sendToAFriend => 'Изпрати на приятел';

  @override
  String get sendToAFriendSub => 'Вземат го с Kute, без нужда от портфейл';

  @override
  String get sendDollarsToAFriend => 'Изпрати долари на приятел';

  @override
  String get sendSomeoneElse => 'Някой друг';

  @override
  String get sendAllowContactsInSettings => 'Разреши контактите в Настройки';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute може да показва само контакти, които разрешиш';

  @override
  String get sendNoContactsMatch => 'Няма съвпадащи контакти';

  @override
  String get sendContactsSearchHint => 'Търси контакти';

  @override
  String get sendContactsSeeYours => 'Виж контактите си';

  @override
  String get sendContactsSeeYoursSub =>
      'Изпращай на приятели от телефонния си указател';

  @override
  String sendLinkToPhone(String phone) {
    return 'Изпрати линк до $phone';
  }

  @override
  String get sendBadgeKute => 'В Kute';

  @override
  String get sendBadgeLightning => 'Lightning адрес';

  @override
  String get usdReceiveFromYourBitcoin => 'От твоя Bitcoin';

  @override
  String get receiveFromYourDollars => 'От твоите Долари';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount в Долари';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin и Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Не е $network адрес';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Изпрати прогноза или инвестиция';

  @override
  String get sendPickMarketSub => 'Потърси пазар, после избери страната';

  @override
  String get sendPickMarketSearchHint => 'Търси в прогнози и инвестиции';

  @override
  String get sendPickMarketNoResults => 'Няма съвпадения';

  @override
  String get sendPickSideSub => 'Избери страната, която получават';

  @override
  String get shareSendAgainWhatsApp => 'Изпрати отново през WhatsApp';

  @override
  String get shareSendAgainSms => 'Изпрати отново чрез SMS';

  @override
  String get sendToLabel => 'Получател';

  @override
  String get predictionsChance => 'шанс';

  @override
  String get actionSoon => 'Скоро';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Купи долари';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Този мениджър на пароли не може да пази портфейла ти в Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Не поддържа ключа, от който Kute се нуждае, затова нищо не беше създадено.';

  @override
  String get passkeyPrfUseApplePasswords => 'Използвай Apple Пароли';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Използвай Мениджъра на пароли на Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Избери Пароли, когато бъдеш попитан';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Избери Мениджъра на пароли на Google, когато бъдеш попитан';

  @override
  String get passkeyPrfUsePhraseInstead => 'Използвай фраза за възстановяване';

  @override
  String get passkeyPrfTryAgain => 'Опитай отново';

  @override
  String get passkeyPrfSignInTitle =>
      'Този мениджър на пароли не върна ключа ти за Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Нищо не е променено. Опитай отново и избери мениджъра на пароли, в който е ключът ти за достъп до Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Не поддържа ключа, от който Kute се нуждае, за да отвори портфейла ти. Вместо това възстанови с фразата за възстановяване.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Възстанови с фразата за възстановяване';

  @override
  String get passkeyChoiceWorksWithApple => 'Работи с Apple Пароли';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Работи с Мениджъра на пароли на Google';

  @override
  String get sendRecipientSendingTo => 'Изпращане до';

  @override
  String get sendRecipientChange => 'Смени';

  @override
  String get sendOtherContacts => 'Други контакти';

  @override
  String get chartSheetTitle => 'Графика';

  @override
  String get chartIndEmaNote => 'Краткосрочен тренд, който се обръща бързо';

  @override
  String get chartIndBb => 'Ленти на Болинджър';

  @override
  String get chartIndBbNote => 'Колко обикновено се люшка цената';

  @override
  String get chartIndRsiNote => 'Дали покупките или продажбите са прекалени';

  @override
  String get chartIndMacdNote => 'Моментумът се обръща нагоре или надолу';

  @override
  String get chartIndVwapNote => 'Средна платена цена, претеглена по обем';

  @override
  String get chartIndVolumeNote => 'Колко е търгувано във всеки период';

  @override
  String get chartReset => 'Нулиране';

  @override
  String chartPaneLimit(String name) {
    return '$name е изключен: под графиката се побират два';
  }

  @override
  String get chartToolCursor => 'Курсор';

  @override
  String get chartToolHorizontalLine => 'Хоризонтална линия';

  @override
  String get chartToolPriceLine => 'Ценова линия';

  @override
  String get chartPriceLines => 'Ценови линии';

  @override
  String get chartPriceLineNew => 'Нова линия';

  @override
  String get chartPriceLineNewNote => 'Проверява се само докато Kute е отворен';

  @override
  String get chartPriceLineAbove => 'Над цената';

  @override
  String get chartPriceLineBelow => 'Под цената';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Достигната $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin достигна $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Имате $count ценови линии. Премахнете една, за да добавите друга.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Това е текущата цена. Изберете ниво над или под нея.';

  @override
  String get chartPriceLineTooFar =>
      'Това е твърде далеч от цената. Изберете по-близко ниво.';

  @override
  String get chartPriceLineRemoveTitle =>
      'Да се премахне ли тази ценова линия?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin при $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Премахване';

  @override
  String get chartMoreTools => 'Още';

  @override
  String get chartColor => 'Цвят';

  @override
  String get chartBlueColor => 'Синьо';

  @override
  String get chartLineSolid => 'Плътна линия';

  @override
  String get chartLineDashed => 'Пунктирна линия';

  @override
  String get chartExtendLine => 'Удължи надясно';

  @override
  String get chartLock => 'Заключи';

  @override
  String get chartUnlock => 'Отключи';

  @override
  String get chartDuplicate => 'Дублирай';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Докосни първата точка: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Сега докосни втората точка.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool остава избран. Докосни го, за да спреш.';
  }

  @override
  String get chartHintLocked => 'Заключено. Отключи, за да го преместиш.';

  @override
  String get chartHintPickToolKeep =>
      'Избери инструмент. Докосни два пъти, за да остане избран.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Търгува се в $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, търгуван в $venue чрез Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, търгуван в Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'безсрочен договор върху криптотокен';

  @override
  String get hlAboutKindStockPerp => 'безсрочен договор, свързан с акция';

  @override
  String get hlAboutKindCommodityPerp => 'безсрочен договор, свързан със стока';

  @override
  String get hlAboutKindIndexPerp => 'безсрочен договор, свързан с индекс';

  @override
  String get hlAboutKindFxPerp => 'безсрочен договор върху валутна двойка';

  @override
  String get hlAboutKindPreIpoPerp =>
      'безсрочен договор върху частна компания преди IPO';

  @override
  String get hlAboutKindRatesPerp => 'безсрочен договор върху лихвен процент';

  @override
  String get hlAboutKindPerp => 'безсрочен договор';

  @override
  String get hlAboutKindSpot => 'спот токен';

  @override
  String get hlAboutKindStockSpot => 'спот токен, следващ акция';

  @override
  String get hlAboutKindCommoditySpot => 'спот токен, следващ стока';

  @override
  String get hlAboutKindIndexSpot => 'спот токен, следващ индекс';

  @override
  String get receiptAskWhatHappened => 'Какво се случи тук?';

  @override
  String receiptCardOnSide(String side) {
    return 'Аз съм за $side';
  }

  @override
  String get receiptCardEntryChance => 'Шанс, когато влязох';

  @override
  String get receiptCardCashedOut => 'Осребрено';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Продадено за $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Не и този път';

  @override
  String get receiptCardPaidOut => 'Изплатено';

  @override
  String get receiptCardMoved => 'Преместено';

  @override
  String get receiptEdgeNoBank =>
      'Нито една банка не пострада при това плащане.';

  @override
  String get receiptEdgeSentNext => 'Изпратено. Следващото.';

  @override
  String get receiptEdgeLanded => 'Пристигна. Без попълване на формуляри.';

  @override
  String get receiptEdgeIncoming => 'На път е. Търпението е функция.';

  @override
  String get receiptEdgeMoved => 'Същите пари. По-добро място.';

  @override
  String get receiptEdgeStacked => 'Натрупах още малко.';

  @override
  String get receiptEdgeTookSome => 'Прибрах малко от масата.';

  @override
  String get receiptEdgeLockedIn => 'Решено. Сега чакаме.';

  @override
  String get receiptEdgeOnRecord => 'Моята прогноза. Официално.';

  @override
  String get receiptEdgeTookWin => 'Взех печалбата и си тръгнах.';

  @override
  String get receiptEdgeCutIt => 'Отрязах го. Продължавам.';

  @override
  String get receiptEdgeInAndOut => 'Влязох и излязох.';

  @override
  String get receiptEdgeWrongToday => 'Грешах днес. Утре пак.';

  @override
  String get receiptEdgeLesson => 'Урокът е платен изцяло.';

  @override
  String get receiptEdgeCollected => 'Познах. Прибрах.';

  @override
  String get receiptEdgeOpened => 'Вътре съм. Сега е ред на пазара.';

  @override
  String get receiptResult => 'Резултат';

  @override
  String get categoryFilterPrompt => 'Филтър';

  @override
  String activityPaidFrom(String source) {
    return 'Платено от $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Платено от $first и $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Следващ · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset нагоре или надолу · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset нагоре или надолу · $minutes мин';
  }

  @override
  String get sendFrequent => 'Чести';

  @override
  String get sendAllContacts => 'Всички контакти';

  @override
  String get shareCardReadyTitle => 'Картата ти е готова';

  @override
  String shareCardToday(String change) {
    return '$change днес';
  }

  @override
  String shareCardForNamed(String name) {
    return 'За $name';
  }

  @override
  String get shareCardForYou => 'За теб';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, избор за теб';
  }

  @override
  String get shareCardPickForYou => 'Избор за теб';

  @override
  String get shareCardInvestmentForYou => 'Инвестиция за теб';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, инвестиция за теб';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome да спечели';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'в биткойн · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Вземи го в Kute';

  @override
  String get shareEdgeStockEarly => 'Някои от нас купуват преди заглавията.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Нагоре с $change. Моля.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Казах ти.';
  }

  @override
  String get shareEdgeStockDiscount => 'Намаление, не катастрофа.';

  @override
  String get shareEdgeStockPanic => 'Купувам, докато ти се паникьосваш.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance казват: рано, не грешно.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance от тълпата греши.';
  }

  @override
  String get shareEdgePredictionDare => 'Избери другата страна. Ако смееш.';

  @override
  String get shareEdgePredictionPolitics => 'Анкетите са мнения. Това са пари.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome или нищо.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Харчи разумно. Или не.';

  @override
  String get shareEdgeMoneyFlex => 'Приеми го като флекс.';

  @override
  String get shareEdgeMoneyBitcoin => 'Безплатен биткойн. Рядка гледка.';

  @override
  String get shareEdgeBragPattern => 'Не е късмет. Разпознаване на модели.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, докато ти скролваше.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Дълбоко на минус, но още търгувам.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Изграждане на характер, по $amount.';
  }

  @override
  String get shareEdgePatience => 'Търпението също е позиция.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Шанс за $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount за $outcome';
  }

  @override
  String get bragMyPosition => 'Моята позиция';

  @override
  String get shareCardOutcomeYes => 'Да';

  @override
  String get shareCardOutcomeNo => 'Не';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, ръст $change днес';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, спад $change днес';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: имплицитна цена $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price за барел';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price за унция';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Пазарите дават на $outcome $chance шанс';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Пазарите дават $chance шанс';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Фаворит: $outcome с $chance срещу $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Фаворит: $outcome с $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance за победа';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance шанс да се случи';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance шанс за $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance вероятност да се случи';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance вероятност за $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance казват да';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance казват не';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance шанс';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, приятел ти изпраща';
  }

  @override
  String get claimCardFromFriend => 'Приятел ти изпраща';

  @override
  String claimCardPickNamed(String name) {
    return '$name, приятел ти изпраща своя избор';
  }

  @override
  String get claimCardPick => 'Приятел ти изпраща своя избор';

  @override
  String get claimCardTapClaim => 'Твои са. Натисни Вземи.';

  @override
  String get bragWonCaps => 'Познах';

  @override
  String bragWonFrom(String entry) {
    return 'Спечелено от $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Платено $paid · Изплатено $payout';
  }

  @override
  String get bragWonAction => 'Похвали се с тази печалба';

  @override
  String get bragEdgeWonReceipts => 'Приключи. Доказателствата са налице.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Влязох при $entry. Оказах се прав.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount за точната прогноза.';
  }

  @override
  String get challengeToggle => 'Предизвикай ги';

  @override
  String get challengeToggleSub => 'Предизвикай ги да изберат другата страна';

  @override
  String get challengeCaps => 'Предизвиквам те';

  @override
  String challengeCapsNamed(String name) {
    return '$name, предизвиквам те';
  }

  @override
  String get challengeCapsRecipient => 'Приятел те предизвиква';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, предизвикан си';
  }

  @override
  String get challengeMySide => 'Моята страна';

  @override
  String get challengeFriendSide => 'Приятелят';

  @override
  String get challengeYourSide => 'Твоята страна?';

  @override
  String challengeStake(String amount) {
    return '$amount за игра, от мен';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'За $side съм. Греша ли? Избери другата страна.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Казвам $side. Ще спориш ли?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Докажи, че греша.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Избрах $side. Твой ход.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Без уловки. Проверих.';

  @override
  String get shareEdgeMoneyMakeItText => 'Пари, но като съобщение.';

  @override
  String get shareEdgeMoneyLowBar => 'По-бързо от банка. Ниска летва.';

  @override
  String get shareEdgeMoneyNoForms => 'Без бланки. Без празни приказки.';

  @override
  String get shareEdgeMoneyActNatural => 'Изненада. Дръж се естествено.';

  @override
  String get shareEdgeMoneyInAdvance => 'Няма защо. Предварително.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, без въпроси.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Подарък. Не заем. Вероятно.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Не ги харчи наведнъж.';

  @override
  String get shareEdgeMoneyGetUsed => 'Не свиквай с това.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Пратено с любов. И малко его.';

  @override
  String get shareEdgeMoneyNoBank => 'Никоя банка не беше питана.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Биткойн. Борави с търпение.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Трупай отговорно.';

  @override
  String get shareEdgeMoneyNoLecture => 'Биткойн. Без лекции.';

  @override
  String get shareEdgeMoneyTinySats => 'Малко сатоши. Голяма отговорност.';

  @override
  String get shareEdgeMoneySameDollars => 'Дигитални долари. Същите долари.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Кеш, но без плика.';

  @override
  String get shareEdgeMoneyNoExchange => 'Долари. Без летищен курс.';

  @override
  String get shareEdgePickScreenshot => 'Моят избор. Снимай екрана.';

  @override
  String get shareEdgePickSaidFirst => 'Категория: първо го чу от мен.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Окончателно.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Не е съвет. Просто силно мнение.';

  @override
  String get shareEdgePickDidReading => 'Домашното е написано. Почти.';

  @override
  String get shareEdgePickToldYouSo => 'Пазя го за „казах ти“.';

  @override
  String get shareEdgePickConviction => 'Убедеността ми отива.';

  @override
  String get shareEdgePickNotFree => 'Мненията са безплатни. Това не е.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount казват $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Малко драма. Много убеденост.';

  @override
  String get shareEdgePickInsufferable => 'Ако позная, няма живот с мен.';

  @override
  String get shareEdgePickRevolutionary => 'Подкрепям фаворита. Революционно.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance са съгласни. Умна тълпа.';
  }

  @override
  String get shareEdgePickSafePick => 'Сигурен избор. Пак е избор.';

  @override
  String get shareEdgePickWithOdds => 'Следвам шансовете. Шокиращо.';

  @override
  String get shareEdgePickOnPurpose => 'Аутсайдер. Нарочно.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Само $chance го виждат. Устройва ме.';
  }

  @override
  String get shareEdgePickLongShot => 'Малък шанс. Без дълги обяснения.';

  @override
  String get shareEdgePickContrarian => 'Срещу течението. Съзнателно.';

  @override
  String get shareEdgeTopicDebates => 'Дебатите са шум. Шансовете не.';

  @override
  String get shareEdgeTopicCoach => 'Днес всички са треньори.';

  @override
  String get shareEdgeTopicVolatility => 'Волатилност включена. Без доплащане.';

  @override
  String get shareEdgeTopicMinutes => 'Прочети протокола. Целия.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Избери страна. Или само гледай.';

  @override
  String get shareEdgeMarketHasOdds => 'Всеки има мнение. Това има проценти.';

  @override
  String get shareEdgeMarketUntilResolves => 'Всеки е експерт до развръзката.';

  @override
  String get shareEdgeMarketGroupChat => 'За груповия чат: ето шансовете.';

  @override
  String get shareEdgeMarketHotTakes => 'Горещи мнения? Ето и шансовете.';

  @override
  String get shareEdgeMarketJustMarket => 'Не е съвет. Просто пазарът.';

  @override
  String get shareEdgeMarketOddsMove => 'Шансовете се менят. Въпросът не.';

  @override
  String get shareEdgeMarketYourCall => 'Ти решаваш. Без натиск.';

  @override
  String get shareEdgeMarketDiscuss => 'Обсъди. Спокойно.';

  @override
  String get shareEdgeMarketWhereLand => 'Ти на чия страна си?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance казват $side. Коментари?';
  }

  @override
  String get shareEdgeMarketHarder => 'Да или не. Не е толкова лесно.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Един въпрос. Два отговора.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance не е гаранция.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Прост въпрос. Сложни чувства.';

  @override
  String get shareEdgeMarketLikely => 'Вероятно не значи сигурно.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader води. Нищо не е решено.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance не е коронация.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Графиката: $leader. Историята: чакай.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Фаворит днес. Питай пак утре.';

  @override
  String get shareEdgeMarketCrowdedField => 'Много кандидати. Един отговор.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader на $chance. Не превключвай.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning =>
      'Да водиш не значи да победиш.';

  @override
  String get shareEdgeMarketNotSureThing => 'Фаворит, не сигурна работа.';

  @override
  String get shareEdgeMarketUpsets => 'Изненади има. Фаворити също.';

  @override
  String get shareEdgeMarketGameDecides => 'Решава играта. Не коментарите.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Шансовете не играят мача.';

  @override
  String get shareEdgeMarketScoreboard => 'Приказки сега. Резултат после.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Давай, пробвай.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'За $side съм. Това е предупреждение.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Стига приказки. Избирай.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Страх ли те е? Разбираемо.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Освен ако не знаеш по-добре.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'За $side съм. Твой ред да грешиш.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, и не съжалявам.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Избрах $side. Другата страна е твоя.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Убеди ме в обратното.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Ще се видим при развръзката.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'За $side съм. Носи доказателства.';
  }

  @override
  String get shareEdgeStockJustChart => 'Не е съвет. Просто графика.';

  @override
  String get shareEdgeStockFeelings => 'Графиката не я е грижа за чувства.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Звучи ли ти познато?';
  }

  @override
  String get shareEdgeStockActNormal => 'Зелен ден. Дръж се нормално.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Спокойно. Едва $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Не казвам, че знаех. Но знаех.';

  @override
  String get shareEdgeStockTomorrow => 'Днес нагоре. Утре не е мой проблем.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Зеленото отива на $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Графиката нагоре. Егото стабилно.';

  @override
  String get shareEdgeStockDontClap => 'Не ръкопляскай. Само гледай.';

  @override
  String get shareEdgeStockDoubleDigits => 'Двуцифрено. Ще го позволя.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Нагоре с $change. Как са шортовете?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Днес на червено. Спокойствие.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Надолу с $change. Виж по-широко.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Спадове има. Паниката е по избор.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Надолу с $change. Развитие на героя.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Спад, не обрат в сюжета.';

  @override
  String get shareEdgeStockStillHere => 'Днес надолу. Още съм тук.';

  @override
  String get shareEdgeStockAsIntended => 'Волатилност: работи както трябва.';

  @override
  String get shareEdgeStockBadDay => 'Всяка графика има лош ден.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Надолу с $change. Дълбоко дишай.';
  }

  @override
  String get shareEdgeStockRiveting => 'Нищо не стана. Вълнуващо.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Спокоен ден. Скучното е подценено.';

  @override
  String get shareEdgeStockSideways => 'И встрани е посока.';

  @override
  String get shareEdgeStockSuspicious => 'Днес без драма. Подозрително.';

  @override
  String get shareEdgeStockNap => 'Графиката подремна.';

  @override
  String get shareEdgeStockPaintDry => 'Гледам как съхне боя. Професионално.';

  @override
  String get shareEdgeStockUnchanged => 'Без промяна. Без притеснения.';

  @override
  String get shareEdgeStockShortUnbothered => 'Шорт. Без стрес.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Не всичко върви нагоре.';

  @override
  String get shareEdgeStockGravity => 'Гравитацията също е стратегия.';

  @override
  String get shareEdgeStockShortHype => 'Шортвам хайпа. Учтиво.';

  @override
  String get shareEdgeStockShortContrarian => 'Срещу течението, с графика.';

  @override
  String get shareEdgeStockFlipSide => 'Някой трябва да е от другата страна.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Надолу с $change. По план.';
  }

  @override
  String get shareEdgeStockICanWait => 'Днес нагоре. Мога да чакам.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Тихо на плюс.';

  @override
  String get shareEdgeBragGreenSuits => 'Зеленото ми отива.';

  @override
  String get shareEdgeBragCopyMe => 'Обяснение? За да ме копираш ли?';

  @override
  String get shareEdgeBragHumbleWorking => 'Скромност? Работя по въпроса.';

  @override
  String get shareEdgeBragNotVibes => 'Резултати, а не вайб.';

  @override
  String get shareEdgeBragMildlyPleased => 'Без изненада. Леко доволство.';

  @override
  String get shareEdgeBragNotAPromise => 'Минали резултати. Не обещание.';

  @override
  String get shareEdgeBragBeforeItChanges =>
      'Снимай екрана, преди да се смени.';

  @override
  String get shareEdgeBragMainCharacter => 'Енергия на главен герой.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Сега ще ти дойда в повече.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Това е моята спокойна версия.';

  @override
  String get shareEdgeBragAllegedly => 'Голямо число. Малко его. Уж.';

  @override
  String get shareEdgeBragStillAWin => 'Малка победа. Пак е победа.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Рим не е построен за ден.';
  }

  @override
  String get shareEdgeBragModest => 'Скромно. Като мен.';

  @override
  String get shareEdgeBragHumbled => 'Временно смирение.';

  @override
  String get shareEdgeBragRedPhase => 'Червеното е просто фаза.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Минус $amount. С включени уроци.';
  }

  @override
  String get shareEdgeBragNotOut => 'На минус, не вън от играта.';

  @override
  String get shareEdgeBragGrowth => 'Публикувам загубите си. Растеж.';

  @override
  String get shareEdgeBragHumbleEra => 'Това е моята смирена ера.';

  @override
  String get shareEdgeBragOnTheChin => 'Поех удара. С достойнство.';

  @override
  String get shareEdgeBragNotMyBest => 'Слаб ход. Но не последен.';

  @override
  String get shareEdgeBragDignified => 'На червено, но с достойнство.';

  @override
  String get shareEdgeBragTuition => 'Загубите са учебна такса.';

  @override
  String get shareEdgeBragNetCalm => 'Нето нула. Нето спокойствие.';

  @override
  String get shareEdgeBragBalanced => 'Равно. Идеално балансирано.';

  @override
  String get shareEdgeBragDidntPanic => 'Без печалба. Без загуба. Без паника.';

  @override
  String get shareEdgeBragUndefeated => 'Нулата е непобедена.';

  @override
  String get shareEdgeBragWithStyle => 'Настрани, със стил.';

  @override
  String get shareEdgeBragSharedAnyway => 'Нищо за гледане. Споделям все пак.';

  @override
  String get shareEdgeBragSteadyHands => 'Права линия. Стабилни ръце.';

  @override
  String get shareEdgeBragBlinked => 'Пазарът мигна. Аз не.';

  @override
  String get shareEdgeBragEvenTemper => 'Равно. Като нрава ми.';

  @override
  String get shareEdgeBragNoDrama => 'Нула драма. Нула промяна.';

  @override
  String get bragEdgeWonToldPolitely => 'Казах ти. Учтиво.';

  @override
  String get bragEdgeWonNormal => 'Познах. Ще се държа нормално.';

  @override
  String get bragEdgeWonMyFavour => 'Приключи в моя полза.';

  @override
  String get bragEdgeWonPaysSometimes => 'Правотата се отплаща. Понякога.';

  @override
  String get bragEdgeWonAgreed => 'Пазарът се съгласи. Накрая.';

  @override
  String get bragEdgeWonMySide => 'Моята страна не ме подведе.';

  @override
  String get bragEdgeWonThenPayout => 'Търпение, после изплащане.';

  @override
  String get bragEdgeWonNoNotes => 'Без забележки.';

  @override
  String get bragEdgeWonFutureSelf => 'Скрийншот за бъдещото ми аз.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Първо рано, после точно.';

  @override
  String get bragEdgeWonCollecting => 'Тихо прибирам.';

  @override
  String get bragEdgeWonNotSurprised => 'Изненада? Не и за мен.';

  @override
  String get receiptEdgeSentNoHold => 'Пратено. Без музика на изчакване.';

  @override
  String get receiptEdgeSentBeforeBank => 'Готово преди банката да отвори.';

  @override
  String get receiptEdgeSentDrama => 'Парите тръгнаха. Драмата не.';

  @override
  String get receiptEdgeSentBusinessDays => 'Секунди, не работни дни.';

  @override
  String get receiptEdgeSentThankLater => 'Пратено. Благодари ми после.';

  @override
  String get receiptEdgeSentEfficient => 'Щедро и ефективно.';

  @override
  String get receiptEdgeSentOneTap => 'Едно докосване. Без формуляри.';

  @override
  String get receiptEdgeSentPaidUp => 'Платено. Продължаваме.';

  @override
  String get receiptEdgeSentAdult => 'Уредено. Като голям човек.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, изпратени за секунди.';
  }

  @override
  String get receiptEdgeSentSaga => 'Да пратиш пари не бива да е сага.';

  @override
  String get receiptEdgeReceivedCasual => 'Платиха ми. Спокойно, нищо особено.';

  @override
  String get receiptEdgeReceivedNoted => 'Получено. Отбелязано. Оценено.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount в джоба. Без вълнение.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Дойде преди „благодаря“-то.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Пари вътре. Настроение нагоре.';

  @override
  String get receiptEdgeReceivedGrace => 'Прието с класа.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Не се наложи да питам два пъти.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Извънреден ден за заплата.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Пристигна. Без банка по средата.';

  @override
  String get receiptEdgeReceivedCompliments => 'Приемам комплименти и преводи.';

  @override
  String get receiptEdgeIncomingAlmost => 'Почти пристига. Не стой над екрана.';

  @override
  String get receiptEdgeIncomingLoading => 'Зарежда се. Без паника.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'На път е. Опресняването не помага.';

  @override
  String get receiptEdgeIncomingNotChecking => 'На път е. Не проверявам.';

  @override
  String get receiptEdgeIncomingPending => 'В изчакване. Като всичко хубаво.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Идва. Режим търпение: включен.';

  @override
  String get receiptEdgeIncomingSnacks => 'На път. Закуските не са включени.';

  @override
  String get receiptEdgeIncomingMinute => 'Хубавите неща отнемат минутка.';

  @override
  String get receiptEdgeIncomingMotion => 'Пари в движение.';

  @override
  String get receiptEdgeIncomingWatched => 'Гледан превод не пристига.';

  @override
  String get receiptEdgeMovedFurniture => 'Пренареждам мебелите.';

  @override
  String get receiptEdgeMovedDidntLose => 'Преместих ги. Не ги загубих.';

  @override
  String get receiptEdgeMovedPockets => 'Ляв джоб, десен джоб.';

  @override
  String get receiptEdgeMovedRelocated => 'Пари, преместени.';

  @override
  String get receiptEdgeMovedNewRoom => 'Същият собственик. Нова стая.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Домакинска работа, но с пари.';

  @override
  String get receiptEdgeMovedShuffle => 'Стратегическа рокада.';

  @override
  String get receiptEdgeMovedGrownUp => 'Местя пари като голям човек.';

  @override
  String get receiptEdgeMovedOrganised => 'Подредено. За кратко.';

  @override
  String get receiptEdgeMovedTidying => 'Просто подреждам.';

  @override
  String get receiptEdgeMovedAllocating => 'Разпределям. Много спокойно.';

  @override
  String get receiptEdgeBoughtOverthink => 'Без много мислене.';

  @override
  String get receiptEdgeBoughtPile => 'Добавено към купчината.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Тихо натрупване.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Не казах на никого. Досега.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Купувам, не гоня момента.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount убеденост.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Първо: купи. После: търпение.';

  @override
  String get receiptEdgeBoughtNoise => 'Купувам. Игнорирам шума.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Купих. Връщам се към деня си.';

  @override
  String get receiptEdgeBoughtShoes => 'Някои купуват маратонки.';

  @override
  String get receiptEdgeSoldKeptCool => 'Продадох малко. Запазих спокойствие.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Обменено. Без съжаление. Засега.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Продадено. Не гледам цената повече.';

  @override
  String get receiptEdgeSoldLiquidity => 'Ликвидност: придобита.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Взех парите. Оставих драмата.';

  @override
  String get receiptEdgeSoldSleeping => 'Продадено. Спя спокойно.';

  @override
  String get receiptEdgeSoldCashPosition => 'И кешът е позиция.';

  @override
  String get receiptEdgeSoldDeliberately => 'Минах на кеш. Нарочно.';

  @override
  String get receiptEdgeSoldPressed => 'Бутон „Продай“: натиснат. Спокойно.';

  @override
  String get receiptEdgeSoldLittleCash => 'Малко кеш никога не вреди.';

  @override
  String get receiptEdgePredictedCommitted => 'Решено. Почти.';

  @override
  String get receiptEdgePredictedHardPart => 'Чакането е най-трудното.';

  @override
  String get receiptEdgePredictedSkin => 'Мнение, вече подкрепено с пари.';

  @override
  String get receiptEdgePredictedNails => 'Готово. Ноктите са цели.';

  @override
  String get receiptEdgePredictedTookSide => 'Избрах страна. Хладнокръвно.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Не е съвет. Просто моята страна.';

  @override
  String get receiptEdgePredictedResolution => 'Ще се видим при развръзката.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount за $side. Това е.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Вътре. Нагоре. Вън.';

  @override
  String get receiptEdgeUpEgo => 'Взех печалбата. Оставих егото.';

  @override
  String get receiptEdgeUpWhileGreen => 'Излязох, докато беше зелено.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Да знаеш кога да спреш е умение.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Тук приключих.';
  }

  @override
  String get receiptEdgeUpBooked => 'Осчетоводено.';

  @override
  String get receiptEdgeUpNoEncore => 'Зелен изход. Без бис.';

  @override
  String get receiptEdgeUpGreed => 'Алчността не е стратегия.';

  @override
  String get receiptEdgeUpDiscipline => 'Излязох на плюс. Рядка дисциплина.';

  @override
  String get receiptEdgeUpWinIsWin => 'Победата си е победа.';

  @override
  String get receiptEdgeDownDignity => 'Спрях загубата. Запазих достойнство.';

  @override
  String get receiptEdgeDownExits => 'И изходите са умение.';

  @override
  String get receiptEdgeDownQuick => 'Сбърках, но бързо.';

  @override
  String get receiptEdgeDownLessonKept => 'Рано навън. Урокът остава.';

  @override
  String get receiptEdgeDownStubborn => 'По-добре навън, отколкото инат.';

  @override
  String get receiptEdgeDownTookL => 'Приех загубата. Бележката я пазя.';

  @override
  String get receiptEdgeDownNotMyDay => 'Затворих. Не е моят ден.';

  @override
  String get receiptEdgeDownZeroTears => 'Червен изход. Нула сълзи.';

  @override
  String get receiptEdgeDownHalfSkill => 'Да признаеш е половината умение.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Учебната такса е платена.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Отиване и връщане. Без сувенири.';

  @override
  String get receiptEdgeFlatWiser => 'Пак на старта. С повече опит.';

  @override
  String get receiptEdgeFlatZeroStress => 'Нула печалба. Нула стрес.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ни лук ял, ни лук мирисал.';

  @override
  String get receiptEdgeFlatShrugged => 'Пазарът сви рамене. Аз също.';

  @override
  String get receiptEdgeFlatStory => 'Нетен резултат: история.';

  @override
  String get receiptEdgeLostNextQuestion => 'Следващ въпрос.';

  @override
  String get receiptEdgeLostRudely => 'Пазарът не се съгласи. Грубо.';

  @override
  String get receiptEdgeLostHumour => 'Загубих една. Хуморът остава.';

  @override
  String get receiptEdgeLostCompany => 'Грешно, но в добра компания.';

  @override
  String get receiptEdgeLostOnMe => 'Тази е за моя сметка.';

  @override
  String get receiptEdgeLostConfidence => 'По-лек портфейл. Същата увереност.';

  @override
  String get receiptEdgeLostWrongly => 'Познах. Наобратно.';

  @override
  String get receiptEdgeLostGraceful => 'Да губиш с класа е флекс.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Шансовете си бяха шансове.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Продължавам. Вече съм другаде.';

  @override
  String get receiptEdgeLostUpLesson => 'Минус прогноза. Плюс урок.';

  @override
  String get receiptEdgePaidResolved => 'Приключи. Получено.';

  @override
  String get receiptEdgePaidNormal => 'Изплатено. Държа се нормално.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, изплатени изцяло.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Изплащане. Спонсор: правотата.';

  @override
  String get receiptEdgeOpenedPulse => 'Позиция отворена. Пулс нормален.';

  @override
  String get receiptEdgeOpenedCalmly => 'Влязох спокойно. Ще изляза спокойно.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Влязох при $price. Отбелязано.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Вътре. Не опреснявам всяка минута.';

  @override
  String get receiptEdgeOpenedSized => 'Убеденост, разумно дозирана.';

  @override
  String get receiptEdgeOpenedJustMine => 'Не е съвет. Просто моята сделка.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'С графиката се разбираме.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Моето влизане. Моят проблем.';

  @override
  String get receiptEdgeOpenedEither => 'Нагоре или надолу – без паника.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, моят избор: $outcome за $title. Избери другата страна или се присъедини. $amount от мен: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Моят избор: $outcome за $title. Избери другата страна или се присъедини. $amount от мен: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Избери другата страна';

  @override
  String get claimChallengeSameSide => 'Същата страна като приятеля';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Приятелят ти е за $outcome';
  }

  @override
  String get activityLatest => 'Последни';

  @override
  String get activityEarlier => 'По-рано';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader води · $chance';
  }

  @override
  String get predictAboveTarget => 'над целта';

  @override
  String get predictBelowTarget => 'под целта';

  @override
  String get sendAPrediction => 'Изпрати прогноза';

  @override
  String get sendAnInvestment => 'Изпрати инвестиция';

  @override
  String get sendAPredictionSub => 'Получават прогнозата, която избереш';

  @override
  String get sendAnInvestmentSub => 'Получават инвестицията, която избереш';

  @override
  String get sendPickOutcomeSub => 'Избери изхода, който получават';

  @override
  String get sendPickAmountSub => 'Колко получават?';

  @override
  String get sendToAFriendLabel => 'На приятел';

  @override
  String get sendPickRowSub => 'Или инвестиция. Потърси пазар, избери страна';

  @override
  String get chartSheetChartType => 'Тип графика';

  @override
  String get chartGroupTrend => 'Тренд';

  @override
  String get chartGroupMomentum => 'Моментум';

  @override
  String get chartGroupVolatility => 'Волатилност';

  @override
  String get chartGroupDisplay => 'Изглед';

  @override
  String get chartLogScaleNote => 'Еднакъв % ход, еднаква височина';

  @override
  String get chartYourTrades => 'Твоите сделки';

  @override
  String get chartYourTradesNote => 'Твоите покупки и продажби тук';

  @override
  String get chartIndSmaNote => 'Дългосрочен тренд, който се обръща бавно';

  @override
  String get chartIndStNote => 'Плъзгащ се стоп, който се обръща с тренда';

  @override
  String get chartIndSrsiNote =>
      'Бързи колебания между свръхкупеност и свръхпродаденост';

  @override
  String get chartIndAtrNote => 'Колко обикновено се движи един период';

  @override
  String get chartIndIchimokuNote => 'Тренд и нива в един облак';

  @override
  String get chartIndPivotNote => 'Днешните нива от вчерашния диапазон';

  @override
  String get chartIndAdxNote => 'Колко силен е трендът';

  @override
  String get chartIndObvNote => 'Дали обемът подкрепя движението';

  @override
  String get chartIndVp => 'Обемен профил';

  @override
  String get chartIndVpNote => 'Цените с най-много сделки';

  @override
  String chartPriceLimit(String name) {
    return '$name е изключен: на цената се побират четири';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Настройки на $name';
  }

  @override
  String get chartParamLength => 'Дължина';

  @override
  String get chartParamFast => 'Бърза';

  @override
  String get chartParamSlow => 'Бавна';

  @override
  String get chartParamSignal => 'Сигнал';

  @override
  String get chartParamMultiplier => 'Множител';

  @override
  String get chartParamRsiLength => 'Дължина на RSI';

  @override
  String get chartParamStochLength => 'Дължина на стохастика';

  @override
  String get chartParamSmoothK => 'Изглаждане на %K';

  @override
  String get chartParamSmoothD => 'Изглаждане на %D';

  @override
  String get chartParamRows => 'Редове';

  @override
  String get chartParamSmoothing => 'Изглаждане';

  @override
  String get chartParamConversion => 'Линия на конверсия';

  @override
  String get chartParamBase => 'Базова линия';

  @override
  String get chartParamSpanB => 'Обхват B';

  @override
  String get chartParamDisplacement => 'Изместване';

  @override
  String get polyPeriodMatch => 'Мач';

  @override
  String get polyPeriodFullGame => 'Цял мач';

  @override
  String polyPeriodGame(int number) {
    return 'Игра $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Карта $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Сет $number';
  }

  @override
  String get polyPeriodFirstHalf => '1-во полувреме';

  @override
  String get polyPeriodSecondHalf => '2-ро полувреме';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Период $number';
  }

  @override
  String get polyPeriodFirstFive => 'Първи 5 ининга';

  @override
  String get polyPeriodFirstInning => '1-ви ининг';

  @override
  String get polyLineSetHandicap => 'Хендикап на сетове';

  @override
  String get polyLineTotalGames => 'Общо игри';

  @override
  String get polyLineTotalSets => 'Общо сетове';

  @override
  String get polyLineTotalKills => 'Общо убийства';

  @override
  String get polyLineTotalRounds => 'Общо рундове';

  @override
  String get polyLineDuration => 'Продължителност';

  @override
  String get polyLineTeamTotals => 'Тотал на отбор';

  @override
  String get polyLinePlayers => 'Играчи';

  @override
  String polyLinesNotTrading(int count) {
    return 'Още не се търгува · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Приключили · $count';
  }

  @override
  String get polySideOver => 'Над';

  @override
  String get polySideUnder => 'Под';

  @override
  String get sendPickCardSub => 'Избери пазар, страна и сума';

  @override
  String get sendPredictionCta => 'Изпрати прогнозата';

  @override
  String get sendInvestmentCta => 'Изпрати инвестицията';

  @override
  String get sendPickYourFriend => 'Твоят приятел';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who получава $amount за $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side при $chance';
  }

  @override
  String get sendPickHowItWorks =>
      'Приятелят ти ги взема и ги поставя с едно докосване';

  @override
  String get shareCardPredictionForYou => 'Прогноза за теб';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, прогноза за теб';
  }

  @override
  String get slipShareEnterAmount => 'Въведи сума за изпращане';

  @override
  String slipShareMinimum(String amount) {
    return 'Въведи поне $amount, за да изпратиш';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Може да се изпрати само „Да“ за $outcome. Избери „Да“, за да изпратиш.';
  }

  @override
  String get sendPickMarketHow =>
      'Намери пазар, избери страна и сума, после докосни Sal, за да изпратиш';

  @override
  String slipSendCta(String amount, String side) {
    return 'Изпрати $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Може да се изпрати само „Да“ за $outcome';
  }

  @override
  String get sendPickChipFriend => 'Изпращаш на приятел';

  @override
  String get sendPickSearchHint => 'Търси прогнози и инвестиции';

  @override
  String get sendPickSheetTitle => 'Избери подарък';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Избери подарък за $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'За $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Изпрати $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Избери изход';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Купуваш го за $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Купуваш го за приятел';

  @override
  String get inviteCardCaps => 'Поканен си';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount отстъпка';
  }

  @override
  String get inviteCardFees => 'от таксите на Kute';

  @override
  String get inviteCardJoin => 'Ела при мен в Kute';

  @override
  String get inviteCardUseCode => 'Използвай кода ми при регистрация';

  @override
  String get shareEdgeInviteWelcome => 'Доведох те тук. Няма защо.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Груповият ти чат имаше нужда от това.';

  @override
  String get shareEdgeInviteSurprised =>
      'Препоръчан си. Престори се на изненадан.';

  @override
  String get shareEdgeInviteTwice => 'Не ме карай да питам два пъти.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Не е верижно писмо. Малко по-добро е.';

  @override
  String get shareEdgeInviteCut =>
      'Аз получавам дял. Ти получаваш отстъпка. Всички са добре.';

  @override
  String get shareEdgeInviteFees => 'По-ниски такси. Същият брой мнения.';

  @override
  String get shareEdgeInviteDog =>
      'Отстъпката е истинска. Кучето е невъзмутимо.';

  @override
  String get balanceGoalShareMyLevel => 'Сподели нивото ми';

  @override
  String get goalCardCaps => 'Моето ниво';

  @override
  String get shareEdgeGoalNotFlex => 'Не се хваля. Просто ниво.';

  @override
  String get shareEdgeGoalUnimpressed => 'Сал провери. Пак не е впечатлен.';

  @override
  String get shareEdgeGoalNoRush => 'Ниво по ниво. Без бързане.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Никой не пита. Споделям все пак.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Сал казва, че е нищо. Често го казва.';

  @override
  String get shareEdgeGoalOnPurpose => 'Бавно изкачване. Нарочно.';

  @override
  String get shareEdgeGoalNoTrophy => 'Без трофей. Само куче и ниво.';

  @override
  String get shareEdgeGoalYourTurn => 'Твой ред е. Сал ще чака.';

  @override
  String get receiveArrivesAsBitcoin => 'Пристига като биткойн';

  @override
  String get sendEmailNoLightning => 'Имейл, без Lightning адрес';

  @override
  String get barNeedLightningAddress => 'Няма Lightning адрес';

  @override
  String get orderNoticePlacingPrediction => 'Прогнозата ти се прави';

  @override
  String get orderNoticePlacingOrder => 'Поръчката ти се пуска';

  @override
  String get orderNoticeWaitingMoney => 'Чакаме парите ти да пристигнат';

  @override
  String get orderNoticeConverting => 'Обменяме доларите ти';

  @override
  String get orderNoticeSettingUp => 'Настройваме акаунта ти';

  @override
  String get orderNoticeSending => 'Изпращаме поръчката ти';

  @override
  String get orderNoticeConfirming => 'Потвърждава се с платформата';

  @override
  String get orderNoticePredictionPlaced => 'Прогнозата е направена';

  @override
  String get orderNoticeOrderPlaced => 'Поръчката е пуснута';

  @override
  String get orderNoticePredictionNotPlaced => 'Прогнозата не е направена';

  @override
  String get orderNoticeOrderNotPlaced => 'Поръчката не е пуснута';

  @override
  String get orderNoticeNotConfirmed => 'Още не е потвърдено';

  @override
  String get orderNoticeOpenToSee => 'Отвори Kute, за да видиш какво се случи.';

  @override
  String get orderNoticeProgressChannel => 'Поръчки в процес';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Напредъкът на прогноза или поръчка, докато Kute е на заден план.';

  @override
  String get orderNoticeResultChannel => 'Резултати от поръчки';

  @override
  String get orderNoticeResultChannelDescription =>
      'Дали прогноза или поръчка, пуснати, докато Kute беше на заден план, са минали.';

  @override
  String get predictionsInstant => 'Моментални';

  @override
  String get categoryInstantLengths => '5 мин · 15 мин · 1 час · 4 часа';

  @override
  String get categoryFiveMinuteMarkets => '5-минутни пазари';

  @override
  String predictRoundNow(String time) {
    return 'Сега · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Още няма цени';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · печалба $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset нагоре или надолу · $length';
  }

  @override
  String get standingPlacingPrediction => 'Поставяме прогнозата ти';

  @override
  String get standingPlacingOrder => 'Поставяме поръчката ти';

  @override
  String get standingPlacingInvestment => 'Поставяме инвестицията ти';

  @override
  String get standingPredictionPlaced => 'Прогнозата е поставена';

  @override
  String get standingOrderPlaced => 'Поръчката е поставена';

  @override
  String get standingPredictionFailed =>
      'Прогнозата ти не беше поставена. Парите са в Прогнози, налични.';

  @override
  String get standingOrderFailed =>
      'Поръчката ти не беше поставена. Парите са в Инвестиране, налични.';

  @override
  String get standingPredictionCancelled =>
      'Отменено. Парите остават в Прогнози, налични.';

  @override
  String get standingOrderCancelled =>
      'Отменено. Парите остават в Инвестиране, налични.';

  @override
  String standingPriceMoved(String price) {
    return 'Цената стана $price. Докосни, за да поставиш на новата цена.';
  }

  @override
  String get standingStagePlacing => 'Поставяме';

  @override
  String get standingStageApproval => 'Нужно е твоето одобрение';

  @override
  String get activityDollarsYield => 'Доходност от Долари';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Точка $current от $total: докосни графиката.';
  }

  @override
  String get chartHintFinishShape =>
      'Докосни последната точка отново, за да завършиш.';

  @override
  String get chartToolGroupChannels => 'Канали';

  @override
  String get chartToolGroupFibonacci => 'Фибоначи';

  @override
  String get chartToolGroupPositionsMeasure => 'Позиции и измерване';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Всички инструменти: $group';
  }

  @override
  String get chartLineWidth => 'Дебелина на линията';

  @override
  String get chartFillOpacity => 'Запълване';

  @override
  String get chartDrawingLabels => 'Етикети';

  @override
  String get chartTextSize => 'Размер на текста';

  @override
  String get chartFibLevels => 'Нива';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Цел $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'Стоп $price  $change';
  }

  @override
  String chartPositionLong(String price, String ratio) {
    return 'Long $price · R/R $ratio';
  }

  @override
  String chartPositionShort(String price, String ratio) {
    return 'Short $price · R/R $ratio';
  }

  @override
  String chartRangeBars(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count свещи',
      one: '1 свещ',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Тейк-профитът не беше поставен.';

  @override
  String get hlAdvSlNotPlaced => 'Стоп-лосът не беше поставен.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Тейк-профитът и стоп-лосът не бяха поставени.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Поставени бяха само $placed от $total поръчки.';
  }

  @override
  String get hlAdvPartlyFilled => 'Поръчката е частично изпълнена';

  @override
  String get hlAdvStillOpen => 'Още отворена';

  @override
  String get hlAdvRestStillOpen =>
      'Останалата част от поръчката е още отворена.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP поръчката трябва да е поне $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Вашата TWAP поръчка се изпълнява за $minutes мин.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Скалата приема от $min до $max поръчки.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Началната и крайната цена трябва да са различни.';

  @override
  String get hlAdvScaleBelowPrice =>
      'И двете цени трябва да са под текущата цена.';

  @override
  String get hlAdvScaleAbovePrice =>
      'И двете цени трябва да са над текущата цена.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Този стоп-лос е отвъд прогнозната цена на ликвидация, така че позицията може да бъде ликвидирана първо.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Поръчката е изпълнена, но трейлинг стопът не беше поставен, защото не беше одобрен.';

  @override
  String get getAppBannerTitle => 'Изтегли приложението Kute';

  @override
  String get getAppBannerSubtitle => 'Налично за iPhone и Android';

  @override
  String get chartPriceScale => 'Ценова скала';

  @override
  String get shareOpenInBrowserSafari =>
      'Тази страница е отворена в друго приложение. За Face ID и за да запазите портфейла си, отворете я в Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Тази страница е отворена в друго приложение. За да използвате ключ за достъп и да запазите портфейла си, отворете я в Chrome.';

  @override
  String get shareOpenInAppBody =>
      'Имате приложението Kute? Отворете това там.';

  @override
  String get shareOpenInApp => 'Отвори в приложението';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Затварянето с Ledger не отменя стоп и тейк профит поръчките на позицията: всяка отмяна изисква вашия Ledger. Отменете ги в Поръчки, за да не затворят нова позиция.';

  @override
  String get maxChoiceDollars => 'Долари';

  @override
  String get maxChoiceWallet => 'Долари и Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Вашите Bitcoin се обменят в долари за тази поръчка.';

  @override
  String get passkeyFoundTitleOne => 'Намерихме портфейла ти';

  @override
  String get passkeyFoundTitleMany => 'Намерихме портфейлите ти';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Запазен е с $method. Възстанови го или създай нов портфейл.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Запазени са с $method. Възстанови един от тях или създай нов портфейл.';
  }

  @override
  String get passkeyFoundRestore => 'Възстанови';

  @override
  String get passkeyFoundCreateNew => 'Създай нов портфейл';

  @override
  String get passkeyFoundFindOlder => 'Потърси по-стари портфейли';

  @override
  String get passkeyFoundFindNewer => 'Потърси по-нови портфейли';

  @override
  String get passkeyReadyTitle => 'Създай портфейла си';

  @override
  String passkeyReadyBody(String method) {
    return '$method е готов. Да създадем ли портфейла ти с него?';
  }

  @override
  String get orderWaiting => 'Изчаква';

  @override
  String positionCardStopChip(String price) {
    return 'Стоп $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Купуване на $outcome · на $price или по-малко';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Продаване на $outcome · на $price или повече';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Сега $now · изпълнява се на $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Изпълнява се на $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'купуване на $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'продаване на $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Сега $now · $percent над вашата цена';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Сега $now · $percent под вашата цена';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Сега $now · на вашата цена';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% изминали';
  }

  @override
  String get orderScreenYourPrice => 'Вашата цена';

  @override
  String get orderScreenNow => 'Сега';

  @override
  String orderScreenAbove(String percent) {
    return '$percent над';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent под';
  }

  @override
  String get orderScreenFilledSoFar => 'Изпълнено досега';

  @override
  String get orderScreenChangePrice => 'Промяна на цената';

  @override
  String get orderScreenChangePriceSub =>
      'Плъзнете линията на цената по графиката';

  @override
  String get orderScreenCancel => 'Отмяна на поръчката';

  @override
  String get orderScreenEnded => 'Вече не изчаква';

  @override
  String get webMovedTitle => 'Kute Money се премести';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money вече е на $address. Влез там с $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money вече е на $address. Запиши своите 12 думи, после влез там с тях.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Отвори $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Входът ти е запазен като ключ за достъп от браузъра или мениджъра ти на пароли. Пази този ключ за достъп и винаги ще можеш да влезеш отново.';

  @override
  String get restoreUsePasskeyWeb => 'Използвай ключа си за достъп';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute не успя да възстанови портфейла с ключа ти за достъп. Опитай отново.';
}
