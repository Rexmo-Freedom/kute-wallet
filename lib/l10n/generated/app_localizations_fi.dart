// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return '$amount on tililläsi Sijoita. Lomake on taas tavallinen 1x-toimeksianto.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return '$amount on Dollareissasi. Lomake on taas tavallinen 1x-toimeksianto.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Lisäasetuksista tekemäsi toimeksianto on vielä matkalla. Uuden voi tehdä, kun se on valmis.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Toimeksiantoa ei tehty. Rahat ovat sijoitussaldossasi.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Tämä toimeksianto ei ole vain pienentävä, joten sitä ei voi siirtää, kun positiosi täällä käyttää vipua tai yhteistä saldoa. Peru se ja tee vain pienentävä toimeksianto.';

  @override
  String get slipLiqDependsOnShared =>
      'Riippuu muista positioista, jotka jakavat tämän saldon';

  @override
  String get slipLiqNoteTiers =>
      'Suuret positiot likvidoidaan aiemmin (alustan marginaaliportaat).';

  @override
  String get hlExpoReductionNoBracket =>
      'Tätä positiota pienentävä toimeksianto lähetetään vain pienentävänä, joten siinä ei voi olla take profitia tai stop lossia. Poista ne lähettääksesi sen.';

  @override
  String get hlLeverageNotAvailable => 'Vipu ei ole juuri nyt käytettävissä.';

  @override
  String get hlExpoAboveOffer =>
      'Tämä positio käyttää enemmän vipua kuin täällä tarjotaan, joten voit vain pienentää tai sulkea sen.';

  @override
  String get hlExpoCloseFirst =>
      'Tämä positio käyttää vipua tai yhteistä saldoa. Sulje se ennen vastakkaisen puolen avaamista.';

  @override
  String get hlLeverageSettingGone =>
      'Positio tai toimeksiannot, joille tämä toimeksianto laskettiin, ovat poissa. Tarkista toimeksianto uudelleen.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Positiosi tällä markkinalla käyttää asetusta $setting. Sitä kasvatetaan Lisäasetuksista.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Avoimet toimeksiantosi tällä markkinalla käyttävät asetusta $setting. Uudet toimeksiannot tehdään täällä Lisäasetuksista.';
  }

  @override
  String get slipLiqNotEstimated => 'Ei arviota';

  @override
  String get hlExpoCrossPosition =>
      'Tämä positio käyttää yhteistä saldoa, joten voit täällä vain pienentää tai sulkea sen.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Tämä markkina sallii enintään $max× vivun.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Yhteinen saldo ei ole käytettävissä tälle toimeksiannolle.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Positiosi tällä markkinalla käyttää asetusta $setting. Täällä tehtävän toimeksiannon on käytettävä samaa.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Avoimet toimeksiantosi tällä markkinalla käyttävät asetusta $setting. Täällä tehtävän toimeksiannon on käytettävä samaa.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Tämän markkinan vipua ei voitu tarkistaa. Yritä hetken päästä uudelleen.';

  @override
  String get hlLeverageSettingChecking => 'Tarkistetaan tämän markkinan vipua.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Vivulla $leverage× noin $pct %:n liike sinua vastaan menettää koko summan.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Yhteisellä saldolla tämän position tappio voi viedä myös loput Sijoitukset-rahoistasi, ei vain tämän summan.';

  @override
  String get hlLeverageLockedPosition =>
      'Määräytyy avoimen positiosi mukaan tällä markkinalla.';

  @override
  String get hlLeverageLockedOrders =>
      'Määräytyy avoimien toimeksiantojesi mukaan tällä markkinalla.';

  @override
  String get hlExpoLeveragedPosition =>
      'Tämä positio käyttää vipua, joten voit täällä vain pienentää tai sulkea sen.';

  @override
  String get webBiometricOfferBody =>
      'Avaa Kute ensi kerralla kirjoittamatta PIN-koodia. PIN-koodisi toimii edelleen.';

  @override
  String get webBiometricOfferFailed =>
      'Tätä ei voitu ottaa käyttöön tässä selaimessa. PIN-koodisi avaa Kuten edelleen.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Avaa Kute: $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Käytä PIN-koodin sijaan samaa tapaa ($method) kuin lompakollesi. Uutta avainkoodia ei luoda.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Tallennetaanko avainkoodi tälle selaimelle?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Kun otat tämän käyttöön, salasanojen hallintaan tallennetaan avainkoodi tälle selaimelle. Se avaa Kuten vain täällä, ja PIN-koodisi toimii edelleen.';

  @override
  String get hlExpoNothingToReduce =>
      'Täällä ei ole positiota, jota tämä toimeksianto voisi pienentää.';

  @override
  String get hlRejectNoAccount =>
      'Kaupankäyntiin ei ole vielä rahaa. Lisää rahaa ennen tämän toimeksiannon jättämistä.';

  @override
  String get hlExpoPositionUnknown =>
      'Positiotasi tällä markkinalla ei voitu tarkistaa. Yritä hetken päästä uudelleen.';

  @override
  String get hlProtectStopBelowPrice =>
      'Aseta stop loss nykyisen hinnan alle, muuten se sulkee position heti.';

  @override
  String get hlProtectStopAbovePrice =>
      'Aseta stop loss nykyisen hinnan yläpuolelle, muuten se sulkee position heti.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Aseta take profit nykyisen hinnan yläpuolelle, muuten se sulkee position heti.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Aseta take profit nykyisen hinnan alle, muuten se sulkee position heti.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Aseta rajahinta laukaisuhintaan tai sen alle.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Aseta rajahinta laukaisuhintaan tai sen yläpuolelle.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Tämä stop on likvidaatiohinnan takana: positio likvidoitaisiin ennen kuin se laukeaa.';

  @override
  String get hlProtectLimitFillsNow =>
      'Tämä hinta on markkinahinnan takana: se toteutuu heti, korkeammalla taker-maksulla.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Koko position sulkeminen peruu myös sen stop- ja take profit -toimeksiannot ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Suojaavat toimeksiannot peruttu';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Suojaavat toimeksiannot yhä avoinna';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Sen stop- ja take profit -toimeksiantoja ei voitu perua. Peru ne Toimeksiannoissa, jotta ne eivät sulje uutta positiota.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Uusi stop loss on asetettu, mutta vanhaa ei voitu perua. Peru se Toimeksiannoissa.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Tällä positiolla on jo stop loss hinnassa $price. Korvattaessa vanha perutaan vasta, kun uusi on asetettu.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Tällä positiolla on jo stop lossia: $count. Korvattaessa vanhat perutaan vasta, kun uusi on asetettu.';
  }

  @override
  String get hlProtectReplaceStop => 'Korvaa';

  @override
  String get hlProtectAddStop => 'Lisää toinen';

  @override
  String get hlProtectCancelAllTitle => 'Perutaanko kaikki toimeksiannot?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Tämä peruu kaikki avoimet toimeksiannot ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Tämä peruu kaikki avoimet toimeksiannot ($count), joista positiota suojaavia: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Myös Predictions-toimeksiantosi perutaan.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left/$total jäljellä';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % toteutunut';
  }

  @override
  String get hlProtectTrailPending =>
      'Viimeisin trailing stopisi tällä markkinalla ei ole vielä vahvistunut. Tarkista avoimet toimeksiantosi. Toista toimeksiantoa ei lähetetty.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop hinnassa $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Perutaanko tämä toimeksianto?';

  @override
  String get totalBalance => 'Kokonaissaldo';

  @override
  String get or => 'tai';

  @override
  String get recoverAccount => 'Palauta tili';

  @override
  String get recoverPickWalletOne => 'Palautetaanko tämä lompakko?';

  @override
  String get recoverPickWalletMany => 'Valitse palautettava lompakko';

  @override
  String get setPin => 'Aseta PIN';

  @override
  String get unlock => 'Avaa';

  @override
  String get exchange => 'Vaihda';

  @override
  String get pay => 'Maksa';

  @override
  String get home => 'Koti';

  @override
  String get analytics => 'Analytiikka';

  @override
  String get currency => 'Valuutta';

  @override
  String get language => 'Kieli';

  @override
  String get bitcoinUnit => 'Bitcoin-yksikkö';

  @override
  String get deleteWallet => 'Poista lompakko';

  @override
  String get receiving => 'Vastaanotetaan';

  @override
  String get sending => 'Lähetetään';

  @override
  String get portuguese => 'Portugali';

  @override
  String get english => 'Englanti';

  @override
  String get assets => 'Varat';

  @override
  String get comingSoon => 'Tulossa pian';

  @override
  String get swap => 'Vaihda';

  @override
  String get receive => 'Vastaanota';

  @override
  String get fastest => 'Nopein';

  @override
  String get paste => 'Liitä';

  @override
  String get flash => 'Salama';

  @override
  String get sent => 'Lähetetty';

  @override
  String get received => 'Vastaanotettu';

  @override
  String get fee => 'Maksu';

  @override
  String get allTransactions => 'Kaikki tapahtumat';

  @override
  String get confirm => 'Vahvista';

  @override
  String get cancel => 'Peruuta';

  @override
  String get yes => 'Kyllä';

  @override
  String get outgoing => 'Lähtevä';

  @override
  String get incoming => 'Saapuva';

  @override
  String get multiple => 'Useita';

  @override
  String get amount => 'Summa';

  @override
  String get type => 'Tyyppi';

  @override
  String get invoice => 'Lasku';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Tunnistaudu avataksesi sovelluksen';

  @override
  String get invalidAddress => 'Virheellinen osoite';

  @override
  String get transactionSent => 'Tapahtuma lähetetty';

  @override
  String get transactionReceived => 'Tapahtuma vastaanotettu';

  @override
  String get unconfirmed => 'Vahvistamaton';

  @override
  String get confirmed => 'Vahvistettu';

  @override
  String get unknown => 'Tuntematon';

  @override
  String get burn => 'Polta';

  @override
  String get settings => 'Asetukset';

  @override
  String get swaps => 'Vaihdot';

  @override
  String get orderId => 'Tilauksen tunnus';

  @override
  String get receivedAt => 'Vastaanotettu';

  @override
  String get sendTransaction => 'Lähetä tapahtuma';

  @override
  String get status => 'Tila';

  @override
  String get confirmations => 'Vahvistukset';

  @override
  String get needed => 'Tarvitaan';

  @override
  String get processing => 'Käsitellään';

  @override
  String get done => 'Valmis';

  @override
  String get error => 'Virhe';

  @override
  String get details => 'Tiedot';

  @override
  String get days => 'Päivää';

  @override
  String get weeks => 'Viikkoa';

  @override
  String get amountIsTooSmall => 'Summa on liian pieni';

  @override
  String get deleted => 'Poistettu';

  @override
  String get delete => 'Poista';

  @override
  String get claimed => 'Lunastettu';

  @override
  String get claim => 'Lunasta';

  @override
  String get currentBalance => 'Nykyinen saldo';

  @override
  String get addressCopiedToClipboard => 'Osoite kopioitu leikepöydälle';

  @override
  String get refund => 'Palautus';

  @override
  String get custom => 'Mukautettu';

  @override
  String get spending => 'Kulutus';

  @override
  String get income => 'Tulot';

  @override
  String get words => 'sanaa';

  @override
  String get word => 'Sana';

  @override
  String get backupWallet => 'Varmuuskopioi lompakko';

  @override
  String get verify => 'Vahvista';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Väärät valinnat. Yritä uudelleen.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' tänään';

  @override
  String get skip => 'Ohita';

  @override
  String get send => 'Lähetä';

  @override
  String get change => 'vaihtoraha';

  @override
  String get services => 'Palvelut';

  @override
  String get wallets => 'Lompakot';

  @override
  String get security => 'Turvallisuus';

  @override
  String get logout => 'Kirjaudu ulos';

  @override
  String get networkFee => 'Verkkomaksu';

  @override
  String get failed => 'Epäonnistui';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get createWallet => 'Luo lompakko';

  @override
  String get dashboards => 'Koontinäkymät';

  @override
  String get charts => 'Kaaviot';

  @override
  String get history => 'historia';

  @override
  String get transactionDetails => 'Tapahtuman tiedot';

  @override
  String get date => 'Päivämäärä';

  @override
  String get pending => 'Odottaa';

  @override
  String get origin => 'Lähde';

  @override
  String get name => 'Nimi';

  @override
  String get completed => 'Valmis';

  @override
  String get instant => 'Välitön';

  @override
  String get openSupportChat => 'Avaa tukichat';

  @override
  String get paymentId => 'Maksun tunnus';

  @override
  String get welcome => 'Tervetuloa,';

  @override
  String get dailyLimit => 'Päiväraja';

  @override
  String get recover => 'Palauta';

  @override
  String get affiliate => 'Kumppani';

  @override
  String get share => 'Jaa';

  @override
  String get copy => 'Kopioi';

  @override
  String get silver => 'Hopea';

  @override
  String get gold => 'Kulta';

  @override
  String get registered => 'Rekisteröity:';

  @override
  String get submit => 'Lähetä';

  @override
  String get affiliateCode => 'Kumppanikoodi';

  @override
  String get close => 'Sulje';

  @override
  String get insufficientFunds => 'Varat eivät riitä';

  @override
  String get waiting => 'Odotetaan';

  @override
  String get amounts => 'Summat';

  @override
  String get fees => 'Maksut';

  @override
  String get awaitingPayment => 'Odottaa maksua';

  @override
  String get about => 'Tietoja ';

  @override
  String get paymentReceived => 'Maksu vastaanotettu';

  @override
  String get totalFees => 'Maksut yhteensä';

  @override
  String get confirmPin => 'Vahvista PIN';

  @override
  String get pinsDoNotMatch => 'PIN-koodit eivät täsmää';

  @override
  String get attemptsRemaining => 'yritystä jäljellä';

  @override
  String get support => 'Tuki';

  @override
  String get price => 'Hinta: ';

  @override
  String get register => 'Rekisteröidy';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Käyttäjänimi';

  @override
  String get payments => 'maksut';

  @override
  String get migrate => 'Siirrä';

  @override
  String get invalidInput => 'Virheellinen syöte';

  @override
  String get warning => 'Varoitus';

  @override
  String get information => 'Tiedot';

  @override
  String get fromAsset => 'Lähtövara';

  @override
  String get toAsset => 'Kohdevara';

  @override
  String get providerFee => 'Palveluntarjoajan maksu';

  @override
  String get networkFee2 => 'Verkkomaksu';

  @override
  String get minAmount => 'Vähimmäissumma';

  @override
  String get price2 => 'Hinta';

  @override
  String get feeRate => 'Maksutaso';

  @override
  String get loading => 'Ladataan...';

  @override
  String get buy => 'Osta';

  @override
  String get sell => 'Myy';

  @override
  String get deposit => 'Talleta';

  @override
  String get serviceFee => 'Palvelumaksu';

  @override
  String get store => 'Kauppa';

  @override
  String get paymentStatus => 'Maksun tila';

  @override
  String get paid => 'Maksettu';

  @override
  String get asset => 'Vara';

  @override
  String get recipient => 'Vastaanottaja';

  @override
  String get confirmation => 'Vahvistus';

  @override
  String get transactionId => 'Tapahtuman tunnus';

  @override
  String get copied => 'Kopioitu';

  @override
  String get blocks => 'lohkoa';

  @override
  String get purchase => 'Osto';

  @override
  String get purchaseBitcoin => 'Osta Bitcoinia';

  @override
  String get next => 'Seuraava';

  @override
  String get accounts => 'Tilit';

  @override
  String get searchAction => 'Hae';

  @override
  String get all => 'KAIKKI';

  @override
  String get confirmTransaction => 'Vahvista tapahtuma';

  @override
  String get syncing => 'Synkronoidaan';

  @override
  String get online => 'Verkossa';

  @override
  String get offline => 'Ei yhteyttä';

  @override
  String get transactions => 'Tapahtumat';

  @override
  String get optional => '(Valinnainen)';

  @override
  String get recipientAddress => 'Vastaanottajan osoite';

  @override
  String get variation => 'Muutos';

  @override
  String get chatWithSupport => 'Keskustele tuen kanssa';

  @override
  String get id => 'Tunnus';

  @override
  String get from => 'Lähettäjä';

  @override
  String get to => 'Vastaanottaja';

  @override
  String get paymentMethod => 'Maksutapa';

  @override
  String get provider => 'Palveluntarjoaja';

  @override
  String get sync => 'Synkronoi';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Käytä enimmäismäärää';

  @override
  String get serviceFee2 => 'Palvelumaksu';

  @override
  String get backupCompleted => 'Varmuuskopio valmis';

  @override
  String get waitingForDeposit => 'Odotetaan talletusta';

  @override
  String get refundInProgress => 'Palautus käynnissä';

  @override
  String get shift => 'Vaihto';

  @override
  String get expiresAt => 'Vanhenee';

  @override
  String get coin => 'Kolikko';

  @override
  String get network => 'Verkko';

  @override
  String get address => 'Osoite';

  @override
  String get memo => 'Muistio';

  @override
  String get networkFeeUsd => 'Verkkomaksu USD';

  @override
  String get save => 'Tallenna';

  @override
  String get copiedToClipboard => 'Kopioitu leikepöydälle';

  @override
  String get expired => 'Vanhentunut';

  @override
  String get receiveAddress => 'Vastaanotto-osoite';

  @override
  String get mandatory => '(Pakollinen)';

  @override
  String get refreshing => 'Päivitetään';

  @override
  String get release => 'Vapauta';

  @override
  String get insufficientBalance => 'Saldo ei riitä';

  @override
  String get welcomeBack => 'Tervetuloa takaisin';

  @override
  String get forgotPin2 => 'Unohditko PIN-koodin?';

  @override
  String get biometricUnlock => 'Biometrinen avaus';

  @override
  String get createAPin => 'Luo PIN';

  @override
  String get confirmYourPin => 'Vahvista PIN';

  @override
  String get depositAddress => 'Talletusosoite';

  @override
  String get rate => 'Kurssi';

  @override
  String get marketData => 'Markkinatiedot';

  @override
  String get swapInitiated => 'Vaihto aloitettu';

  @override
  String get reverse => 'Käännä';

  @override
  String get refunded => 'Palautettu';

  @override
  String get comment => 'Kommentti';

  @override
  String get pleaseEnterAValidAmount => 'Anna kelvollinen summa';

  @override
  String get usernameUpdatedSuccessfully => 'Käyttäjänimi päivitetty!';

  @override
  String get editUsername => 'Muokkaa käyttäjänimeä';

  @override
  String get editLightningAddress => 'Muokkaa Lightning-osoitetta';

  @override
  String get pleaseEnterAUsername => 'Anna käyttäjänimi.';

  @override
  String get saveChanges => 'Tallenna muutokset';

  @override
  String get usernameAlreadyExists => 'Käyttäjänimi on jo käytössä';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Tapahtui virhe. Yritä uudelleen.';

  @override
  String get paymentPending => 'Maksu odottaa';

  @override
  String get expires => 'Vanhenee';

  @override
  String get description => 'Kuvaus';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Maksun tiiviste';

  @override
  String get sendTx => 'Lähetä TX';

  @override
  String get verifyBackup => 'Vahvista varmuuskopio';

  @override
  String get slow => 'Hidas';

  @override
  String get fast => 'Nopea';

  @override
  String get edit => 'Muokkaa';

  @override
  String get transactionIdCopied => 'Tapahtuman tunnus kopioitu';

  @override
  String get quoting => 'Haetaan hintaa';

  @override
  String get valuation => 'Arvostus';

  @override
  String get allocation => 'Allokaatio';

  @override
  String get checking => 'Tarkistetaan...';

  @override
  String get comingSoon2 => 'Tulossa pian';

  @override
  String get sendTo => 'Lähetä kohteeseen';

  @override
  String get quoteExpired => 'Hinta vanhentui';

  @override
  String get account => 'Tili';

  @override
  String get actionRequired => 'Toimia tarvitaan';

  @override
  String get activeWallet => 'Aktiivinen lompakko';

  @override
  String get activity => 'Toiminta';

  @override
  String get addressCopied => 'Osoite kopioitu';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Osoite ei täsmää! Jaden osoite ei vastaa.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Osoite ei täsmää! Ledgerin osoite ei vastaa.';

  @override
  String get addressVerifiedOnJade => 'Osoite vahvistettu Jadella';

  @override
  String get addressVerifiedOnLedger => 'Osoite vahvistettu Ledgerillä';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Kun laitteesi on allekirjoittanut tapahtuman, skannaa sen näyttämä allekirjoitettu QR-koodi.';

  @override
  String get appPin => 'Sovelluksen PIN';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get available => 'Käytettävissä';

  @override
  String get avg => 'Keskim.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Takaisin';

  @override
  String get bitcoinAddress => 'Bitcoin-osoite';

  @override
  String get bitcoinNetwork => 'Bitcoin-verkko';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning ja Spark';

  @override
  String get blockHeight => 'Lohkokorkeus';

  @override
  String get buys => 'Ostot';

  @override
  String get changeUnlockCode => 'Vaihda avauskoodi';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Valitse raporttiin sisällytettävät lompakot.';

  @override
  String get claimDeposit => 'Lunasta talletus';

  @override
  String get clear => 'Tyhjennä';

  @override
  String get confirmClaim => 'Vahvista lunastus';

  @override
  String get connectSign => 'Yhdistä ja allekirjoita';

  @override
  String get continueLabel => 'Jatka';

  @override
  String get createdAt => 'Luotu';

  @override
  String get creatingWallet => 'Luodaan lompakkoa...';

  @override
  String get currentWallet => 'Nykyinen lompakko';

  @override
  String get darkMode => 'Tumma tila';

  @override
  String get deselectAll => 'Poista valinnat';

  @override
  String get destinationNetwork => 'Kohdeverkko';

  @override
  String get displayCurrency => 'Näyttövaluutta';

  @override
  String get electrumNode => 'Bitcoin-palvelin';

  @override
  String get encrypted => 'Salattu';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Varmista, että solmu on aktiivinen. Väärä solmu voi näyttää väärät saldot.';

  @override
  String get enterAmount => 'Anna summa.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Anna $assetCode-osoite';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Anna PIN Jade-laitteella...';

  @override
  String get errorLoadingUtxos => 'Kolikoita ei voitu ladata';

  @override
  String get errorLoadingData => 'Virhe tietojen latauksessa';

  @override
  String get errorLoadingPriceData => 'Virhe hintatietojen latauksessa';

  @override
  String get export => 'Vie';

  @override
  String get exportPeriod => 'Jakso';

  @override
  String get exportPeriodAllTime => 'Koko ajalta';

  @override
  String get exportPeriodThisYear => 'Tämä vuosi';

  @override
  String get exportPeriodLastYear => 'Viime vuosi';

  @override
  String get exportPeriodLast90Days => 'Viimeiset 90 päivää';

  @override
  String get exportOrientationOnly =>
      'Tämä raportti on vain omaksi tiedoksesi. Se ei ole verotusasiakirja ja voi olla puutteellinen tai virheellinen.';

  @override
  String get exportActivitySubtitle =>
      'PDF-raportti tai CSV-taulukko lompakon, sijoitusten ja ennusteiden toiminnasta';

  @override
  String get exportTransactionsSheetTitle => 'Vie tapahtumat';

  @override
  String get exported => 'Viety';

  @override
  String get failedToGetAddress => 'Osoitetta ei saatu';

  @override
  String get failedToLoadUtxos => 'Kolikoita ei voitu ladata';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Nopeampi on kalliimpi. Hitaampi on halvempi, mutta kestää kauemmin.';

  @override
  String get feeRate2 => 'Maksutaso';

  @override
  String get hlMarketInvestCta => 'Sijoita';

  @override
  String get financials => 'Talousluvut';

  @override
  String get createAccount => 'Luo tili';

  @override
  String get startTaglineLead => 'Muutos alkaa ';

  @override
  String get startTaglineAccent => 'sinusta.';

  @override
  String get goBack => 'Takaisin';

  @override
  String get gotIt => 'Selvä';

  @override
  String get howItWorks2 => 'Miten se toimii';

  @override
  String get importSignedFile => 'Tuo allekirjoitettu tiedosto';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Tuo allekirjoitettu tiedosto takaisin SD-kortilta.';

  @override
  String get incorrectPin => 'Väärä PIN';

  @override
  String get inputsOutputs => 'Syötteet / Tulosteet';

  @override
  String get insufficientBalanceForFees => 'Saldo ei riitä maksuihin';

  @override
  String get invalidAddressOrAmount => 'Virheellinen osoite tai summa';

  @override
  String get liquidity => 'LIKVIDITEETTI';

  @override
  String get lastUpdated => 'Päivitetty viimeksi';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Viimeinen yritys. Lompakko poistetaan.';

  @override
  String get lightMode => 'Vaalea tila';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Lataa tiedosto allekirjoituslaitteelle ja hyväksy tapahtuma.';

  @override
  String get mustBe6Digits => 'Oltava 6 numeroa';

  @override
  String get netFlow => 'Nettovirta';

  @override
  String get networkSpeed => 'Verkon nopeus';

  @override
  String get feeEstimateUnavailable =>
      'Maksuarvio ei ole saatavilla. Yritä uudelleen tai aseta oma maksu.';

  @override
  String get feeRatesStale =>
      'Ajantasaiset maksutasot eivät ole nyt saatavilla. Nämä ovat tuoreita arvioita.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Lisäasetukset';

  @override
  String customFeeActive(String rate) {
    return 'Oma maksu: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolikkoa valittu',
      one: '1 kolikko valittu',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Lähetettävä';

  @override
  String get coinSelectionEstimatedFee => 'Arvioitu maksu';

  @override
  String get coinSelectionEnough => 'Riittää maksuun ja verkkomaksuun.';

  @override
  String get coinSelectionNotEnough =>
      'Ei vielä riitä. Valitse lisää kolikoita.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automaattinen valinta valitsee kolikot puolestasi.';

  @override
  String get coinSelectionDrainHint =>
      'Jokainen valittu kolikko lähetetään kokonaan.';

  @override
  String get noUtxosAvailable => 'Ei kolikoita saatavilla';

  @override
  String get noActiveWalletFound => 'Aktiivista lompakkoa ei löytynyt.';

  @override
  String get noPriceDataForThisRange => 'Ei hintatietoja tälle jaksolle';

  @override
  String get noResults => 'Ei tuloksia';

  @override
  String get noTransactionSelected => 'Tapahtumaa ei valittu';

  @override
  String get noTransactionsToExport => 'Ei vietäviä tapahtumia';

  @override
  String get noWalletSelected => 'Lompakkoa ei valittu';

  @override
  String get nodeId => 'Solmun tunnus';

  @override
  String get notAvailable => 'Ei saatavilla';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Vain pienet kirjaimet, numerot ja \"._-\" ovat sallittuja.';

  @override
  String get out => 'Ulos';

  @override
  String get overview => 'Yleiskatsaus';

  @override
  String get pasteSignedTransactionHere =>
      'Liitä allekirjoitettu tapahtuma tähän...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Liitä allekirjoitettu tapahtuma alle ja lähetä.';

  @override
  String get pleaseEnterAWalletName => 'Anna lompakon nimi';

  @override
  String get pleaseEnterAnAddress => 'Anna osoite.';

  @override
  String get pleaseSetUpYourPinFirst => 'Aseta ensin PIN';

  @override
  String get popular => 'Suositut';

  @override
  String get preferences => 'Asetukset';

  @override
  String get preimage => 'Esikuva';

  @override
  String get private => 'Yksityinen';

  @override
  String get receiveBitcoin => 'Vastaanota Bitcoinia';

  @override
  String get refunding => 'Palautetaan';

  @override
  String get refundingDeposit => 'Palautetaan talletusta';

  @override
  String get rename => 'Nimeä uudelleen';

  @override
  String get renameWallet => 'Nimeä lompakko uudelleen';

  @override
  String get requirements => 'Vaatimukset:';

  @override
  String get scan => 'Skannaa';

  @override
  String get scanSignedQr => 'Skannaa allekirjoitettu QR';

  @override
  String get seeAll => 'Näytä kaikki';

  @override
  String get selectAll => 'Valitse kaikki';

  @override
  String get selectADateRange => 'Valitse aikaväli.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Valitse oikea sana kuhunkin kohtaan';

  @override
  String get sells => 'Myynnit';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Allekirjoitettu tapahtuma ei vastaa alkuperäistä. Lähetys keskeytettiin turvallisuussyistä.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Näytä tämä QR-koodi allekirjoituslaitteelle ja anna sen skannata kaikki kehykset.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Allekirjoita tapahtuma ulkoisella työkalulla tai laitteella.';

  @override
  String get sparkTransfer => 'Spark-siirto';

  @override
  String get split => 'Jaa';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Napauta alta yhdistääksesi. Sinua pyydetään tarvittaessa avaamaan Bitcoin-sovellus.';

  @override
  String get technicalDetails => 'Tekniset tiedot';

  @override
  String get timestamp => 'Aikaleima';

  @override
  String get total => 'Yhteensä';

  @override
  String get totalFee => 'Maksu yhteensä';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount käytettävissä';
  }

  @override
  String get trackAddress => 'Seuraa osoitetta';

  @override
  String get trading => 'Sijoita';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Käynnistä Jade ja ota Bluetooth käyttöön.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Lunastamaton talletus';

  @override
  String get verifyYourBackup => 'Vahvista varmuuskopio';

  @override
  String get verifyOnJade => 'Vahvista Jadella';

  @override
  String get verifyOnLedger => 'Vahvista Ledgerillä';

  @override
  String get verifying => 'Vahvistetaan...';

  @override
  String get viewInMempool => 'Näytä Mempoolissa';

  @override
  String get viewOnSparkScan => 'Näytä Spark Scanissa';

  @override
  String get volume => 'Volyymi';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Lompakko luotu';

  @override
  String get walletName => 'Lompakon nimi';

  @override
  String get watchOnly => 'Vain seuranta';

  @override
  String get withdraw => 'Nosta';

  @override
  String get youReceive => 'Saat';

  @override
  String get youSend => 'Lähetät';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Ennusteet';

  @override
  String get enterPinToContinue => 'Jatka antamalla PIN';

  @override
  String get verifyYourIdentity => 'Vahvista henkilöllisyytesi';

  @override
  String get restoreSecretsTitle => 'Palauta lompakkosi tähän puhelimeen';

  @override
  String get restoreSecretsBody =>
      'Lompakkosi avain jää turvallisuussyistä vanhaan puhelimeen, joten se ei siirtynyt tietojesi mukana. Palauta jokainen lompakko jatkaaksesi täällä.';

  @override
  String get restoreNeedsRecovery => 'Vaatii palautuksen';

  @override
  String get restoreWalletRestored => 'Palautettu';

  @override
  String get restoreEnterPhrase => 'Anna palautuslauseke';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Nämä sanat vastaavat lompakkoa $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Nämä sanat kuuluvat toiseen lompakkoon. Tarkista ne ja yritä uudelleen.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Lompakolla $walletName ei ole tallennettua tarkistetta. Näillä sanoilla on $amount Bitcoin-verkossa. Käytetäänkö niitä tälle lompakolle?';
  }

  @override
  String get restoreBalanceUnknown => 'tuntematon summa';

  @override
  String get restoreAddAsNewWallet => 'Lisää uutena lompakkona';

  @override
  String get restoreUseLegacyCopy => 'Käytä tallennettua palautuskopiota';

  @override
  String restoreUsePasskey(String account) {
    return 'Käytä tiliä $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute ei voinut palauttaa tätä lompakkoa tilillä $account. Yritä uudelleen.';
  }

  @override
  String get restoreUsePhraseInstead => 'Käytä mieluummin 12 sanaasi';

  @override
  String get restoreStartFresh => 'Aloita alusta';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Kirjoita $word poistaaksesi kaikki lompakot tästä puhelimesta.';
  }

  @override
  String get restoreStartFreshWord => 'POISTA';

  @override
  String get restoreWalletsAction => 'Palauta lompakot';

  @override
  String get seedUnavailableBanner =>
      'Tämä lompakko on palautettava tähän puhelimeen.';

  @override
  String get seedUnavailableAction => 'Palauta';

  @override
  String get storageUnavailableTitle =>
      'Kute ei juuri nyt tavoita puhelimesi suojattua tallennustilaa.';

  @override
  String get storageUnavailableBody =>
      'Lompakkosi ovat turvassa. Yritä hetken päästä uudelleen.';

  @override
  String get storageUnavailableRetry => 'Yritä uudelleen';

  @override
  String get pinSheetLocked =>
      'Liian monta väärää PIN-koodia. Kute on toistaiseksi lukittu.';

  @override
  String get changePinBlocked =>
      'Kute ei voi vaihtaa PIN-koodia, kun lompakkoa ei voida lukea. Yritä myöhemmin uudelleen.';

  @override
  String get backupDoneDeviceBound =>
      'Näillä 12 sanalla palautat tämän lompakon uuteen puhelimeen. Puhelimen varmuuskopiot ja siirrot eivät siirrä lompakkosi avainta.';

  @override
  String get walletsShowQr => 'Näytä QR-koodi';

  @override
  String get seedHiddenWhileRecording =>
      'Palautuslauseke on piilotettu, kun näyttöäsi tallennetaan.';

  @override
  String get seedScreenshotWarning =>
      'Otit kuvakaappauksen palautuslausekkeestasi. Poista se kuvistasi pitääksesi lompakkosi turvassa.';

  @override
  String lockedForTime(String time) {
    return 'Lukittu $time';
  }

  @override
  String get customFee => 'Oma maksu';

  @override
  String get setLabel => 'Aseta';

  @override
  String get standard => 'Normaali';

  @override
  String get sendRouteDetails => 'Reitin tiedot';

  @override
  String get sendRouteDetailsSubtitle =>
      'Kuka siirtää rahat ja minne ne menevät';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset verkossa $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Missä verkossa tämä osoite on?';

  @override
  String get sendTapToChoose => 'Napauta valitaksesi';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Tällä lompakolla voi lähettää vain Bitcoinia.';

  @override
  String get sendWhereTo => 'Minne?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Verkkomaksu: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Tämän koodin voi maksaa vain käyttölompakosta.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Tämä osoite on toisessa verkossa. Valitse seuraavaksi mikä.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Allekirjoittamaton tapahtuma kopioitu';

  @override
  String get hwApproveOnLedger => 'Hyväksy Ledgerillä';

  @override
  String get hwApproveOnJade => 'Hyväksy Jadella';

  @override
  String get hwOtherWaysToSign => 'Muut tavat allekirjoittaa';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Tallenna allekirjoittamaton tapahtumatiedosto SD-kortille tai laitteen tallennustilaan.';

  @override
  String get hwSaveUnsignedTransaction =>
      'Tallenna allekirjoittamaton tapahtuma';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopioi allekirjoittamaton tapahtuma ja liitä se allekirjoitustyökaluusi.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopioi allekirjoittamaton tapahtuma';

  @override
  String get hwNerdFormat => 'Muoto';

  @override
  String get hwNerdSize => 'Koko';

  @override
  String hwNerdBytes(String count) {
    return '$count tavua';
  }

  @override
  String get hwNerdFingerprint => 'Lompakon sormenjälki';

  @override
  String get hwNerdUnsignedTransaction => 'Allekirjoittamaton tapahtuma';

  @override
  String get qrHavingTroubleScanning => 'Ongelmia skannauksessa?';

  @override
  String get qrCouldNotBuild => 'Tämän tapahtuman QR-koodia ei voitu luoda.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Tämä tapahtuma on liian suuri yhdelle QR-koodille. Vaihda animoituun, niin allekirjoituslaitteesi skannaa kaikki $count kehystä itse.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Tämä tapahtuma on liian suuri yhdelle QR-koodille. Käytä sen sijaan animoitua.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Hyväksyt sen seuraavaksi laitteellasi';

  @override
  String get sendPreparingTransaction => 'Valmistellaan tapahtumaa…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-maksu';

  @override
  String get sendDetectedLightningAddress => 'Lightning-osoite';

  @override
  String get sendVerifiedByBranta => 'Brantan vahvistama';

  @override
  String get sendBrantaTampered =>
      'Branta ilmoittaa, että tämä osoite on vaihdettu. Tarkista se vastaanottajalta ennen lähettämistä.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-osoite';

  @override
  String get sendDetectedSpendingWalletAddress => 'Käyttölompakon osoite';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum-tyyppinen osoite';

  @override
  String get sendDetectedSolanaAddress => 'Solana-osoite';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet näkyy nyt muiden lompakoidesi kanssa.';
  }

  @override
  String get sendCouldNotSend =>
      'Lähetys epäonnistui. Lompakostasi ei lähtenyt mitään.';

  @override
  String get sendCouldNotComplete =>
      'Lähetystä ei voitu viedä loppuun. Tarkista toimintasi ennen kuin yrität uudelleen.';

  @override
  String get sendCouldNotEstimateFee =>
      'Maksua ei voitu arvioida. Yritä uudelleen.';

  @override
  String get sendCouldNotPrepare =>
      'Maksua ei voitu valmistella. Tarkista summa ja osoite ja yritä uudelleen.';

  @override
  String get scanCouldNotRead => 'Koodia ei voitu lukea. Yritä uudelleen.';

  @override
  String get scanSecretRefused =>
      'Tämä koodi näyttää palautuslauseelta tai yksityiseltä avaimelta, ei osoitteelta. Pidä se yksityisenä.';

  @override
  String get walletImportCouldNotImport =>
      'Lompakkoa ei voitu tuoda. Yritä uudelleen.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Nostoa ei voitu lunastaa. Yritä uudelleen.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Tiedostoa ei voitu lukea. Valitse allekirjoitettu tapahtumatiedosto ja yritä uudelleen.';

  @override
  String get hwCouldNotSignWithJade =>
      'Jadella allekirjoitus epäonnistui. Tarkista laite ja yritä uudelleen.';

  @override
  String get jadeErrorWrongDevice =>
      'Tämä Jade ei ole tähän lompakkoon pariliitetty laite. Mitään ei allekirjoitettu. Yhdistä pariliitetty Jade tai pariliitä tämä uudelleen päivittämällä lompakon pääsormenjälki.';

  @override
  String get medium => 'Keskitaso';

  @override
  String get claimFeeWarning => 'Maksu on yli puolet talletuksen arvosta';

  @override
  String get claimFeeExceedsDeposit => 'Maksu ylittää talletuksen arvon';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Ylös';

  @override
  String get downLabel => 'Alas';

  @override
  String get backUpBannerTitle => 'Varmuuskopioi lompakkosi';

  @override
  String get backUpBannerSubtitle => 'Siltä varalta, että kadotat puhelimesi';

  @override
  String get backUpBannerAction => 'Varmuuskopioi';

  @override
  String get cancelOrder => 'Peruuta tilaus';

  @override
  String get requestRefund => 'Pyydä palautusta';

  @override
  String get unspent => 'KÄYTTÄMÄTÖN';

  @override
  String get scanQrCode => 'Skannaa QR-koodi';

  @override
  String get importFile => 'Tuo tiedosto';

  @override
  String get confirmImport => 'Vahvista tuonti';

  @override
  String get openBitcoinApp => 'Avaa Bitcoin-sovellus';

  @override
  String get addWallet => 'Lisää tili';

  @override
  String get recoveryPhrase => 'Palautuslauseke';

  @override
  String get qrError => 'QR-virhe';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Tapa';

  @override
  String get payout => 'Maksu';

  @override
  String get maxSlippage => 'Enimmäisliukuma';

  @override
  String get tapToRetry => 'Yritä uudelleen napauttamalla';

  @override
  String get resolved => 'Ratkaistu';

  @override
  String get bid => 'Osto';

  @override
  String get ask => 'Myynti';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Virhe: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Ledgerisi on yhdistetty, mutta Bitcoin-sovellus ei ole vielä auki.\\n\\nAvaa Bitcoin-sovellus Ledger-laitteellasi ja napauta sitten Yritä uudelleen.';

  @override
  String get selectWalletType => 'Valitse lompakon tyyppi';

  @override
  String get chooseDeviceForXpub => 'Valitse laite, joka loi tämän xpubin';

  @override
  String connectViaBluetooth(String device) {
    return 'Yhdistä laitteeseen $device Bluetoothilla';
  }

  @override
  String get scanBitcoinAddressQr => 'Skannaa Bitcoin-osoitteen QR-koodi';

  @override
  String get findBitcoinAddressToTrack =>
      'Etsi Bitcoin-osoite, jota haluat seurata.';

  @override
  String get tapToScanQrCode => 'Napauta alta skannataksesi QR-koodin.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Liitä Bitcoin-osoite leikepöydältä';

  @override
  String get searchPredictions => 'Hae ennusteita...';

  @override
  String get labelOptional => 'Nimike (valinnainen)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Yhdistä Jade';

  @override
  String get connectLedger => 'Yhdistä Ledger';

  @override
  String get target => 'Tavoite';

  @override
  String get attention => 'Huomio';

  @override
  String get sdCard => 'SD-kortti';

  @override
  String get utxoDust => 'Pöly';

  @override
  String get coinMapAgeTitle => 'Ikä';

  @override
  String get coinMapAgeDay => 'Alle päivä';

  @override
  String get coinMapAgeMonth => 'Alle kuukausi';

  @override
  String get coinMapAgeYear => 'Alle vuosi';

  @override
  String get coinMapAgeOlder => 'Yli vuosi';

  @override
  String coinMapDustLegend(String sats) {
    return 'Pöly alle $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Pölykolikot';

  @override
  String get coinMapSmallCoins => 'Pienemmät kolikot';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count t';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count pv';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count kk';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count v';
  }

  @override
  String get pinsDoNotMatchRetry => 'Ei täsmännyt. Anna se uudelleen.';

  @override
  String get referrerFriendInvitedYou => 'Ystävä kutsui sinut';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Kutsu $count ystävää lisää ansaitaksesi $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Yhdistä laitteesi uudelleen';

  @override
  String get restoreAddAddressAgainRow => 'Lisää osoite uudelleen';

  @override
  String get restoreImportWalletAgainRow => 'Tuo lompakko uudelleen';

  @override
  String removeWalletTitle(String name) {
    return 'Poistetaanko $name tästä puhelimesta?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Bitcoinisi pysyvät laitteellasi. Voit lisätä sen uudelleen milloin tahansa.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute lakkaa näyttämästä tätä lompakkoa. Mitään ei käytetä eikä siirretä.';

  @override
  String get removeWalletTrackedBody =>
      'Kute lakkaa seuraamasta tätä osoitetta. Mitään ei käytetä eikä siirretä.';

  @override
  String get removeWalletHotBody =>
      'Saat sen takaisin vain sen palautuslausekkeella. Varmista, että se on kirjoitettu ylös.';

  @override
  String get removeWalletPasskeyBody =>
      'Voit lisätä sen myöhemmin takaisin tilillä, jolla loit sen.';

  @override
  String get removeWalletAction => 'Poista';

  @override
  String get forgotPinTitle => 'Unohditko PIN-koodisi?';

  @override
  String get forgotPinBody =>
      'Lisää se takaisin pääsyavaimella tai 12 sanallasi.';

  @override
  String get forgotPinAction => 'Poista ja aloita alusta';

  @override
  String get walletTypeHardware => 'Laitelompakko';

  @override
  String get walletTypeViewOnly => 'Vain katselu';

  @override
  String get walletTypeTracked => 'Seurattu osoite';

  @override
  String get walletTypeBitcoin => 'Bitcoin-lompakko';

  @override
  String get walletTypeKute => 'Kute-lompakko';

  @override
  String get walletPublicKey => 'Lompakon julkinen avain';

  @override
  String get walletPublicKeyShowFull => 'Näytä koko avain';

  @override
  String get sparkRecoveryNote =>
      'Spark on nopea kerros Bitcoinin päällä, jossa Kute pitää saldosi. Vain sinä hallitset sitä. Tavallinen Bitcoin-lompakko ei näytä tätä saldoa näillä sanoilla. Palauta ne lompakkoon, joka tukee Sparkia, kuten Kute, Wallet of Satoshi tai Breezin Glow.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Älä koskaan jaa näitä sanoja. Kuka tahansa, jolla ne ovat, voi viedä kaiken tästä lompakosta.';

  @override
  String get viewOnlyWalletTitle => 'Vain katselu -lompakko';

  @override
  String get seedWordsViewOnlyNote =>
      'Tämä lompakko on vain katselua varten. Sen avaimet eivät ole tässä puhelimessa, joten näytettävää palautuslauseketta ei ole.';

  @override
  String get exportCollectingActivity => 'Kerätään toimintaasi';

  @override
  String get exportBuildingReport => 'Luodaan raporttia';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'Tukitiedot ja tekniset asetukset';

  @override
  String get settingsServerDefault => 'Oletus';

  @override
  String get settingsServerCustom => 'Mukautettu';

  @override
  String get settingsServerCustomSubtitle => 'Oma palvelimesi';

  @override
  String get settingsMoreServers => 'Lisää palvelimia';

  @override
  String get settingsServerAddress => 'Palvelimen osoite';

  @override
  String get settingsServerAddressExample =>
      'Esimerkiksi electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Anna palvelimen osoite muodossa electrum.example.com:50002 tai https-osoite.';

  @override
  String get importScanQrDescription => 'Skannaa laitteesi näyttämä QR-koodi';

  @override
  String get importFileDescription => 'Lataa laitteesi viemä tiedosto';

  @override
  String get importPasteDescription => 'Liitä avain tähän';

  @override
  String get importPasteHint => 'Liitä laitteesi julkinen avain';

  @override
  String get importKeyLooksGood => 'Näyttää hyvältä';

  @override
  String get importCustomPath => 'Mukautettu';

  @override
  String get importWhereIsQr => 'Mistä löydän QR-koodin?';

  @override
  String get scannerKeepInFrame => 'Pidä koodi kehyksessä';

  @override
  String get trackAddressPasteHint => 'Liitä Bitcoin-osoite';

  @override
  String get trackAddressWatchOnlyNote =>
      'Voit seurata tätä osoitetta, mutta et voi lähettää siitä.';

  @override
  String get trackAddressHeroTitle => 'Seuraa Bitcoin-osoitetta';

  @override
  String get trackAddressHeroSubtitle => 'Näe sen saldo ja toiminta Kutessa.';

  @override
  String get settingsBackupAndRecovery => 'Varmuuskopio ja palautus';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Näytä palautuslauseke';

  @override
  String get recoveryPhraseCopied =>
      'Palautuslauseke kopioitu. Leikepöytä tyhjenee 60 sekunnin kuluttua.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Lompakon $walletName palautuslauseketta ei voitu näyttää. Yritä uudelleen.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Palautuslauseketta ei voitu ladata. Yritä uudelleen.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Anna PIN nähdäksesi palautuslausekkeen';

  @override
  String get recoveryPhraseInvalid =>
      'Nämä sanat eivät muodosta kelvollista palautuslauseketta. Tarkista jokainen sana ja yritä uudelleen.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Anna palautuslauseke tuodaksesi lompakkosi takaisin.';

  @override
  String get recoveryPhraseSectionLabel => 'Palautuslauseke';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Lompakkoasi ei löytynyt. Yritä uudelleen tai kirjaudu 12 sanallasi.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Lompakkoa ei voitu avata. Yritä uudelleen tai kirjaudu 12 sanallasi.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Lompakkoa ei löytynyt. Kirjaudu sen sijaan 12 sanallasi.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Avaa: $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Ota lompakko käyttöön';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute suojaa lompakkosi menetelmällä $method. Mitään ei tarvitse kirjoittaa ylös.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Käytä: $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Kirjautumisesi tallennetaan tiliisi $account. Kun pidät tilin, pääset takaisin sisään uudella puhelimella.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-tili';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-tili';

  @override
  String get passkeyChoiceCancelled =>
      'Käyttöönotto peruttiin. Mitään ei luotu.';

  @override
  String get passkeyBackupSyncing => 'Varmuuskopiota synkronoidaan…';

  @override
  String get passkeyFinishBackupTitle => 'Viimeistele tämän lompakon tallennus';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Tallentaa nimen, ei yksityisiä avaimia';

  @override
  String get passkeyFinishBackupBody =>
      'Vahvista avainkoodillasi, niin tämän lompakon nimi tallennetaan ja uusi puhelin löytää sen. Yksityisiä avaimiasi ei koskaan jaeta.';

  @override
  String get passkeyFinishBackupFailed =>
      'Tämän lompakon nimeä ei voitu tallentaa. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get passkeyCreateNewTitle => 'Avainkoodia ei löytynyt';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Mitään ei luotu. Luodaanko tälle lompakolle uusi avainkoodi $method-tunnistuksella?';
  }

  @override
  String get passkeyCreateNewAction => 'Luo uusi avainkoodi';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Menetelmää $method ei voitu ottaa käyttöön. Lompakkosi luotiin sen sijaan palautussanoilla.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'sormenjälki';

  @override
  String get biometricFaceUnlock => 'kasvojentunnistus';

  @override
  String get confirmationAddressTracked => 'Osoite lisätty';

  @override
  String get errorCopyCreateWallet =>
      'Lompakkoa ei voitu luoda. Yritä uudelleen.';

  @override
  String get errorCopySetPin =>
      'PIN-koodia ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get errorCopyUnlock => 'Kutea ei voitu avata. Yritä uudelleen.';

  @override
  String get errorCopyRecoverWallet =>
      'Lompakkoa ei voitu palauttaa. Tarkista sanat ja yritä uudelleen.';

  @override
  String get errorCopyImportWallet =>
      'Lompakkoa ei voitu lisätä. Yritä uudelleen.';

  @override
  String get errorCopyTrackAddress =>
      'Osoitetta ei voitu lisätä. Yritä uudelleen.';

  @override
  String get errorCopyReadFile => 'Tiedostoa ei voitu lukea. Yritä uudelleen.';

  @override
  String get errorCopyExport => 'Raporttia ei voitu luoda. Yritä uudelleen.';

  @override
  String get errorCopyChangePin =>
      'PIN-koodia ei voitu päivittää. Yritä uudelleen.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute ei voinut tallentaa tätä lompakkoa tähän puhelimeen. Mitään ei poistettu. Yritä uudelleen.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Tämä reitti ei ole tilapäisesti käytettävissä. Yritä myöhemmin uudelleen.';

  @override
  String get pleaseSetUpPINFirst => 'Aseta ensin PIN';

  @override
  String connectingToDevice(String device) {
    return 'Yhdistetään laitteeseen $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Lompakon tietoja ei saatu.';

  @override
  String get enterPINOnJadeDevice => 'Anna PIN Jade-laitteella...';

  @override
  String get orderCancelled => 'Tilaus peruttu';

  @override
  String get cannotSellTokenUnavailable =>
      'Ei voi myydä: tokenin tunnus ei saatavilla';

  @override
  String soldShares(String shares, String outcome) {
    return 'Myyty $shares osuutta vaihtoehdosta $outcome';
  }

  @override
  String get loadingAccount => 'Ladataan tiliäsi...';

  @override
  String get outcomeNotAvailable =>
      'Tällä vaihtoehdolla ei voi vielä käydä kauppaa.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Tilaus tehty: $shares osuutta vaihtoehdosta $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Kaupankäynti on rajoitettu alueella, jossa internetyhteytesi näyttää olevan. Jos et ole siellä, tarkista VPN-asetuksesi.';

  @override
  String get ohlcOpen => 'Avaus: ';

  @override
  String get ohlcHigh => 'Ylin: ';

  @override
  String get ohlcLow => 'Alin: ';

  @override
  String get ohlcClose => 'Päätös: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Kerro vähän itsestäsi';

  @override
  String get betaSurveySubtitle =>
      'Näin voimme muokata Kutea kaltaisillesi ihmisille. Täysin vapaaehtoista.';

  @override
  String get betaSurveyGender => 'SUKUPUOLI';

  @override
  String get betaSurveyMale => 'Mies';

  @override
  String get betaSurveyFemale => 'Nainen';

  @override
  String get betaSurveyAge => 'IKÄRYHMÄ';

  @override
  String get betaSurveyContinue => 'Jatka';

  @override
  String get betaSurveySkip => 'Ohita tämä vaihe';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Vähimmäismäärä on $amount tilausta kohden.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Enimmäismäärä on $amount tilausta kohden.';
  }

  @override
  String get cashAppWaitingPayment => 'Odotetaan maksuasi';

  @override
  String get cashAppScanInvoice =>
      'Tai skannaa lasku millä tahansa Lightning-lompakolla.';

  @override
  String get cashAppCopyInvoice => 'Kopioi lasku';

  @override
  String get cashAppInvoiceCopied => 'Lasku kopioitu';

  @override
  String get cashAppWaitingForApp => 'Odotetaan Cash Appia';

  @override
  String get cashAppOpenAgain => 'Avaa Cash App uudelleen';

  @override
  String get cashAppRefundNote => 'Jos olet jo maksanut, summa palautetaan.';

  @override
  String get cashAppPaymentWindowEnded => 'Maksuaika päättyi';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Maksuaika päättyi. Tarkistetaan lopullista tilaa.';

  @override
  String get cashAppCheckStatus => 'Tarkista tila';

  @override
  String get cashAppCreateNewPurchase => 'Luo uusi osto';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Edellinen osto jää Toimintaan. Jo lähetettyä maksua seurataan edelleen.';

  @override
  String get cashAppCancelPurchase => 'Peruuta osto';

  @override
  String get cashAppCancelPurchaseTitle => 'Peruutetaanko tämä osto?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Lasku poistetaan Toiminnasta, eikä siihen odoteta enää mitään. Peruuta vain, jos et ole lähettänyt maksua Cash Appissa. Jo lähetetty maksu saapuu silti.';

  @override
  String get cashAppKeepPurchase => 'Säilytä';

  @override
  String get cashAppPurchaseCancelled => 'Osto peruttu';

  @override
  String get cashAppInvoice => 'Cash App -lasku';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoinia ostettu';

  @override
  String get cashAppDollarsPurchased => 'Dollareita ostettu';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Vastaanotto-osoitetta lompakolle $name ei saatu. Yritä uudelleen.';
  }

  @override
  String get openCashApp => 'Avaa Cash App';

  @override
  String get purchaseProcessing => 'Ostoasi käsitellään...';

  @override
  String get purchaseFailed => 'Osto epäonnistui';

  @override
  String get tryAgain => 'Yritä uudelleen';

  @override
  String get shareLink => 'Jaa';

  @override
  String get deletePayLink => 'Poista';

  @override
  String get receiveInto => 'Vastaanota kohteeseen';

  @override
  String get receiveScanOrShareSubtitle =>
      'Skannaa tai jaa tämä koodi saadaksesi maksun.';

  @override
  String get receiveSyncingWalletCaption =>
      'Lompakkoasi synkronoidaan. Osoite tulee näkyviin hetken kuluttua.';

  @override
  String get receiveBeneficiary => 'Edunsaaja';

  @override
  String get receiveFailedToGetRate => 'Kurssia ei saatu';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Verkkovirhe. Yritä uudelleen napauttamalla.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Ennusteet-tiliäsi otetaan vielä käyttöön. Yritä hetken päästä uudelleen.';

  @override
  String get receiveConnectionFailed => 'Yhteys epäonnistui.';

  @override
  String get receiveAuthenticationFailed => 'Tunnistautuminen epäonnistui.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Osoitteen vahvistus Jadella epäonnistui.';

  @override
  String get receivePickANewHandle =>
      'Valitse uusi tunnus, jolla sinulle voi maksaa.';

  @override
  String get receiveQrFormatUnified => 'Yhdistetty';

  @override
  String get receiveQrFormatBitcoinOnly => 'Vain Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Vain Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-koodi';

  @override
  String get receiveCopyAndPaste => 'Kopioi ja liitä';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Allekirjoitus peruttiin tai epäonnistui.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Varmista, että tiedot vastaavat laitteesi näyttämiä.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Lähetetään $amount $unit Bitcoinia osoitteeseen $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Käytätkö QR-PIN-koodia? Avaa Jade ensin tästä';

  @override
  String get receiveConnecting => 'Yhdistetään...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Tarkista osoite ja summa Jaden näytöltä ennen vahvistamista.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Tarkista osoite ja summa Ledgerin näytöltä ennen vahvistamista.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Tällä nostopyynnöllä ei ole käytettävissä olevaa saldoa.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-nosto';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Tämä nostolinkki on jo käytetty.';

  @override
  String get receiveWithdrawalLinkExpired => 'Tämä nostolinkki on vanhentunut.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Nostopalveluun ei saatu yhteyttä. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Kuvasta ei löytynyt QR-koodia.';

  @override
  String get receiveCameraUnavailable => 'Kamera ei käytettävissä';

  @override
  String get receiveProcessing => 'Käsitellään...';

  @override
  String get receiveGallery => 'Galleria';

  @override
  String get walletsSpendingAccountSection => 'Käyttötili';

  @override
  String get walletsHardwareWalletsSection => 'Laitelompakot';

  @override
  String get walletsWatchAnAddressSection => 'Seuraa osoitetta';

  @override
  String get walletsBank => 'Pankki';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Pankkiyhteydet. Tulossa pian.';

  @override
  String get walletsExchange => 'Pörssi';

  @override
  String get walletsExchangeImportComingSoon => 'Pörssituonti. Tulossa pian.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Tulossa pian.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Tulossa pian.';

  @override
  String get walletsSoon => 'Pian';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Laitteeseen $device ei saatu yhteyttä.';
  }

  @override
  String get walletsConnectionFailed => 'Yhteys epäonnistui';

  @override
  String get walletsAuthenticationFailed => 'Tunnistautuminen epäonnistui';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Avaa Jade ja siirry kohtaan Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Käytätkö QR-PIN-koodia? Avaa Jade ensin tästä';

  @override
  String get walletsJadeQrAppearScan =>
      'Jaden näytölle ilmestyy QR-koodi. Napauta alta skannataksesi sen.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Siirry laitteella $device kohtaan Export Xpub ja näytä QR-koodi.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Napauta alta skannataksesi laitteesi QR-koodin.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Käynnistä Jade ja varmista, että Bluetooth on päällä.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Napauta alta yhdistääksesi. Anna PIN, kun Jade pyytää sitä.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Sulje Ledger Live kokonaan tietokoneelta ja puhelimesta.';

  @override
  String get walletsTurnOnUnlockLedger => 'Käynnistä ja avaa Ledger-laitteesi.';

  @override
  String get walletsAdvanced => 'Lisäasetukset';

  @override
  String get walletsAddressType => 'Osoitetyyppi';

  @override
  String get walletsAddressTypeHelper =>
      'Useimmat nykyaikaiset lompakot käyttävät Native SegWitiä. Vaihda vain, jos laitteesi niin kehottaa.';

  @override
  String get walletsDerivationPath => 'Johtamispolku';

  @override
  String get walletsUsingCustomPathWarning =>
      'Käytössä mukautettu polku. Varmista, että se vastaa laitelompakkoasi.';

  @override
  String get walletsConnect => 'Yhdistä';

  @override
  String get walletsImportXpubExplainer =>
      'Yhdistä laitteesi tuodaksesi sen julkisen avaimen. Kute voi näyttää saldot ja vastaanottaa varoja, kun avaimesi pysyvät laitteella.';

  @override
  String get walletsInvalidKeyHint =>
      'Tämä ei vielä näytä kelvolliselta julkiselta avaimelta';

  @override
  String get walletsInvalidAddressHint =>
      'Tämä ei vielä näytä kelvolliselta Bitcoin-osoitteelta';

  @override
  String get walletsOtherWaysToImport => 'Muut tuontitavat';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Käynnistä Jade ja avaa se PIN-koodilla.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Varmista, että Bluetooth on päällä molemmissa laitteissa.';

  @override
  String get walletsFixKeepJadeClose => 'Pidä Jade lähellä puhelinta.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Sulje Ledger Live tietokoneelta ja puhelimesta.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Avaa Ledgerin lukitus ja avaa Bitcoin-sovellus.';

  @override
  String get walletsTryAgain => 'Yritä uudelleen';

  @override
  String get walletsSupportedModels => 'Tuetut mallit';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Vie lompakkosi laitteella $device tiedostoon (SD-kortti tai tallennustila).';
  }

  @override
  String get walletsTapToImportFile => 'Napauta alta tuodaksesi tiedoston.';

  @override
  String get walletsTrackedAddress => 'Seurattu osoite';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Tälle lompakolle ei ole tallennettu palautuslauseketta.';

  @override
  String get walletsNoAddressStored =>
      'Tälle lompakolle ei ole tallennettu osoitetta.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Turvallinen jakaa. Kuka tahansa voi tällä nähdä lompakon saldon ja historian, mutta ei voi käyttää varoja.';

  @override
  String get walletsNoXpubStored =>
      'Tälle lompakolle ei ole tallennettu xpubia.';

  @override
  String get walletsXpubSafeToShare =>
      'Turvallinen jakaa vain seuranta -sovelluksille. Ei anna oikeutta käyttää varoja.';

  @override
  String get accountName => 'Tilin nimi';

  @override
  String get walletsCheckingYourDevice => 'Tarkistetaan laitettasi…';

  @override
  String get walletsNotAvailableOnDevice =>
      'Ei käytettävissä tällä laitteella.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Ei hallittavaa palautuslauseketta.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Kirjoitat sen sijaan ylös 12 sanan palautuslausekkeen.';

  @override
  String get walletsShown12WordsWarning =>
      'Sinulle näytetään 12 sanan palautuslauseke. Kuka tahansa, jolla se on, pääsee lompakkoosi. Kirjoita se ylös turvalliseen paikkaan.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Jaa koodisi ja ansaitse jopa $rate siitä, mitä Kute tienaa kutsumistasi ystävistä.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Jaa koodisi ja ansaitse osuus siitä, mitä Kute tienaa kutsumistasi ystävistä.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Käytän Kutea. Liity linkilläni ja saat $discount alennusta Kuten maksuista: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Käytän Kutea. Liity linkilläni: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Käytän Kutea. Liity koodillani $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Käytän Kutea. Liity koodillani $code ja saat $discount alennusta Kuten maksuista.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Vahvista ystäväsi kutsu ja saat $discount alennusta Kuten maksuista.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount => 'Vahvista ystäväsi kutsu.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Jos ystävä kutsui sinut, anna hänen koodinsa ja saat $discount alennusta Kuten maksuista.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Jos ystävä kutsui sinut, anna hänen koodinsa.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Kutsu ystäviä ja ansaitse osuus siitä, mitä Kute heistä tienaa.';

  @override
  String get accountCouldntLoadEarnData => 'Tuottotietojasi ei voitu ladata';

  @override
  String get accountTryAgain => 'Yritä uudelleen';

  @override
  String get accountCopyLink => 'Kopioi linkki';

  @override
  String get accountLinkCopied => 'Linkki kopioitu';

  @override
  String get accountCodeCopied => 'Koodi kopioitu';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Käytän Kutea. Liity linkilläni ja saat $discount alennusta Kuten maksuista: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Käytän Kutea. Liity koodillani $code ja saat $discount alennusta Kuten maksuista.';
  }

  @override
  String get accountPendingPayout => 'Odottava maksu';

  @override
  String get accountPaidToDate => 'Maksettu tähän mennessä';

  @override
  String get accountEarnings => 'Ansiot';

  @override
  String get accountNotEnoughDataYet => 'Tietoja ei vielä ole tarpeeksi';

  @override
  String accountDaysAbbrev(int days) {
    return '$days pv';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate, kun ystäviä on $count';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Ystäväsi saavat $discount alennusta Kuten maksuista, kun he ovat kanssasi.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Ansaitse $rate ystäviesi maksuista';
  }

  @override
  String referralHeroLine(String discount) {
    return 'He saavat $discount alennusta Kuten maksuista';
  }

  @override
  String get referralShareInvite => 'Jaa kutsu';

  @override
  String get referralFriendsJoined => 'Liittyneet ystävät';

  @override
  String get referralYourRate => 'Osuutesi';

  @override
  String get referralTopRate => 'Sinulla on korkein osuus';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ystävää',
      one: '1 ystävä',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Jaa linkkisi';

  @override
  String get referralStepShareLine =>
      'Lähetä linkkisi tai koodisi ystävillesi.';

  @override
  String get referralStepJoin => 'He liittyvät ja käyvät kauppaa';

  @override
  String referralStepEarn(String rate) {
    return 'Ansaitset $rate heidän maksuistaan';
  }

  @override
  String get accountPayments => 'Maksut';

  @override
  String get accountYourFriends => 'Ystäväsi';

  @override
  String accountUserNumber(int number) {
    return 'Käyttäjä #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Onko sinulla ystävän koodi?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Anna se, niin ystäväsi saa siitä hyvityksen ja sinä $discount alennusta Kuten maksuista.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Anna se, niin ystäväsi saa siitä hyvityksen.';

  @override
  String get accountCodeHint => 'KOODI';

  @override
  String get accountApplyCode => 'Käytä koodia';

  @override
  String accountCodeApplied(String discount) {
    return 'Koodi otettu käyttöön. Saat nyt $discount alennusta Kuten maksuista.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Koodi otettu käyttöön.';

  @override
  String get accountCodeDoesntExist => 'Koodia ei ole olemassa.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Sinulla on jo ystäväkoodi asetettuna.';

  @override
  String get accountCodeEntryClosed => 'Koodin voi antaa vain 7 päivän ajan.';

  @override
  String get accountCantUseOwnCode => 'Et voi käyttää omaa koodiasi.';

  @override
  String get accountSomethingWentWrong =>
      'Jokin meni pieleen. Yritä uudelleen.';

  @override
  String get accountFollowSystemTheme => 'Seuraa järjestelmän teemaa';

  @override
  String get accountThemeMatchesDevice => 'Teema vastaa laitettasi';

  @override
  String get accountPreparingExport => 'Valmistellaan vientiä...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Ladataan $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Lompakko $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Palvelimeen $input ei saatu yhteyttä. Tarkista isäntä ja portti tai valitse valmis palvelin.';
  }

  @override
  String get accountWallet => 'Lompakko';

  @override
  String get accountHardwareWallets => 'Laitelompakot';

  @override
  String get accountWatchOnly => 'Vain seuranta';

  @override
  String get accountOpenPositions => 'Avoimet positiot';

  @override
  String get accountSpendableBalance => 'Käytettävä saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Aihetta ei voitu ladata. Yritä uudelleen vetämällä alas.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Tässä aiheessa ei ole nyt avoimia markkinoita.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Vähimmäismäärä on $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limiitti';

  @override
  String get betLimitPrice => 'Limiittihinta';

  @override
  String betMarketPrice(String price) {
    return 'Markkina $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Voi toteutua heti omalla hinnallasi tai paremmalla. Toteutumattomat osuudet jäävät avoimiin toimeksiantoihin, kunnes ne toteutuvat tai perutaan.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Aseta $amount limiitti hintaan $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Aseta $amount: $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Aseta $amount';
  }

  @override
  String get betPredictionPlaced => 'Ennuste tehty';

  @override
  String get betCouldNotPlacePrediction => 'Ennustetta ei voitu tehdä';

  @override
  String get betFundsSafeRetryOrClose =>
      'Varasi ovat turvassa. Yritä uudelleen tai sulje. Mitään ei jäänyt jumiin.';

  @override
  String get betPlacingOrder => 'Tehdään toimeksiantoa';

  @override
  String get betSendingBitcoin => 'Lähetetään bitcoinia';

  @override
  String get betContactingPolymarket => 'Otetaan yhteyttä Polymarketiin';

  @override
  String get betSwitchToSpendingWallet => 'Vaihda käyttölompakkoon';

  @override
  String get betAddSpendingWallet => 'Lisää käyttölompakko';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Ennusteet tehdään käyttölompakostasi. Nykyinen tilisi on vain allekirjoitusta varten, eikä sillä voi tehdä toimeksiantoja.';

  @override
  String get betNeedSpendingWallet =>
      'Tarvitset käyttölompakon ennusteiden tekemiseen. Laite-, vain seuranta- ja seuratut tilit eivät voi allekirjoittaa toimeksiantoja.';

  @override
  String get betSwitchWallet => 'Vaihda lompakkoa';

  @override
  String get betCreateSpendingWallet => 'Luo käyttölompakko';

  @override
  String betYesPrice(String price) {
    return 'Kyllä $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ei $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Tehdään toimeksiantoa...';

  @override
  String get betCurrentValue => 'Nykyarvo';

  @override
  String betPercentChance(String percent) {
    return '$percent % todennäköisyys';
  }

  @override
  String get betShares => 'Osuudet';

  @override
  String get betInvested => 'Sijoitettu';

  @override
  String betEndsDate(String date) {
    return 'Päättyy $date';
  }

  @override
  String get betNoHistoryYet => 'Ei vielä historiaa';

  @override
  String get betClosingConditions => 'Sulkemisehdot';

  @override
  String get betMarketCategory => 'Markkina';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Päättyy';

  @override
  String get betYesChance => 'Kyllä-todennäköisyys';

  @override
  String get betAwaitingLiquidity => 'Ei vielä auki';

  @override
  String get betNoPricesYet => 'Ei vielä hintoja';

  @override
  String get betTapMarketToPredict => 'Napauta markkinaa ennustaaksesi';

  @override
  String get betMarketsSuffix => 'markkinaa';

  @override
  String get betNo => 'Ei';

  @override
  String get betDraw => 'Tasapeli';

  @override
  String get bet24hVolume => '24 h volyymi';

  @override
  String get betTotalVolume => 'Kokonaisvolyymi';

  @override
  String get betLiquidity => 'Likviditeetti';

  @override
  String get betMarketInfo => 'Markkinan tiedot';

  @override
  String get betLivestream => 'Suora lähetys';

  @override
  String get betAbout => 'Tietoja';

  @override
  String get betResolution => 'Ratkaisu';

  @override
  String get betMarketCreated => 'Markkina luotu';

  @override
  String get betTradingIsOpen => 'Kaupankäynti on auki';

  @override
  String get betTradingActive => 'Kaupankäynti käynnissä';

  @override
  String get betBuyAndSellShares => 'Osta ja myy osuuksia';

  @override
  String get betMarketCloses => 'Markkina sulkeutuu';

  @override
  String get betDateTbd => 'Päivä vahvistetaan';

  @override
  String get betWinnersPaid => 'Voittajille maksetaan 1,00 \$ osuutta kohden';

  @override
  String get betGroupMoneyline => 'Voittaja';

  @override
  String get betGroupSpread => 'Tasoitus';

  @override
  String get betGroupTotals => 'Yli/alle';

  @override
  String get betGroupProps => 'Muut ennusteet';

  @override
  String get betGroupOther => 'Muut';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limiittimyynti lähetetty hintaan $price. Seuraa toteutumattomia osuuksia avoimissa toimeksiannoissa.';
  }

  @override
  String get betPositionSold => 'Positio myyty';

  @override
  String get betCouldNotSell => 'Myynti epäonnistui';

  @override
  String get betSharesSafeRetryOrClose =>
      'Osuutesi ovat turvassa. Yritä uudelleen tai sulje. Mitään ei jäänyt jumiin.';

  @override
  String get betSellAt => 'Myy hintaan';

  @override
  String betSharesCount(String count) {
    return '$count osuutta';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Keskim. $avg  ·  Nyt $now';
  }

  @override
  String get betSellingEllipsis => 'Myydään...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Myy hintaan $price · limiitti';
  }

  @override
  String get betPlaceLimit => 'Aseta limiittihinta';

  @override
  String get sellNow => 'Myy nyt';

  @override
  String get betPositionCleared => 'Positio poistettu';

  @override
  String get predictDustSellError =>
      'Kukaan ei enää osta tätä vaihtoehtoa. Sen hinta on käytännössä 0 \$, joten näitä osuuksia ei voi myydä. Kun markkina ratkeaa, voit poistaa position.';

  @override
  String get betAlreadyClaimedRefreshing => 'Jo lunastettu. Päivitetään…';

  @override
  String get betClaimNothingHeld =>
      'Jo myyty tai lunastettu. Tästä ennusteesta ei ole enää lunastettavaa.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket kirjaa tätä tulosta vielä. $amount on lunastettavissa muutaman minuutin päästä.';
  }

  @override
  String get betNoPayout => 'Ei maksua';

  @override
  String betClaimAmount(String amount) {
    return 'Lunasta $amount';
  }

  @override
  String get betClearPosition => 'Poista positio';

  @override
  String get betOpenOrders => 'Avoimet toimeksiannot';

  @override
  String get betLoadingEllipsis => 'Ladataan…';

  @override
  String get betNoRestingOrders =>
      'Ei odottavia toimeksiantoja.\nTekemäsi limiittitoimeksiannot näkyvät tässä.';

  @override
  String get betCouldNotCancel => 'Peruutus epäonnistui. Yritä uudelleen.';

  @override
  String get betBuyUpper => 'OSTO';

  @override
  String get betSellUpper => 'MYYNTI';

  @override
  String get betOrder => 'Toimeksianto';

  @override
  String get betLimitPending => 'Limiitti · odottaa';

  @override
  String betExecutesAt(String price) {
    return 'Toteutuu hintaan $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Ostaa, kun hinta laskee tasolle $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Ostaa, kun hinta saavuttaa tason $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Myy, kun hinta nousee tasolle $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Myy, kun hinta saavuttaa tason $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Osta $count osuutta · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Myy $count osuutta · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % toteutunut, osittain täsmätty';
  }

  @override
  String get betRestingBuyNote =>
      'Odottaa kirjassa. Se ei näy positioissasi ennen kuin toteutuu.';

  @override
  String get betRestingSellNote =>
      'Odottaa kirjassa. Osuutesi pysyvät varattuina, kunnes se toteutuu.';

  @override
  String get betRoutingToBitcoinWallet => 'Ohjataan Bitcoin-lompakkoosi…';

  @override
  String betEndsCountdown(String time) {
    return 'PÄÄTTYY $time';
  }

  @override
  String get depositToPickerTitle => 'Talleta kohteeseen';

  @override
  String get depositPickHowYouWantToPay => 'Valitse, miten haluat maksaa.';

  @override
  String get homeNavConversionStarted => 'Muunnos aloitettu';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- tai Spark-osoite';

  @override
  String get sendAutoSwapFromBitcoin => 'Bitcoinistasi';

  @override
  String get sendAddressNotIdentified => 'Osoitetta ei tunnistettu';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Jatka valitsemalla verkko listasta';

  @override
  String get sendOtherCrypto => 'Muu krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Minne rahat lähetetään?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Lompakko vaihtui valmistelun aikana. Napauta Yritä uudelleen luodaksesi sen nykyiselle lompakolle.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Summa on alle verkon vähimmäismäärän on-chain-tapahtumalle. Kokeile suurempaa summaa tai valitse pienempi maksu.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldo ei riitä summaan ja verkkomaksuun. Pienennä summaa tai napauta 100 % lähettääksesi kaiken.';

  @override
  String get sendFeeChangedTryAgain =>
      'Verkkomaksu muuttui tarkistuksesi jälkeen. Lompakostasi ei lähtenyt mitään. Yritä uudelleen nähdäksesi uuden summan.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Kohdeosoite on virheellinen.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Tämä lompakko lähettää on-chain-Bitcoinia. Vaihda käyttölompakkoon maksaaksesi Lightningilla.';

  @override
  String get sendFromPickerTitle => 'Lähetä lompakosta';

  @override
  String get sendHowMuchBitcoin => 'Kuinka paljon Bitcoinia?';

  @override
  String get sendHowMuch => 'Kuinka paljon?';

  @override
  String get sendWhereShouldItLand => 'Minne se lähetetään?';

  @override
  String get sendReview => 'Tarkista';

  @override
  String get sendConfirmTheDetails => 'Vahvista tiedot.';

  @override
  String get sendSign => 'Allekirjoita';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Allekirjoita tapahtuma laitteellasi.';

  @override
  String get sendCalculatingEllipsis => 'Lasketaan…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Reaaliaikainen hinta · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Reaaliaikainen hinta · $provider · maksu $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Käytettävissä · $balance';
  }

  @override
  String get sendEstimatedTime => 'Arvioitu aika';

  @override
  String get sendNetworkSpeed => 'Verkon nopeus';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Tarvitaan ₿$needed · on ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Summa on liian pieni on-chain-lähetykseen. Suurenna summaa.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Summa on alle verkon vähimmäismäärän. Suurenna summaa.';

  @override
  String get sendDestinationAddressIsInvalid => 'Kohdeosoite on virheellinen.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Reititysmaksu';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Tämä maksupyyntö tukee vain Lightningia. Vaihda Lightningia tukevaan lompakkoon maksaaksesi.';

  @override
  String get sendPasteBitcoinAddress => 'Liitä Bitcoin-osoite';

  @override
  String get sendPasteAddressOrLightning => 'Liitä osoite tai @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Tämä lompakko lähettää on-chain-Bitcoinia. Vaihda käyttölompakkoon maksaaksesi Lightningilla.';

  @override
  String get sendSendingEllipsis => 'Lähetetään…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Varat lähtevät lompakostasi heti';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Luodaan allekirjoittamatonta tapahtumaa…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Tapahtumaa ei voitu valmistella';

  @override
  String get sendUnknownError => 'Tuntematon virhe';

  @override
  String get sendSendFailed => 'Lähetys epäonnistui';

  @override
  String get sendReadyToSend => 'Valmis lähetettäväksi';

  @override
  String get sendSteps => 'Vaiheet';

  @override
  String get sendProgress => 'Edistyminen';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Älä sulje sovellusta, ennen kuin tämä on valmis.';

  @override
  String get activityTracked => 'Seurattu';

  @override
  String get activitySignerDevices => 'Allekirjoituslaitteet';

  @override
  String get activityNoAccountsMatchAction =>
      'Mikään tili ei sovi tähän toimintoon.';

  @override
  String get activityUtxos => 'Kolikot';

  @override
  String get activityBitcoinWaiting => 'Bitcoinia odottaa';

  @override
  String get activityTapToAddToWallet => 'Lisää lompakkoon napauttamalla';

  @override
  String get activityDepositWaiting => 'Talletus odottaa';

  @override
  String get activityTapToAddToBalance => 'Lisää saldoosi napauttamalla';

  @override
  String get activityAddingToBalance => 'Lisätään saldoosi…';

  @override
  String depositStatusConfirming(String current) {
    return 'Vahvistetaan · $current/3';
  }

  @override
  String get depositStatusWaitingFee => 'Odottaa matalampaa maksua';

  @override
  String get depositStatusFailed => 'Ei voitu vielä lisätä';

  @override
  String get depositAutoAfterConfirmations =>
      'Lisätään automaattisesti, usein muutamassa minuutissa ja viimeistään 3 vahvistuksen jälkeen. Ensimmäisestä vahvistuksesta alkaen voit ehkä lunastaa sen aiemmin maksua vastaan.';

  @override
  String get activityClaimNowAvailable => 'Lunastettavissa nyt';

  @override
  String get depositReasonFeeHigh =>
      'Talletuksen lisäämisen maksu on juuri nyt epätavallisen korkea. Se lisätään automaattisesti, kun maksu laskee, tai voit lunastaa sen nyt.';

  @override
  String get depositReasonFailed =>
      'Talletusta ei voitu vielä lisätä. Yritä uudelleen.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Lunasta nyt · maksu $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Maksu heti lunastamisesta';

  @override
  String get depositWaitForLowerFee => 'Odota matalampaa maksua';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount odottaa lisäämistä saldoosi';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Vahvista enintään $fee maksu';
  }

  @override
  String get depositClaimFailedTitle => 'Bitcoinia ei voitu lisätä';

  @override
  String get activityAddToWallet => 'Lisää lompakkoon';

  @override
  String get activityArriving => 'Saapumassa';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current/3 vahvistusta';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current/3 vahvistusta. Bitcoinisi ovat käytettävissä viimeistään kolmannen jälkeen, usein aiemmin.';
  }

  @override
  String get activityFeeLimit => 'Maksuraja';

  @override
  String activityUpToAmount(String amount) {
    return 'Enintään $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Hinnoitellaan, kun lisäät sen';

  @override
  String get activityBitcoinAdded => 'Bitcoinit lisätty lompakkoosi';

  @override
  String get activityBitcoinAddedPending =>
      'Voi kestää muutaman minuutin ennen kuin se näkyy saldossasi.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Näiden bitcoinien lisäämiseen tarvitaan $amount verkkomaksu, mikä ylittää rajasi. Nosta rajaa Lisäasetuksista ja yritä uudelleen.';
  }

  @override
  String get receiveMoreOptions => 'Lisää vaihtoehtoja';

  @override
  String get investingTrailingStop => 'Liukuva stop';

  @override
  String get receiveCreateRequest => 'Luo pyyntö';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Lähetä USDC:tä Polygon-verkossa. Se muunnetaan bitcoiniksi saapuessaan.';

  @override
  String get receiveSendUsdcOnPolygon => 'Lähetä USDC:tä Polygon-verkossa.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Myös siltautettu USDC (USDC.e) hyväksytään.';

  @override
  String get activityChangeOutput => 'Vaihtoraha';

  @override
  String get activityNetworkFee => 'Verkkomaksu';

  @override
  String get activityOtherOutputs => 'Muut';

  @override
  String get activityNeedsAttention => 'Vaatii huomiota';

  @override
  String get activityStatusCode => 'Tilakoodi';

  @override
  String get activityNoLongerTracked => 'Ei enää seurannassa';

  @override
  String get activityLegacyOrderNote =>
      'Kute ei enää tue tätä palveluntarjoajaa, joten tilausta ei päivitetä. Tiedot näyttävät viimeisimmän tilan, jonka Kute näki.';

  @override
  String get activityTrackExchange => 'Seuraa tätä vaihtoa';

  @override
  String get activityViewOnBlockchain => 'Näytä lohkoketjussa';

  @override
  String get searchIdlePrompt =>
      'Hae tapahtumia, Ennusteita ja Sijoita-markkinoita';

  @override
  String get searchInvestingMarket => 'Sijoita-markkina';

  @override
  String get searchCryptoMarkets => 'Kryptomarkkinat';

  @override
  String get activitySender => 'Lähettäjä';

  @override
  String get depositAddFailed =>
      'Bitcoineja ei voitu lisätä lompakkoosi. Yritä uudelleen.';

  @override
  String get receiveRequestFailed =>
      'Maksupyyntöä ei voitu luoda. Yritä uudelleen.';

  @override
  String get receiveDepositAddressFailed =>
      'Talletusosoitetta ei voitu luoda. Yritä uudelleen.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Muut kolikot voivat saapua vain käyttölompakkoosi. Vaihda siihen ja yritä uudelleen.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Tämä kolikko ja verkko eivät ole vielä käytettävissä talletuksille. Valitse toinen.';

  @override
  String get activityStables => 'Vakaat';

  @override
  String get activityBitcoinWallet => 'Bitcoin-lompakko';

  @override
  String get activityNoBalancesYet => 'Ei vielä saldoja';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolikkoa',
      one: '1 kolikko',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'live-linja';

  @override
  String get activityToday => 'Tänään';

  @override
  String get activityYesterday => 'Eilen';

  @override
  String activityRowBought(String name) {
    return 'Ostettu · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Myyty · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Voitto · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Häviö · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Ennuste · $name';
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
    return 'Pienennetty · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvidoitu · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'kohteeseen $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'kohteesta $name';
  }

  @override
  String get activityRowDeposit => 'Talletus';

  @override
  String get activityRowWithdraw => 'Nosto';

  @override
  String get activityNoTransactionsYet => 'Ei vielä tapahtumia';

  @override
  String get activityDollar => 'Dollari';

  @override
  String get activityBlock => 'Lohko';

  @override
  String get activityTxHash => 'Tx-tiiviste';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Odottaa talletusta';

  @override
  String get activityDepositReceived => 'Talletus vastaanotettu';

  @override
  String get activityApproved => 'Hyväksytty';

  @override
  String get activityProcessingEllipsis => 'Käsitellään…';

  @override
  String get usdAccountTab => 'Dollarit';

  @override
  String activityFromAmount(String amount) {
    return 'summasta $amount';
  }

  @override
  String get activityUnclaimed => 'Lunastamaton';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Lompakkosi';

  @override
  String get activityReference => 'Viite';

  @override
  String get activityDepositNetwork => 'Talletusverkko';

  @override
  String get activityReceiveNetwork => 'Vastaanottoverkko';

  @override
  String get activityWithdrawalAddress => 'Nosto-osoite';

  @override
  String get activityExchangeId => 'Vaihdon tunnus';

  @override
  String get activityInvoicePaidByCashApp => 'Lasku maksettu Cash Appilla';

  @override
  String get activityDeliveredTo => 'Toimitettu';

  @override
  String get activityRefundAddress => 'Palautusosoite';

  @override
  String get predictionsCryptoMarkets => 'Kryptomarkkinat';

  @override
  String get activitySettling => 'Selvitetään';

  @override
  String get activitySettled => 'Selvitetty';

  @override
  String activityAmountProfit(String amount) {
    return '$amount voittoa';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount tappiota';
  }

  @override
  String get activitySharesLowercase => 'osuutta';

  @override
  String get activityTrade => 'Kauppa';

  @override
  String get activityOutcome => 'Vaihtoehto';

  @override
  String get activityBacked => 'Tuettu';

  @override
  String get activityProfit => 'Voitto';

  @override
  String get activityLoss => 'Tappio';

  @override
  String get activityValueThen => 'Arvo silloin';

  @override
  String get activityChangeSince => 'Muutos sen jälkeen';

  @override
  String get activityNerdData => 'Nörttidata';

  @override
  String activityInputIndex(String index) {
    return 'Syöte #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Tuloste #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain-talletus';

  @override
  String get predictOrderBookUnavailable => 'Tilauskirja ei saatavilla';

  @override
  String predictTradeYes(String price) {
    return 'Kyllä $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Ei $price';
  }

  @override
  String get predictInfoTab => 'Tiedot';

  @override
  String get predictNewsTab => 'Uutiset';

  @override
  String get predictEndDate => 'Päättymispäivä';

  @override
  String get predictTbd => 'Avoin';

  @override
  String get predictPayoutPerShare => '1,00 \$ / osuus';

  @override
  String get predictJustNow => 'juuri nyt';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min sitten';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours t sitten';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days pv sitten';
  }

  @override
  String get predictNoCommentsYet => 'Ei vielä kommentteja';

  @override
  String get predictAnonymousUser => 'Anonyymi';

  @override
  String get betPlacedJustNow => 'tehty juuri nyt';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'tehty $minutes min sitten';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'tehty $hours t sitten';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'tehty $days pv sitten';
  }

  @override
  String get polyChartBought => 'Ostettu';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change viim. $span';
  }

  @override
  String get betTbd => 'Avoin';

  @override
  String get betClosed => 'Suljettu';

  @override
  String get betNow => 'Nyt';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Ennusteet-lompakko ei ole vielä valmis. Yritä hetken päästä uudelleen.';

  @override
  String get homeNavPredictionsBalance => 'Ennusteiden saldo';

  @override
  String get homeNavMasterFingerprint => 'Pääsormenjälki';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Liitä laitelompakkosi 8 merkin sormenjälki. Löydät sen laitteesi asetuksista tai tunnistevalikosta.';

  @override
  String get homeNavDerivationPath => 'Johtamispolku';

  @override
  String get homeNavEnter8HexCharacters => 'Anna 8 heksamerkkiä';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Oltava tasan 8 heksamerkkiä (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Pankkitili';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Ennusteet eivät ole saatavilla täällä';

  @override
  String get hwScanningForDevices => 'Etsitään laitteita...';

  @override
  String get hwNoDevicesFound => 'Laitteita ei löytynyt';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laitetta löytyi',
      one: '1 laite löytyi',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Etsitään $brand-laitteita...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return '$brand-laitteita ei löytynyt';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Varmista, että Jade on päällä ja Bluetooth käytössä.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Varmista, että Ledgerin lukitus on avattu ja Bluetooth käytössä.';

  @override
  String get hwJadeDevice => 'Jade-laite';

  @override
  String get hwLedgerDevice => 'Ledger-laite';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animoitu';

  @override
  String get qrModeStatic => 'Staattinen';

  @override
  String get qrSingleCode => 'Yksi QR-koodi';

  @override
  String qrDensityBytes(int bytes) {
    return 'Tiheys: $bytes tavua';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-koodia';
  }

  @override
  String get milestones => 'Virstanpylväät';

  @override
  String get milestoneFirstSatTitle => 'Ensimmäinen satisi';

  @override
  String get milestoneFirstSatSubtitle => 'Vastaanotit ensimmäiset bitcoinisi.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle => 'Saldosi ylitti 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle => 'Saldosi ylitti 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Ensimmäinen Lightning-maksu';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Maksoit Lightningilla ensimmäistä kertaa.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Ensimmäinen säästötalletus';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Teit ensimmäisen säästötalletuksesi.';

  @override
  String get milestoneFirstPredictionTitle => 'Ensimmäinen ennuste';

  @override
  String get milestoneFirstPredictionSubtitle => 'Teit ensimmäisen ennusteesi.';

  @override
  String get milestoneFirstWinTitle => 'Ensimmäinen voittava ennuste';

  @override
  String get milestoneFirstWinSubtitle =>
      'Ensimmäinen ennusteesi tuotti voiton.';

  @override
  String get accountYourCode => 'Koodisi';

  @override
  String get revealYourRecoveryPhrase => 'Näytä palautuslausekkeesi';

  @override
  String get recoveryPhraseTitle => 'Palautuslauseke';

  @override
  String get writeTheseDown => 'Kirjoita nämä ylös';

  @override
  String wordsInOrderWarning(int count) {
    return '$count sanaa järjestyksessä. Kuka tahansa, jolla ne ovat, hallitsee lompakkoasi.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Olen kirjoittanut palautuslausekkeeni ylös.';

  @override
  String get selectWallet => 'Valitse lompakko';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Palautuslauseketta ei voitu ladata.';

  @override
  String get settingsSupportAndFeedback => 'Tuki ja palaute';

  @override
  String get settingsRateTheApp => 'Arvioi sovellus';

  @override
  String get settingsLeaveAReview => 'Jätä arvio';

  @override
  String get getHelpFromKuteTeam => 'Saat apua Kute-tiimiltä';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Avaa Face ID:llä tai Touch ID:llä';

  @override
  String get settingsShareUsageAnalytics => 'Jaa käyttöanalytiikkaa';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Auta parantamaan Kutea tiedoilla siitä, miten käytät sovellusta';

  @override
  String get settingsPickLightOrDarkBelow => 'Valitse alta vaalea tai tumma';

  @override
  String get settingsReferralProgram => 'Suositteluohjelma';

  @override
  String get hubReferrals => 'Suosittelut';

  @override
  String get hubReferralsSubtitle => 'Kutsu ystäviä';

  @override
  String get hubSupportSubtitle => 'Pyydä apua';

  @override
  String get hubSettingsSubtitle => 'Turvallisuus ja muuta';

  @override
  String get settingsEarnAShareOfFees =>
      'Ansaitse osuus siitä, mitä Kute tienaa ystävistäsi';

  @override
  String get settingsExportTransactions => 'Vie tapahtumat';

  @override
  String get settingsGeneratingReport => 'Luodaan raporttia';

  @override
  String get settingsDone => 'Valmis';

  @override
  String get autoLock => 'Automaattinen lukitus';

  @override
  String get autoLockImmediately => 'Heti';

  @override
  String get autoLockAfterOneMinute => '1 minuutin kuluttua';

  @override
  String get autoLockAfterFiveMinutes => '5 minuutin kuluttua';

  @override
  String get changePinEnterCurrent => 'Anna nykyinen PIN';

  @override
  String get changePinCreateNew => 'Luo 6-numeroinen PIN';

  @override
  String get changePinConfirmNew => 'Vahvista 6-numeroinen PIN';

  @override
  String get settingsCustomElectrumNode => 'Mukautettu Bitcoin-palvelin';

  @override
  String get maximumClaimFee => 'Lunastuksen enimmäismaksu';

  @override
  String get maximumClaimFeeExplanation =>
      'Aseta, paljonko tämä lunastus saa enintään maksaa satseina. Tämä on maksuraja, ei vahvistusnopeus. Jos vaadittu maksu on suurempi, lunastus pysähtyy.';

  @override
  String get depositActionWalletChanged =>
      'Lompakko vaihtui. Avaa talletus uudelleen jatkaaksesi.';

  @override
  String get depositActionBusy =>
      'Tällä talletuksella on jo toiminto käynnissä.';

  @override
  String get depositActionWalletUnavailable =>
      'Lompakko ei ole valmis. Avaa sovellus, odota hetki ja yritä uudelleen.';

  @override
  String get depositActionInvalidDeposit =>
      'Talletusta ei voitu lukea. Päivitä ja yritä uudelleen.';

  @override
  String get depositActionImmature =>
      'Tämä talletus odottaa vielä vahvistuksia.';

  @override
  String get depositActionRefundInProgress =>
      'Tällä talletuksella on jo palautus käynnissä.';

  @override
  String get depositActionInvalidFee =>
      'Lunastuksen enimmäismaksun on oltava yli nollan ja pienempi kuin talletus.';

  @override
  String get depositAlreadyReceived =>
      'Tämä talletus on jo vastaanotettu. Saldoasi päivitetään.';

  @override
  String get depositNoLongerPending =>
      'Tämä talletus ei enää odota. Sen tilaa päivitetään.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Ehdotettu viimeisimmän $sats sats hinnan perusteella, plus hieman varaa.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Viimeisin lunastushinta oli $sats sats, mikä kuluttaisi koko talletuksen. Voit odottaa pienempiä maksuja tai palauttaa sen.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Lunastuksesi on ehkä lähetetty. Tarkistetaan talletuksen tilaa.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin lähetetty';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Vastaanottaja: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Lompakko varmuuskopioitu';

  @override
  String get confirmationPinUpdated => 'PIN päivitetty';

  @override
  String get confirmationWalletRecovered => 'Lompakko palautettu';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Lähetetty lompakkoon $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Siirretty kohteeseen $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Vaihdettu kohteeseen $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Toimeksianto toteutui';

  @override
  String get confirmationWinningsClaimed => 'Voitot lunastettu';

  @override
  String get guardQuoteRejected =>
      'Emme voineet vahvistaa tätä siirtoa, joten mitään ei lähetetty. Yritä uudelleen.';

  @override
  String get guardAmountTooSmall =>
      'Tästä siirrosta menisi liikaa maksuihin, joten mitään ei lähetetty. Kokeile suurempaa summaa.';

  @override
  String get guardQuoteExpired =>
      'Tämä hinta vanhentui. Tarkista päivitetty summa ja vahvista uudelleen.';

  @override
  String get guardDepositTermsRejected =>
      'Sijoita-talletukset eivät ole nyt käytettävissä. Mitään ei lähetetty.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Nosto-osoitetta ei voitu vahvistaa, joten mitään ei nostettu.';

  @override
  String get investingAccountNotReady =>
      'Sijoita-tilisi ei ole vielä valmis. Avaa Sijoita kerran ja yritä sitten uudelleen.';

  @override
  String get invalidRecipientNothingSent =>
      'Virheellinen vastaanottajan osoite. Mitään ei lähetetty.';

  @override
  String get walletSessionUnavailable =>
      'Emme voineet vahvistaa lompakkoasi juuri nyt, joten mitään ei lähetetty. Yritä hetken päästä uudelleen.';

  @override
  String get ledgerErrorLocked =>
      'Ledgerisi on lukittu. Avaa se ja yritä uudelleen.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Avaa $app-sovellus Ledgerilläsi ja yritä uudelleen.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Asenna $app-sovellus Ledgeriisi Ledger Liven avulla.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Päivitä Ledgerisi $app-sovellus Ledger Liven avulla.';
  }

  @override
  String get ledgerErrorRejected =>
      'Hylkäsit pyynnön Ledgerilläsi. Mitään ei lähetetty.';

  @override
  String get ledgerErrorDataRejected =>
      'Ledgerisi hylkäsi nämä tiedot. Tarkista lompakon osoitetyyppi tai Ledgerin sovellusasetukset.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Tämä pyyntö on liian suuri Ledgerillesi.';

  @override
  String get ledgerErrorDisconnected =>
      'Ledgerisi yhteys katkesi ennen hyväksyntää. Mitään ei lähetetty.';

  @override
  String get ledgerErrorWrongDevice => 'Tämä Ledger ei vastaa tätä tiliä.';

  @override
  String get ledgerErrorWrongSigner =>
      'Ledgerisi allekirjoitus ei vastaa tätä tiliä. Mitään ei lähetetty.';

  @override
  String get ledgerErrorTimeout =>
      'Ledgerisi ei vastannut ajoissa. Yritä uudelleen.';

  @override
  String get ledgerErrorBusy =>
      'Ledgerisi käsittelee vielä toista pyyntöä. Vie se ensin loppuun.';

  @override
  String get ledgerErrorPermission =>
      'Salli Kutelle Bluetooth-käyttö Asetuksissa yhdistääksesi Ledgerin.';

  @override
  String get ledgerErrorUnknown =>
      'Ledgerissäsi tapahtui virhe. Yritä uudelleen.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Ledgerissäsi tapahtui virhe (koodi $code). Yritä uudelleen.';
  }

  @override
  String get ledgerTransportLabel => 'Yhteystapa';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Varmista, että Ledgerin lukitus on avattu ja se on yhdistetty USB-kaapelilla.';

  @override
  String get ledgerVenueIconsLabel =>
      'Toimii Hyperliquidin ja Polymarketin kanssa';

  @override
  String get ledgerConnectTitle => 'Yhdistä Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Sijoita';

  @override
  String get ledgerTabInvestingSemantics => 'Sijoita, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Ennusteet';

  @override
  String get ledgerTabPredictionsSemantics => 'Ennusteet, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Käytä tätä Ledgeriä sijoittamiseen';

  @override
  String get ledgerPartialLoad => 'Joitakin saldoja ei voitu ladata';

  @override
  String get ledgerRetry => 'Yritä uudelleen';

  @override
  String get ledgerBalanceUnavailable => 'Ei saatavilla';

  @override
  String get ledgerInvestCta => 'Yhdistä Ledger sijoittaaksesi';

  @override
  String get ledgerSetupTurnOnCta => 'Ota sijoittaminen käyttöön';

  @override
  String get ledgerSetupTurnedOnTitle => 'Sijoittaminen otettu käyttöön';

  @override
  String get ledgerSetupBodyPlain =>
      'Ledgerisi voi myös säilyttää Sijoita- ja Ennusteet-tilisi. Vahvista se kerran laitteella. Sen jälkeen jokainen sijoitus ja ennuste vaatii hyväksyntäsi laitteella.';

  @override
  String get ledgerSetupStepCheck => 'Tarkista tämä Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Vahvista Ledgerillä';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Vahvista kerran Ledgerilläsi nähdäksesi Sijoita ja Ennusteet täällä. Jokainen toiminto vaatii silti hyväksyntäsi laitteella.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Ota ensin sijoittaminen käyttöön tälle Ledgerille.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Siirrä rahaa käteisen ja sijoitussaldosi välillä.';

  @override
  String get ledgerTransferToInvesting => 'Sijoitussaldoon';

  @override
  String get ledgerTransferToCash => 'Käteiseen';

  @override
  String get ledgerHlCash => 'Käteinen';

  @override
  String get ledgerHlInvestingBalance => 'Sijoitussaldo';

  @override
  String get ledgerActivityMergedShares => 'Yhdistetyt osuudet';

  @override
  String get ledgerActivitySplitShares => 'Jaetut osuudet';

  @override
  String get ledgerFeeFree => 'Ilmainen';

  @override
  String get ledgerFeeRelayerNote =>
      'Kuten välittäjä maksaa Polygon-verkon maksun. Tästä summasta ei vähennetä mitään.';

  @override
  String get ledgerHowThisWorks => 'Miten tämä toimii';

  @override
  String get ledgerFundIntroLine =>
      'Hyväksyt kahdesti Ledgerilläsi. Varat ovat käytettävissä, kun verkko vahvistaa, yleensä tunnin sisällä.';

  @override
  String get ledgerPmFundIntroLine =>
      'Hyväksyt nyt kahdesti Ledgerilläsi ja vielä kerran, kun bitcoinit saapuvat.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Vahvistat vastaanotto-osoitteen ja noston Ledgerilläsi. Bitcoinit saapuvat, kun verkko vahvistaa.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Vahvista vastaanottava Bitcoin-osoitteesi ja nosto Ledgerilläsi. Rahan siirtäminen pois sijoitussaldostasi voi vaatia yhden vahvistuksen lisää.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoinit saapuvat Ledgeriisi, kun verkko vahvistaa.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Rahat saapuvat käteisenä Sijoita-tilillesi. Niiden siirtäminen sijoitussaldoon on erillinen vaihe.';

  @override
  String get ledgerArrivesAfterNetwork => 'Saapuu, kun verkko vahvistaa.';

  @override
  String get ledgerSubmitPendingPlain => 'Lähetetty. Vahvistamme sitä vielä.';

  @override
  String get ledgerFundReviewProvider => 'Palveluntarjoaja';

  @override
  String get ledgerPmFundGasTitlePlain => 'Verkkomaksut on katettu';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute maksaa tämän vaiheen verkkomaksun. Muunnosmaksu näkyy hinnassa ennen kuin hyväksyt.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute maksaa tämän vaiheen verkkomaksun.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoinit saapuvat, kun verkko vahvistaa. Tämä voi kestää jopa tunnin.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Lähetetty. Saapuu, kun verkko vahvistaa.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger-koodi $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Lisäasetukset';

  @override
  String get ledgerActivityEmpty => 'Ei vielä toimintaa';

  @override
  String get ledgerSetupStepSave => 'Tallenna tili';

  @override
  String get ledgerSetupCompareAddress =>
      'Vertaa tätä osoitetta Ledgerin näytöllä olevaan. Hyväksy laitteella vain, jos ne täsmäävät.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin-tarkistukset ennen ja jälkeen varmistavat, että sama Ledger ja salalause hallitsevat molempia tilejä.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Positiot';

  @override
  String get ledgerInvestingEmpty => 'Ei vielä sijoituksia';

  @override
  String get ledgerSideBuy => 'Osta';

  @override
  String get ledgerSideSell => 'Myy';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size hintaan $price';
  }

  @override
  String get ledgerClaimCta => 'Yhdistä Ledger lunastaaksesi';

  @override
  String get ledgerSellCta => 'Yhdistä Ledger myydäksesi';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Kute ei vielä tue tätä Ennusteet-tiliä. Näet sen täällä, mutta et voi tehdä sillä mitään.';

  @override
  String get ledgerPmClaimable => 'Valmis lunastettavaksi';

  @override
  String get polyAwaitingResult => 'Päättynyt · Tulos muutaman minuutin päästä';

  @override
  String get polyAwaitingWon => 'Voitit';

  @override
  String get polyAwaitingLost => 'Päättynyt · Hävisi';

  @override
  String get polyAwaitingResultSoon => 'Päättynyt · Odottaa tulosta';

  @override
  String get polyAwaitingWonSoon => 'Voitit';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Päättynyt · Tulos noin $minutes min päästä';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Päättynyt · Tulos noin $hours h päästä';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Päättynyt · Tulos alle minuutin päästä';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Voitit · Lunastettavissa noin $minutes min päästä';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Voitit · Lunastettavissa noin $hours h päästä';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Voitit · Lunastettavissa alle minuutin päästä';

  @override
  String get ledgerSetupTitle => 'Sijoita Ledgerilläsi';

  @override
  String get ledgerSetupTryAgainCta => 'Yritä uudelleen';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Pidä vain Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Yhdistetään Ledgeriisi';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Avaa Bitcoin-sovellus Ledgerilläsi';

  @override
  String get ledgerSetupStepCheckingAccount => 'Tarkistetaan tiliä';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Avaa Ethereum-sovellus Ledgerilläsi';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Tarkista osoite Ledgerilläsi ja hyväksy';

  @override
  String get ledgerSetupStepSaving => 'Tallennetaan';

  @override
  String get ledgerAppAuthReason =>
      'Vahvista henkilöllisyytesi hyväksyäksesi Ledgerillä';

  @override
  String get ledgerApprovalConnectTitle => 'Yhdistä Ledgerisi';

  @override
  String get ledgerApprovalConnectBody =>
      'Valitse, miten Ledgerisi yhdistyy tähän puhelimeen.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kaapeli';

  @override
  String get ledgerApprovalScanningTitle => 'Etsitään Ledgeriäsi';

  @override
  String get ledgerApprovalScanningBody =>
      'Käynnistä Ledger, avaa sen lukitus ja pidä se lähellä puhelinta.';

  @override
  String get ledgerApprovalNoDevices => 'Ledgeriä ei vielä löytynyt';

  @override
  String get ledgerApprovalScanAgain => 'Etsi uudelleen';

  @override
  String get ledgerApprovalConnectingTitle => 'Yhdistetään';

  @override
  String get ledgerApprovalConnectingBody =>
      'Pidä Ledgerin lukitus avattuna ja laite lähellä.';

  @override
  String get ledgerUnlockStep => 'Avaa Ledgerin lukitus';

  @override
  String get ledgerUnlockStepBody =>
      'Anna PIN Ledgerillä ja napauta sitten Yritä uudelleen.';

  @override
  String get ledgerOpenAppStep => 'Avaa Ethereum-sovellus Ledgerilläsi';

  @override
  String get ledgerOpenAppStepBody =>
      'Vahvista Ledgerillä, jos se pyytää avaamaan sovelluksen.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Avaa Ethereum-sovellus Ledgerilläsi ja napauta sitten Yritä uudelleen.';

  @override
  String get ledgerInstallAppStep =>
      'Asenna Ethereum-sovellus Ledgeriisi Ledger Liven avulla';

  @override
  String get ledgerUpdateAppStep =>
      'Päivitä Ledgerisi Ethereum-sovellus Ledger Liven avulla';

  @override
  String get ledgerAppStoreRetryBody =>
      'Kun se on valmis, napauta Yritä uudelleen.';

  @override
  String get ledgerCheckingAccountStep => 'Tarkistetaan tiliä';

  @override
  String get ledgerCheckingAccountBody =>
      'Varmistetaan, että tämä Ledger vastaa tätä tiliä.';

  @override
  String get ledgerReviewTitle => 'Tarkista';

  @override
  String get ledgerReviewBody =>
      'Tarkista tiedot. Mitään ei tapahdu ennen kuin hyväksyt Ledgerilläsi.';

  @override
  String get ledgerReadableNote =>
      'Ledgerisi näyttää nämä tiedot. Tarkista, että ne täsmäävät, ennen kuin hyväksyt.';

  @override
  String get ledgerOpaqueNote =>
      'Ledgerisi näyttää koodin, ei tietoja. Tarkista tiedot täältä ennen kuin hyväksyt.';

  @override
  String get ledgerApproveStep => 'Hyväksy Ledgerillä';

  @override
  String get ledgerApproveStepBody =>
      'Tarkista pyyntö Ledgerilläsi ja hyväksy se siellä.';

  @override
  String get ledgerSubmittingStep => 'Lähetetään';

  @override
  String get ledgerSubmittingBody =>
      'Ledgerisi hyväksyi. Lähetetään pyyntöä nyt.';

  @override
  String get ledgerPendingStatus => 'Lähetetty. Odotetaan vahvistusta.';

  @override
  String get ledgerPendingBody =>
      'Voit sulkea tämän. Tarkistamme jatkuvasti, emmekä koskaan lähetä sitä kahdesti.';

  @override
  String get ledgerCheckStatus => 'Tarkista tila';

  @override
  String get ledgerApprovalFailedTitle => 'Ei valmis';

  @override
  String get ledgerApproveAgain => 'Hyväksy uudelleen';

  @override
  String get ledgerApprovalClose => 'Sulje';

  @override
  String get ledgerRejectedAfterSignature =>
      'Hylkäsit pyynnön Ledgerilläsi. Tarkista toimintasi ennen kuin yrität uudelleen.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Ledgerisi yhteys katkesi hyväksynnän jälkeen. Tarkista toimintasi ennen kuin yrität uudelleen.';

  @override
  String get ledgerErrorCheckActivity =>
      'Jokin meni pieleen Ledgerin hyväksynnän jälkeen. Tarkista toimintasi ennen kuin yrität uudelleen.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Vahvista henkilöllisyytesi jatkaaksesi.';

  @override
  String get ledgerErrorActionBlocked =>
      'Tämä toiminto ei ole vielä käytettävissä Ledger-tileille.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Sijoittaminen on rajoitettu alueella, jossa internetyhteytesi näyttää olevan. Jos et ole siellä, tarkista VPN-asetuksesi.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Sijoita ei ole tilapäisesti käytettävissä. Yritä myöhemmin uudelleen.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Kute ei vielä tue tätä Ennusteet-tiliä.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Tiedot muuttuivat. Tarkista ne uudelleen ennen hyväksymistä.';

  @override
  String get ledgerErrorNonceRejected =>
      'Pyyntö vanhentui ennen hyväksymistä. Hyväksy uudelleen yrittääksesi uudestaan.';

  @override
  String get ledgerErrorVenueRejected =>
      'Pyyntöä ei hyväksytty. Tilillesi ei tapahtunut muutoksia.';

  @override
  String get ledgerPriceUnavailable => 'Hinta ei saatavilla';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Käytettävissä: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Toiminto';

  @override
  String get ledgerSummaryAmount => 'Summa';

  @override
  String get ledgerSummaryMarket => 'Markkina';

  @override
  String get ledgerSummaryOutcome => 'Vaihtoehto';

  @override
  String get ledgerSummaryShares => 'Osuudet';

  @override
  String get ledgerSummaryMinProceeds => 'Saat vähintään';

  @override
  String get ledgerSummaryDestination => 'Kohde';

  @override
  String get ledgerSummaryFrom => 'Mistä';

  @override
  String get ledgerSummaryTo => 'Mihin';

  @override
  String get ledgerSummarySide => 'Suunta';

  @override
  String get ledgerSummarySize => 'Koko';

  @override
  String get ledgerSummaryLeverage => 'Vipu';

  @override
  String get ledgerSummaryPriceType => 'Hinta';

  @override
  String get ledgerSummaryLimitPrice => 'Huonoin hinta';

  @override
  String get ledgerSummaryFeeRate => 'Maksuprosentti';

  @override
  String get ledgerSummaryBuilder => 'Maksun saaja';

  @override
  String get ledgerSellSlippageNote =>
      'Myy heti parhaaseen saatavilla olevaan hintaan, enintään 5 % alle nykyisen ostotarjouksen.';

  @override
  String get ledgerSellTooSmall => 'Tämä summa on liian pieni myytäväksi.';

  @override
  String get ledgerSold => 'Myyty';

  @override
  String get ledgerClaimTitle => 'Lunasta voitot';

  @override
  String get ledgerClaimSubtitle =>
      'Jokainen lunastus hyväksytään Ledgerilläsi.';

  @override
  String get ledgerClaimOneAtATime =>
      'Lunastukset hyväksytään markkina kerrallaan.';

  @override
  String get ledgerClaimNotReady =>
      'Tämä tulos ei ole vielä lopullinen. Yritä myöhemmin uudelleen.';

  @override
  String get ledgerClaimRowSubmitted => 'Lähetetty';

  @override
  String get ledgerClaimRowPending => 'Odottaa';

  @override
  String get ledgerClaimSubmitted =>
      'Lunastus lähetetty. Varat saapuvat, kun verkko vahvistaa.';

  @override
  String get ledgerWithdrawTitle => 'Nosta Bitcoiniin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Lähettää Ennusteiden käteisesi Ledgerisi Bitcoin-tilille.';

  @override
  String get ledgerWithdrawDestination => 'Ledgerisi Bitcoin-tili';

  @override
  String get ledgerWithdrawCta => 'Yhdistä Ledger nostaaksesi';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Tee ensin nämä varat nostettaviksi. Tämä on erillinen hyväksyntä Ledgerilläsi.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Tee varat nostettaviksi';

  @override
  String get ledgerWithdrawNotEnough =>
      'Tällä tilillä ei ole tarpeeksi käteistä tähän summaan.';

  @override
  String get ledgerUnwrapSummary => 'Tee varat nostettaviksi';

  @override
  String get ledgerUnwrapDone => 'Varat ovat valmiita nostettaviksi';

  @override
  String get ledgerTransferTitle => 'Siirrä varoja';

  @override
  String get ledgerMoveCta => 'Yhdistä Ledger siirtääksesi';

  @override
  String get ledgerTransferDone => 'Varat siirretty';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Sijoittaminen Ledgerillä ei ole vielä käytettävissä. Ledgerisi näyttäisi koodin tietojen sijaan, joten pidämme tämän toistaiseksi pois päältä.';

  @override
  String get depositToTrade => 'Talleta sijoittaaksesi';

  @override
  String get depositToPredict => 'Talleta ennustaaksesi';

  @override
  String slipDepositIncoming(String amount) {
    return 'Talletus tulossa · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Rahasi ovat matkalla. Painike aktivoituu, kun ne saapuvat.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Toista toimeksiantoasi asetetaan vielä. Voit asettaa tämän, kun se on valmis.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Toista ennustettasi asetetaan vielä. Voit tehdä tämän, kun se on valmis.';

  @override
  String get slipDepositAddMore => 'Lisää vielä';

  @override
  String get slipDepositFailedNote =>
      'Talletuksesi ei mennyt läpi. Voit tallettaa uudelleen.';

  @override
  String get ledgerOrderStepsNote =>
      'Ledgerisi voi pyytää enintään kolme hyväksyntää: kertaluonteisen maksuhyväksynnän, vivun ja toimeksiannon.';

  @override
  String get ledgerOrderMarketPrice => 'Markkina';

  @override
  String get ledgerOrderTooSmall =>
      'Summa on alle toimeksiannon vähimmäiskoon.';

  @override
  String get ledgerOrderFilled => 'Toteutunut';

  @override
  String get ledgerOrderPlaced => 'Toimeksianto tehty';

  @override
  String get ledgerOrderCancelled => 'Toimeksianto peruttu';

  @override
  String get ledgerCancelOrderSummary => 'Peruuta toimeksianto';

  @override
  String get ledgerCancelOrderCta => 'Yhdistä Ledger peruuttaaksesi';

  @override
  String get ledgerVerifyAddressTitle => 'Tarkista osoite Ledgerilläsi';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Bitcoinisi menevät tähän osoitteeseen tilillä $name. Hyväksy Ledgerilläsi vain, jos se näyttää saman osoitteen.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Toimitusosoite';

  @override
  String get ledgerVerifyAddressButton => 'Vahvista Ledgerillä';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Tarkista Ledgerisi. Hyväksy vain, jos osoite täsmää.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Ledgerisi osoite ei täsmää. Mitään ei ostettu.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Tämä Ledger-tili ei voi näyttää osoitettaan. Mitään ei ostettu.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Vahvista osoite Ledgerilläsi ostaaksesi Cash Appilla.';

  @override
  String get routeUnavailableNothingSent =>
      'Tämä siirto ei ole nyt käytettävissä. Mitään ei lähetetty.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Tämän siirron vähimmäismäärä on $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Tämän siirron enimmäismäärä on $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Summa on alle tämän siirron vähimmäismäärän.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Summa ylittää tämän siirron enimmäismäärän.';

  @override
  String get routeAmountLiquidity =>
      'Summa on suurempi kuin reitti voi nyt ottaa vastaan. Kokeile pienempää summaa.';

  @override
  String get settlementExpiredNothingSent =>
      'Hinta vanhentui ennen kuin mitään lähetettiin. Tililtäsi ei lähtenyt mitään.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Hinta vanhentui, kun hyväksyit Ledgerilläsi. Mitään ei lähetetty. Tarkista uusi hinta ja hyväksy uudelleen.';

  @override
  String get settlementRegistering => 'Lähetetty. Rekisteröidään siirtoasi.';

  @override
  String get settlementFundingUnknownBody =>
      'Emme voineet vahvistaa, lähtikö siirtosi. Tarkistamme asiaa emmekä lähetä sitä uudelleen.';

  @override
  String get withdrawalStillSettlingBody =>
      'Nostosi lähetettiin ja sitä selvitetään vielä. Seuraamme sitä emmekä lähetä sitä uudelleen.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Aiempaa nostoa selvitetään vielä, joten mitään uutta ei lähetetty. Yritä uudelleen, kun se on valmis.';

  @override
  String get settlementBlockedPending =>
      'Aiempaa siirtoa tällä reitillä tarkistetaan vielä. Yritä uudelleen, kun se on ratkaistu.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Hinta muuttui ennen kuin mitään lähetettiin. Tililtäsi ei lähtenyt mitään. Vahvista uudelleen jatkaaksesi.';

  @override
  String get ledgerFundInvestingTitle => 'Lisää Bitcoinia Sijoita-tilille';

  @override
  String get ledgerFundInvestingSubtitle => 'Ledgeristäsi';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledgerisi pyytää vahvistusta $count kertaa: ensin palautusosoite, sitten Bitcoin-tapahtuma.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Varoja ei voi käyttää ennen kuin Bitcoin-verkko vahvistaa tapahtuman. Tämä voi kestää tunnin tai kauemmin.';

  @override
  String get ledgerFundAmountLabel => 'Lähetettävä summa';

  @override
  String get ledgerFundConnectCta => 'Yhdistä Ledger sijoittaaksesi';

  @override
  String get ledgerFundApproveCta => 'Hyväksy Ledgerillä';

  @override
  String get ledgerFundStepConnect =>
      'Yhdistä Ledgerisi ja avaa Bitcoin-sovellus';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Tarkista palautusosoite Ledgerilläsi ja hyväksy se';

  @override
  String get ledgerFundStepQuote => 'Haetaan hintaa';

  @override
  String get ledgerFundStepPrepare => 'Valmistellaan tapahtumaa';

  @override
  String get ledgerFundStepSign =>
      'Tarkista summa ja osoite Ledgerilläsi ja hyväksy';

  @override
  String get ledgerFundStepBroadcast => 'Lähetetään Bitcoin-verkkoon';

  @override
  String get ledgerFundReviewRefund => 'Palautusosoite';

  @override
  String get ledgerFundReviewExpires => 'Hinta voimassa';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Tarkista, että Ledgerisi osoite ja summa vastaavat tätä näyttöä, ennen kuin hyväksyt.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin lähetetty';

  @override
  String get ledgerFundSentDetail => 'Odotetaan vahvistuksia.';

  @override
  String get ledgerFundInvalidAmount => 'Anna kelvollinen summa.';

  @override
  String get ledgerFundGenericError =>
      'Jokin meni pieleen. Mitään ei lähetetty. Yritä uudelleen.';

  @override
  String get ledgerFundQuoteFailed =>
      'Emme saaneet hintaa. Mitään ei lähetetty. Yritä uudelleen.';

  @override
  String get ledgerFundBuildFailed =>
      'Emme voineet valmistella tätä tapahtumaa. Mitään ei lähetetty.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Allekirjoitettu tapahtuma ei vastaa tarkistamaasi. Mitään ei lähetetty.';

  @override
  String get ledgerFundAddressMismatch =>
      'Ledgerisi osoite ei vastaa tätä tiliä. Mitään ei lähetetty.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Tuo tämä Ledger uudelleen ennen kuin siirrät sillä varoja.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Tämä siirto ei ole nyt käytettävissä. Mitään ei lähetetty.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Emme voineet vahvistaa, lähetettiinkö tämä. Tarkista Ledger-tilisi ennen kuin yrität uudelleen.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Nosta Ledgerin Bitcoin-tilille';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Nostot Ledgeriisi eivät ole vielä käytettävissä.';

  @override
  String get ledgerWithdrawAmountLabel => 'Nostettava summa';

  @override
  String get ledgerWithdrawBalanceUnavailable => 'Saldoasi ei voitu ladata.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Tämä on enemmän kuin sinulla on käytettävissä.';

  @override
  String get ledgerWithdrawConnectCta => 'Yhdistä Ledger nostaaksesi';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Tarkista vastaanotto-osoite Ledgerilläsi ja hyväksy se';

  @override
  String get ledgerWithdrawStepSend => 'Hyväksy siirto Ledgerilläsi';

  @override
  String get ledgerWithdrawReviewSend => 'Nostat';

  @override
  String get ledgerWithdrawReviewReceive => 'Saat noin';

  @override
  String get ledgerWithdrawReviewTo => 'Ledgeriisi';

  @override
  String get ledgerWithdrawSentMessage => 'Nosto lähetetty';

  @override
  String get ledgerPmFundExplainerTitle => 'Lisää bitcoinia Ennusteisiin';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Ennen kuin aloitat, näin tämä toimii Ledgerisi kanssa.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hyväksyntää Ledgerilläsi',
      one: '1 hyväksyntä Ledgerilläsi',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Ensin hyväksyt bitcoin-tapahtuman. Kun se saapuu, hyväksyt vielä kerran, jotta varat tulevat käytettäviksi.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin tarvitsee vahvistuksia';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Bitcoinisi saapuvat, kun verkko vahvistaa ne. Tämä kestää yleensä 10–60 minuuttia.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Varat eivät ole heti käytettävissä';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Varoja ei voi käyttää ennusteisiin ennen kuin teet ne käytettäviksi Ledgerilläsi.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Luo Ennusteet-tilini';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Tällä Ledgerillä ei ole vielä Ennusteet-tiliä. Kute luo Ledgeriisi linkitetyn tilin. Hyväksyntää tai maksua ei tarvita.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Valitse yllä oleva ruutu jatkaaksesi.';

  @override
  String get ledgerPmExplainerContinue => 'Jatka';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Nosta Ledgeriisi';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Käytettävissä oleva käteisesi muunnetaan bitcoiniksi ja lähetetään Ledger-osoitteeseen, jonka vahvistat laitteella.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Nostot Ledgeriisi eivät ole vielä käytettävissä.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Avoimet ennusteet pysyvät paikallaan';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Vain käytettävissä olevan käteisen voi nostaa. Myy tai lunasta ennuste ensin, jotta se sisältyy nostoon.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sinulla on $count avointa ennustetta. Niitä ei voi nostaa. Myy tai lunasta ne ensin.',
      one:
          'Sinulla on 1 avoin ennuste. Sitä ei voi nostaa. Myy tai lunasta se ensin.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hyväksyntää Ledgerilläsi',
      one: '1 hyväksyntä Ledgerilläsi',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Jos osa käteisestäsi on käytössä ennusteissa, hyväksyt ensin sen vapauttamisen. Sitten hyväksyt siirron.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Ledgerisi näyttää koodin';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Saapuu vahvistusten jälkeen';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin lähetetty';

  @override
  String get ledgerPmFundSentDetail => 'Odotetaan vahvistuksia.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Muunnos lähetetty';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Varasi ovat käytettävissä, kun verkko vahvistaa.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Nosto lähetetty';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Saapuu, kun Orchestra ja verkko vahvistavat.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledgerisi pyytää nyt kaksi hyväksyntää: palautusosoitteen ja sitten bitcoin-tapahtuman. Kun bitcoinit saapuvat, hyväksyt vielä kerran, jotta varat tulevat käytettäviksi.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Varoja ei voi käyttää ennusteisiin ennen kuin bitcoinit on vahvistettu ja olet tehnyt ne käytettäviksi.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Ennusteet-tilisi luodaan ensin. Hyväksyntää tai maksua ei tarvita.';

  @override
  String get ledgerPmFundConnectCta => 'Yhdistä Ledger jatkaaksesi';

  @override
  String get ledgerPmFundStepPlan => 'Tarkistetaan Ennusteet-tiliäsi';

  @override
  String get ledgerPmFundStepQuote =>
      'Tarkista palautusosoite Ledgerilläsi ja hyväksy se. Sitten haemme hinnan.';

  @override
  String get ledgerPmFundReviewAccount => 'Ennusteet-tili';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Kun bitcoinit saapuvat, tee varat käytettäviksi Ennusteissa yhdellä Ledger-hyväksynnällä lisää.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Tämä Ennusteet-tili ei voi vastaanottaa varoja Ledgeristäsi. Mitään ei lähetetty.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Vahvista ensin Ennusteet-tilisi luominen. Mitään ei lähetetty.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Ennusteet-tiliäsi luodaan vielä. Yritä minuutin päästä uudelleen. Mitään ei lähetetty.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Osoite ei vastannut tätä Ledgeriä. Mitään ei lähetetty.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Emme voineet lukea Ennusteet-tiliäsi. Mitään ei lähetetty. Yritä uudelleen.';

  @override
  String get ledgerPmMakeAvailableCta => 'Tee varat käytettäviksi';

  @override
  String get ledgerPmMakeAvailableTitle => 'Tee varat käytettäviksi';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Käytä saapuneet varat ennusteisiin';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Osa varoista on saapunut, mutta niitä ei voi vielä käyttää ennusteisiin.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Bitcoinisi saapuivat Ennusteet-tilillesi. Yksi vaihe lisää muuntaa ne käteiseksi, jota ennusteet käyttävät.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledgerisi pyytää yhden hyväksynnän. Se näyttää koodin eikä tietoja, joten tarkista summa ensin täältä.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Käytettäväksi tehtävä summa';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Saapuneita varoja ei odota käytettäväksi tekemistä.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Tarkistamme vielä tätä muunnosta. Sinun ei tarvitse hyväksyä sitä uudelleen.';

  @override
  String get settlementOpenLedgerAccount => 'Avaa Ledger-tili';

  @override
  String get routePausedBody =>
      'Tämä toiminto on toistaiseksi keskeytetty. Saldoihisi ja odottaviin siirtoihin se ei vaikuta.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID ei ole nyt käytettävissä. Anna Kute-PIN jatkaaksesi.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Sormenjälkesi ei ole nyt käytettävissä. Anna Kute-PIN jatkaaksesi.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID muuttui tässä puhelimessa. Anna Kute-PIN jatkaaksesi.';

  @override
  String get stepUpDetailsChanged =>
      'Summa, hinta tai kohde muuttui vahvistuksesi jälkeen. Tarkista tiedot ja vahvista uudelleen.';

  @override
  String get stepUpReviewAgain => 'Tarkista uudelleen';

  @override
  String stepUpReasonSend(String amount) {
    return 'Vahvista lähetys $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Vahvista $amount ennuste';
  }

  @override
  String get stepUpReasonSell => 'Vahvista position myynti';

  @override
  String stepUpReasonOrder(String market) {
    return 'Vahvista toimeksianto: $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Vahvista talletus $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Vahvista nosto $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Näytä palautuslauseke';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Vaihda lompakkoon $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Poista tämä lompakko';

  @override
  String get stepUpReasonBiometrics => 'Muuta biometristä avausta';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Tätä lompakkoa ei ole varmuuskopioitu';

  @override
  String get removeWalletNotBackedUpBody =>
      'Jos poistat sen ilman 12 sanaasi, et saa sitä takaisin.';

  @override
  String get removeWalletBackUpFirst => 'Varmuuskopioi ensin';

  @override
  String get removeWalletAnyway => 'Poista silti';

  @override
  String get pendingIntentExpired =>
      'Jonossa ollut toimeksiantosi vanhentui. Vahvista se uudelleen tehdäksesi sen.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vahvista $count salkkutoimeksiantoasi',
      one: 'Vahvista salkkutoimeksiantosi',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Hyväksyntäsi vanhentui. Tee tämä toimeksianto uudelleen.';

  @override
  String get stepUpApprovalExpired =>
      'Hyväksyntäsi vanhentui. Vahvista uudelleen jatkaaksesi.';

  @override
  String get feeUiEstimatedFee => 'Arvioitu maksu';

  @override
  String get feeUiYouReceiveAtLeast => 'Saat vähintään';

  @override
  String get feeUiShownBeforeYouConfirm => 'Näytetään ennen vahvistusta';

  @override
  String get feeUiIncludedInTheAmountYouReceive => 'Sisältyy saamaasi summaan';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Arvio. Tarkat maksut näytetään ennen vahvistusta.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Vähennetään lähettämästäsi summasta.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kuten maksu ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Sisältää $discount ystäväalennuksesi.';
  }

  @override
  String get feeUiUnavailable => 'Ei saatavilla';

  @override
  String get feeUiEnterAnAmount => 'Anna summa';

  @override
  String get feeUiCalculating => 'Lasketaan…';

  @override
  String get feeUiUnavailableRetry => 'Ei saatavilla · Yritä uudelleen';

  @override
  String get feeUiTotalUnavailable => 'Kokonaissumma ei saatavilla';

  @override
  String get feeUiExchangeFeeEstimate => 'Vaihtomaksun arvio';

  @override
  String get feeUiKuteFee => 'Kuten maksu';

  @override
  String get feeUiPolymarketFee => 'Polymarketin maksu';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Arvioitu tuotto maksujen jälkeen';

  @override
  String get feeUiConversionFeeEstimate => 'Muunnosmaksun arvio';

  @override
  String get feeUiBridgeWithdrawalFee => 'Sillan nostomaksu';

  @override
  String get feeUiNetworkFee => 'Verkkomaksu';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin-verkkomaksu';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Näytetään Ledgerillä ennen allekirjoitusta';

  @override
  String get feeUiCoveredByRelayer => 'Välittäjä maksaa';

  @override
  String get feeUiPaidFee => 'Maksettu maksu';

  @override
  String get feeUiFeeRebate => 'Maksun hyvitys';

  @override
  String get feeUiPaidTradingFee => 'Maksettu toimeksiantomaksu';

  @override
  String get feeUiNotReportedInActivity => 'Ei ilmoitettu toiminnassa';

  @override
  String get feeUiProviderQuote => 'Palveluntarjoajan hinta';

  @override
  String get feeUiEntryHistoryUnavailable => 'Avaushistoria ei saatavilla';

  @override
  String get feeUiEntryCapitalUnavailable => 'Avauspääoma ei saatavilla';

  @override
  String get feeUiAvailableAfterSelling => 'Käytettävissä myynnin jälkeen';

  @override
  String get feeUiVsHoldingBitcoin => 'vs. Bitcoinin pitäminen';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Positio vs. Bitcoinin pitäminen';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Arvio · Bitcoinin päivähinnat · ennen maksuja';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Nykyinen positio · Bitcoinin avauspäivän hinnat · ennen maksuja';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Edellä Bitcoinin pitämistä.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Jäljessä Bitcoinin pitämisestä.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Sisältyy muunnokseen. Myös verkkomaksuja ja valuuttakurssin marginaalia voi tulla.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Jos toteutuu ottajana. Tarjoajan maksut voivat olla pienemmät.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Lopullinen maksu riippuu toteutushinnasta.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Toteutuneesta kaupan arvosta. Lopulliset maksut voivat vaihdella. Hyvityksiä ei vähennetä.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Markkinapaikan maksu vaihtelee markkinoittain. Kuten maksu näkyy alla.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Sisältää mahdollisen Kuten builder-maksun.';

  @override
  String get feeUiTransferFee => 'Siirtomaksu';

  @override
  String get feeUiNotQuotedByVenue => 'Markkinapaikka ei ilmoittanut';

  @override
  String get coinLabelHint => 'Anna tälle nimi';

  @override
  String get coinBlockHeight => 'Lohkokorkeus';

  @override
  String get coinsEmptyHint =>
      'Kolikot näkyvät täällä, kun lompakko on synkronoitu.';

  @override
  String get coinLabelsLocal =>
      'Nimikkeet pysyvät tällä laitteella. Palautuslauseke ei palauta niitä.';

  @override
  String get coinLabelInheritedHint =>
      'Jätä tyhjäksi käyttääksesi tapahtuman nimikettä.';

  @override
  String get coinLabelSaveFailed =>
      'Nimikettä ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get coinAddTransactionLabel => 'Nimeä tapahtuma';

  @override
  String get coinTransactionLabel => 'Tapahtuman nimike';

  @override
  String get coinDetails => 'Kolikon tiedot';

  @override
  String get coinAddLabel => 'Nimeä kolikko';

  @override
  String get coinLabel => 'Kolikon nimike';

  @override
  String get coinOutput => 'Tuloste';

  @override
  String get coinSelection => 'Kolikoiden valinta';

  @override
  String get coinSelectionAutomatic => 'Automaattinen';

  @override
  String get coinSelectionHelp =>
      'Valitse käytettävät kolikot. Jätä kaikki valitsematta, niin valinta tehdään automaattisesti.';

  @override
  String get coinSelectionInsufficient =>
      'Valittujen kolikoiden on katettava maksu ja verkkomaksu.';

  @override
  String get feeUiAddFundsToContinue => 'Lisää varoja jatkaaksesi';

  @override
  String get feeUiPriceUnavailable => 'Hinta ei saatavilla';

  @override
  String get feeUiEstimateUnavailable => 'Arvio ei saatavilla';

  @override
  String get feeUiVariesByMarket => 'Vaihtelee markkinoittain';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Saatavilla tilin käyttöönoton jälkeen';

  @override
  String get feeUiChooseALargerAmount => 'Valitse suurempi summa';

  @override
  String get feeUiShownInCashApp => 'Näytetään Cash Appissa';

  @override
  String get feeUiInsufficientBalance => 'Saldo ei riitä';

  @override
  String get feeUiUpdatingBalance => 'Päivitetään saldoa';

  @override
  String get feeUiBalanceUnavailable => 'Saldo ei saatavilla';

  @override
  String get walletImportedConfirmation => 'Lompakko tuotu';

  @override
  String get errorCopyGeneric => 'Jokin meni pieleen. Yritä uudelleen.';

  @override
  String get errorCopyOffline =>
      'Näytät olevan offline-tilassa. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get errorCopyTimeout => 'Se kesti liian kauan. Yritä uudelleen.';

  @override
  String get errorCopyLocked => 'Avaa ensin Kute ja yritä sitten uudelleen.';

  @override
  String get errorCopyBusy =>
      'Lompakkoasi synkronoidaan vielä. Yritä hetken päästä uudelleen.';

  @override
  String get errorCopyInsufficientFunds =>
      'Varat eivät riitä tähän summaan ja verkkomaksuun.';

  @override
  String get errorCopyInvalidInput =>
      'Tarkista syöttämäsi tiedot ja yritä uudelleen.';

  @override
  String get sendAmountUnitTitle => 'Summan yksikkö';

  @override
  String get sendAmountUnitSubtitle =>
      'Valitse yksikkö, jolla haluat kirjoittaa summan.';

  @override
  String get sendUnitSats => 'Bitcoin satseina';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Yhdysvaltain dollari';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brasilian real';

  @override
  String get currencyNameGbp => 'Englannin punta';

  @override
  String get currencyNameChf => 'Sveitsin frangi';

  @override
  String get chartToolTrendLine => 'Trendiviiva';

  @override
  String get chartToolLevel => 'Vaakataso';

  @override
  String get chartToolRay => 'Säde';

  @override
  String get chartToolRectangle => 'Suorakulmio';

  @override
  String get chartToolFibonacci => 'Fibonacci-retracement';

  @override
  String get chartToolText => 'Tekstimuistiinpano';

  @override
  String get chartToolHorizontalRay => 'Vaakasäde';

  @override
  String get chartToolVerticalLine => 'Pystyviiva';

  @override
  String get chartToolExtendedLine => 'Jatkettu viiva';

  @override
  String get chartToolParallelChannel => 'Rinnakkaiskanava';

  @override
  String get chartToolLongPosition => 'Long-positio';

  @override
  String get chartToolShortPosition => 'Short-positio';

  @override
  String get chartToolPriceRange => 'Hintaväli';

  @override
  String get chartToolDateRange => 'Aikaväli';

  @override
  String get chartToolDateAndPriceRange => 'Aika- ja hintaväli';

  @override
  String get chartToolsButton => 'Työkalut';

  @override
  String get chartStyleTitle => 'Kaavion tyyli';

  @override
  String get hlAdvancedChart => 'Laajennettu kaavio';

  @override
  String get optionAdvancedChartSub => 'Piirrokset ja indikaattorit';

  @override
  String get optionAboutMarketSub => 'Tilastot ja tilauskirja';

  @override
  String get optionAddMarginSub => 'Kauemmas likvidaatiosta';

  @override
  String get optionPositionDetailsSub => 'Koko, avaus ja rahoitus';

  @override
  String optionEndsOn(String date) {
    return 'Päättyy $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Päättyi $date';
  }

  @override
  String get optionHowItResolves => 'Miten se ratkaistaan';

  @override
  String get optionViewMarketSub => 'Kaavio ja todennäköisyydet';

  @override
  String get optionPredictionDetailsSub => 'Osuudet ja maksettu hinta';

  @override
  String get optionProtectSellSub => 'Myy omaan hintaasi';

  @override
  String get chartStyleCandles => 'Kynttilät';

  @override
  String get chartStyleHollow => 'Ontot kynttilät';

  @override
  String get chartStyleBars => 'Palkit';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Viiva';

  @override
  String get chartStyleArea => 'Alue';

  @override
  String get chartStyleBaseline => 'Perusviiva';

  @override
  String get chartToolGroupLines => 'Viivat';

  @override
  String get chartToolGroupShapes => 'Muodot';

  @override
  String get chartToolGroupPositions => 'Positiot';

  @override
  String get chartToolGroupMeasure => 'Mittaus';

  @override
  String get chartToolGroupNotes => 'Muistiinpanot';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Napauta kaaviota sijoittaaksesi: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Vedä kaaviossa piirtääksesi: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Säädä vetämällä kahvaa, siirrä vetämällä viivaa.';

  @override
  String get chartHintPickTool =>
      'Valitse työkalu tai napauta piirrosta muokataksesi sitä.';

  @override
  String get chartMoveOrderTitle => 'Siirrä toimeksiantoa';

  @override
  String get chartMoveOrderCta => 'Siirrä toimeksiantoa';

  @override
  String chartOrderMoved(String price) {
    return 'Toimeksianto siirretty hintaan $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Toimeksiantoa ei voitu siirtää. Se on yhä entisellä paikallaan.';

  @override
  String get chartUndo => 'Kumoa';

  @override
  String get chartRedo => 'Tee uudelleen';

  @override
  String get chartDelete => 'Poista piirros';

  @override
  String get chartMagnet => 'Kohdista kynttilöiden hintoihin';

  @override
  String get chartNoteHint => 'Lisää muistiinpano tähän kaavioon';

  @override
  String get chartEditNote => 'Muokkaa muistiinpanoa';

  @override
  String get chartNeutralColor => 'Neutraali väri';

  @override
  String get chartUpColor => 'Vihreä';

  @override
  String get chartDownColor => 'Punainen';

  @override
  String get chartHighlightColor => 'Meripihka';

  @override
  String get chartVolume => 'Volyymi';

  @override
  String get chartLogScale => 'Log-asteikko';

  @override
  String get chartVwapWindow => 'VWAP näytettyjen kynttilöiden ajalta';

  @override
  String get chartIndicators => 'Indikaattorit';

  @override
  String get chartInterval => 'Aikaväli';

  @override
  String get chartIntervalMinute => '1 minuutti';

  @override
  String get chartIntervalMinuteHint => 'Liikkeet reaaliajassa';

  @override
  String get chartIntervalFiveMinutes => '5 minuuttia';

  @override
  String get chartIntervalFiveMinutesHint => 'Päivän heilahtelut';

  @override
  String get chartIntervalFifteenMinutes => '15 minuuttia';

  @override
  String get chartIntervalFifteenMinutesHint => 'Viime päivä';

  @override
  String get chartIntervalHour => '1 tunti';

  @override
  String get chartIntervalHourHint => 'Viime päivät';

  @override
  String get chartIntervalFourHours => '4 tuntia';

  @override
  String get chartIntervalFourHoursHint => 'Viime viikot';

  @override
  String get chartIntervalDay => '1 päivä';

  @override
  String get chartIntervalDayHint => 'Viime kuukaudet';

  @override
  String get chartIntervalWeek => '1 viikko';

  @override
  String get chartIntervalWeekHint => 'Pitkällä aikavälillä';

  @override
  String get chartSelectTool => 'Valitse ja muokkaa piirroksia';

  @override
  String get chartStopDrawing => 'Lopeta piirtäminen';

  @override
  String get chartRemoveAllTitle => 'Poista kaikki piirrokset';

  @override
  String get chartRemoveAllBody =>
      'Kaikki tämän kaavion piirrokset poistetaan. Kumoa palauttaa ne, kun kaavio on vielä auki.';

  @override
  String get chartRemoveAllCta => 'Poista kaikki';

  @override
  String get portfolioPerformanceUnavailable => 'Tuotto ei saatavilla';

  @override
  String get portfolioStatRealized => 'Toteutuneet voitot';

  @override
  String get portfolioStatAmountPredicted => 'Summa ennusteissa';

  @override
  String get portfolioStatCount => 'Ennusteet';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares osuutta hintaan $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Tarkista ennuste';

  @override
  String get ledgerBetMaxSpend => 'Enimmäiskulutus';

  @override
  String get ledgerBetMinShares => 'Vähimmäisosuudet ennen maksuja';

  @override
  String get ledgerBetWorstPrice => 'Enimmäishinta';

  @override
  String get ledgerBetVerifyCash =>
      'Yhdistä Ledger vahvistaaksesi Ennusteiden saldon ja avoimet toimeksiannot.';

  @override
  String get ledgerBetCashUnavailable =>
      'Ennusteiden saldoa ja avoimia toimeksiantoja ei voitu vahvistaa. Yritä uudelleen.';

  @override
  String get ledgerBetInsufficientCash =>
      'Tämä ennuste ylittää käytettävissä olevan käteisesi. Talleta tai tee saapuneet varat ensin käytettäviksi.';

  @override
  String get ledgerBetPending =>
      'Aiempaa ennustetta vahvistetaan vielä. Tarkista sen tila ennen kuin teet uuden.';

  @override
  String get ledgerBetSubmitted => 'Ennuste lähetetty';

  @override
  String get ledgerBetDetailsChanged =>
      'Markkinan tai tilin tiedot muuttuivat. Tarkista ennuste uudelleen.';

  @override
  String get ledgerBetUnavailable =>
      'Tällä Ledger-tilillä ei voi vielä tehdä ennusteita.';

  @override
  String get ledgerBetCheckStatus => 'Tarkista ennusteen tila';

  @override
  String get chartPriceDelayed => 'Hinta viivästetty';

  @override
  String get chartMaxLeverage => 'Enimmäisvipu';

  @override
  String get chartInstrument => 'Instrumentti';

  @override
  String get chartYourInvestment => 'Sijoituksesi';

  @override
  String get chartBoughtAt => 'Ostohinta';

  @override
  String get chartSoldAt => 'Myyntihinta';

  @override
  String get chartManage => 'Hallitse';

  @override
  String get chartPositionSize => 'Position koko';

  @override
  String get chartLeverage => 'Vipu';

  @override
  String get chartLiquidationPrice => 'Likvidaatiohinta';

  @override
  String get chartYouHold => 'Omistat';

  @override
  String polyPosIfReaches(String side) {
    return 'Jos $side on';
  }

  @override
  String get polyPosWorthNow => 'Arvo nyt';

  @override
  String get polyPosWorthThen => 'Arvo silloin';

  @override
  String get polyPosNow => 'Nyt';

  @override
  String polyPosIfWins(String side) {
    return 'Jos $side voittaa';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Aseta myynti: $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'ostosta hintaan $price';
  }

  @override
  String get polyPosDragHint => 'Vedä neulaa ja näet, mitä se olisi arvoinen';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent hinnasta $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Keskihintasi $price';
  }

  @override
  String get chartNoData => 'Ei kaaviotietoja';

  @override
  String get ledgerBetPrepared =>
      'Käyttö sallittu. Tarkista ennusteesi jatkaaksesi.';

  @override
  String get moveAddPredictions => 'Lisää Ennusteisiin';

  @override
  String get moveAddInvesting => 'Lisää Sijoita-tilille';

  @override
  String get moveWithdrawPredictions => 'Nosta Ennusteista';

  @override
  String get moveWithdrawInvesting => 'Nosta Sijoita-tililtä';

  @override
  String get moveBuyBitcoin => 'Osta bitcoinia';

  @override
  String get dollarDeposit => 'Talletus Dollareihin';

  @override
  String get dollarWithdrawal => 'Dollarinosto';

  @override
  String get moveSellBitcoin => 'Myy bitcoinia';

  @override
  String get moveTransfer => 'Siirrä rahaa';

  @override
  String get moveVerb => 'Siirrä';

  @override
  String get moveToBitcoin => 'Siirrä Bitcoiniin';

  @override
  String get moveAdd => 'Lisää';

  @override
  String get moveWithdraw => 'Nosta';

  @override
  String get moveBuy => 'Osta';

  @override
  String get moveSell => 'Myy';

  @override
  String get moveFailure =>
      'Siirtoa ei voitu viedä loppuun. Tarkista sen tila ennen kuin yrität uudelleen.';

  @override
  String get moveInvestingBalance => 'Sijoita-saldosi';

  @override
  String moveAmountArrived(String amount) {
    return '$amount saapui Käyttötilillesi';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount lähetetty lompakkoon $name. Odotetaan vahvistusta.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa',
      one: '1 tapahtuma',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Salli käyttö ennusteisiin';

  @override
  String get ledgerSummaryContracts => 'Sallitut sopimukset';

  @override
  String get ledgerPmEnableShareTrading => 'Salli myynti ja voittojen lunastus';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-verkko';

  @override
  String get feeLightningNetwork => 'Lightning-maksu';

  @override
  String get feePredictions => 'Ennusteet';

  @override
  String get feeConversion => 'Valuuttamuunnos';

  @override
  String get feeApp => 'Sovellusmaksu';

  @override
  String get feeNoHistory => 'Ei maksuja tällä jaksolla';

  @override
  String get feeTotalPaid => 'Maksut yhteensä';

  @override
  String feeShareOfTotal(String share) {
    return '$share % kokonaismäärästä';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa',
      one: '1 tapahtuma',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Viimeiset $count minuuttia';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Alle vähimmäistoimeksiannon koon.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Vähimmäismäärä on $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Jokaisen toimeksiannon on oltava vähintään $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount otetaan Sijoita-saldostasi.';
  }

  @override
  String get investingThinMarket =>
      'Tällä markkinalla on nyt vähän likviditeettiä. Voit saada näytettyä huonomman hinnan.';

  @override
  String get investingFeeApprovalFailed =>
      'Maksun hyväksyntä jäi kesken. Yritä uudelleen.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Sijoita-maksuasetuksia ei voitu vahvistaa. Yritä uudelleen.';

  @override
  String get investingViewOrders => 'Näytä toimeksiannot';

  @override
  String get investingViewPositions => 'Näytä positiot';

  @override
  String get investingBought => 'Ostettu';

  @override
  String get investingSold => 'Myyty';

  @override
  String get investingBalanceUpdating => 'Saldosi päivittyy hetken kuluttua.';

  @override
  String get investingNoFillConfirmed => 'Toteutumista ei vahvistettu';

  @override
  String get investingPartiallyClosed => 'Osittain suljettu';

  @override
  String get investingPositionClosed => 'Positio suljettu';

  @override
  String get investingAmountClosed => 'Suljettu määrä';

  @override
  String get investingExitPrice => 'Sulkemishinta';

  @override
  String get investingProfitBeforeCosts =>
      'Voitto / tappio (ennen maksuja ja rahoitusta)';

  @override
  String get investingStillOpen => 'Yhä auki';

  @override
  String get investingOrderAccepted => 'Toimeksianto tehty';

  @override
  String get investingCloseOrderAccepted => 'Sulkemistoimeksianto tehty';

  @override
  String get investingOrderPendingFill =>
      'Toimeksiantosi hyväksyttiin. Se voi toteutua ajan myötä. Voit tarkistaa tai peruuttaa sen Sijoita-osiossa.';

  @override
  String get investingCurrentPrice => 'Nykyinen hinta';

  @override
  String get investingInsufficientBalance =>
      'Saldo ei riitä tähän toimeksiantoon.';

  @override
  String get investingTradeRejected =>
      'Markkinapaikka hylkäsi pyynnön. Tarkista toimeksiantosi ennen kuin yrität uudelleen.';

  @override
  String get investingSubmissionUnknown =>
      'Markkinapaikka ei ole vahvistanut tulosta. Tarkista toimeksiantosi ja saldosi ennen kuin yrität uudelleen.';

  @override
  String get betConfirmingWithVenue => 'Vahvistetaan Polymarketin kanssa…';

  @override
  String get investingConfirmingWithExchange =>
      'Vahvistetaan markkinapaikan kanssa…';

  @override
  String get investingOrderNotPlaced =>
      'Toimeksianto ei mennyt läpi. Mitään ei tehty.';

  @override
  String get investingApprovalExpired =>
      'Hyväksyntä vanhentui. Tarkista toimeksianto ja hyväksy se uudelleen.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute rajoittaa vivun alueellasi ${max}x:ään.';
  }

  @override
  String get investingMarginMode => 'Marginaalitila';

  @override
  String get investingCrossMargin => 'Yhteinen saldo';

  @override
  String get investingIsolatedMargin => 'Erillinen saldo';

  @override
  String get investingReturnOnInvestment => 'Sijoitetun pääoman tuotto';

  @override
  String get investingCollateral => 'Vakuus';

  @override
  String get investingFundingPaid => 'Maksettu rahoitus';

  @override
  String get investingFundingReceived => 'Saatu rahoitus';

  @override
  String get investingDepositsUnavailable =>
      'Sijoita-talletukset eivät ole tilapäisesti käytettävissä';

  @override
  String get investingWithdrawalsUnavailable =>
      'Sijoita-nostot eivät ole tilapäisesti käytettävissä';

  @override
  String get betReceiptCost => 'Hinta';

  @override
  String get betReceiptPayout => 'Maksu, jos voitat';

  @override
  String get betReceiptUpdating => 'Lopullisia summia päivitetään.';

  @override
  String get betViewPrediction => 'Näytä ennuste';

  @override
  String get betSaleProceeds => 'Tuotto ennen maksuja';

  @override
  String get betSaleReturn => 'Arvioitu voitto / tappio ennen maksuja';

  @override
  String get betAddFundsToPredict => 'Lisää varoja ennustaaksesi';

  @override
  String get betMarketNotReady =>
      'Tämä markkina ei ole vielä auki. Yritä hetken päästä uudelleen.';

  @override
  String get betSaleNoBuyers =>
      'Kukaan ei osta tätä vaihtoehtoa juuri nyt. Voit odottaa tai pitää osuutesi.';

  @override
  String get betSaleTooThin =>
      'Tällä hinnalla ei ole tarpeeksi ostajia. Kokeile pienempää määrää tai odota.';

  @override
  String get betSaleBalanceChanged =>
      'Käytettävissä olevat osuutesi muuttuivat. Päivitä positiosi ja tarkista uudelleen.';

  @override
  String get betMarketEndedReview =>
      'Tämä markkina on päättynyt. Päivitä positiosi nähdäksesi käytettävissä olevat toiminnot.';

  @override
  String get betApprovalRefresh =>
      'Hyväksyntääsi ei voitu vahvistaa. Tarkista toiminto uudelleen.';

  @override
  String get betActionNotCompleted =>
      'Tämä toiminto ei valmistunut. Tarkista saldosi ja toimintasi ennen kuin yrität uudelleen.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Osakkeet';

  @override
  String get investingCommodities => 'Hyödykkeet';

  @override
  String get investingIndices => 'Indeksit';

  @override
  String get investingPrelaunch => 'Ennakko';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Alhainen likviditeetti';

  @override
  String get investingStats => 'Tilastot';

  @override
  String investingAboutMarket(String name) {
    return 'Tietoja: $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Tämän pitäminen maksaa nykyisellä tasolla noin $amount päivässä.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Nykyisellä tasolla tälle positiolle maksetaan noin $amount päivässä, ja se voi muuttua kuluksi.';
  }

  @override
  String get investingCancelled => 'Toimeksianto peruttu';

  @override
  String get investingAllCancelled => 'Toimeksiannot peruttu';

  @override
  String get investingRecurringStopped => 'Toimeksianto pysäytetty';

  @override
  String get investingCancelUnconfirmed =>
      'Peruutusta ei ole vahvistettu. Tarkista avoimet toimeksiantosi ennen kuin yrität uudelleen.';

  @override
  String get investingOrderType => 'Toimeksiannon tyyppi';

  @override
  String get investingReference => 'Toimeksiannon viite';

  @override
  String get investingCloseRemainderNote =>
      'Saldosi päivittyy hetken kuluttua. Tarkista avoimista toimeksiannoista mahdollinen jäljellä oleva sulkemistoimeksianto.';

  @override
  String get betSalePending => 'Myynnin tila odottaa';

  @override
  String get betSalePendingDetail =>
      'Toteutumista ei ole vielä vahvistettu. Tarkista positiosi ja avoimet toimeksiannot ennen kuin yrität uudelleen.';

  @override
  String get betClaimUpdating =>
      'Lunastus vahvistettu. Hyvitettyä summaa päivitetään.';

  @override
  String get betClaimAdded => 'Lisätty Ennusteiden saldoosi.';

  @override
  String get investingCancellationIncomplete =>
      'Joitakin toimeksiantoja ei voitu tunnistaa. Mitään ei peruttu. Päivitä toimeksiantosi ja yritä uudelleen.';

  @override
  String get investingOrderCount => 'Toimeksiannot';

  @override
  String get investingCancellationDetails =>
      'Jo toteutuneet määrät jäävät tilillesi.';

  @override
  String get betPreviousOrderChecked =>
      'Edellinen toimeksianto tarkistettu. Tarkista toimeksiantosi ja saldosi ennen kuin jatkat.';

  @override
  String get walletPortfolioAction => 'Salkku';

  @override
  String get seeFullPortfolioAndActivity => 'Näytä koko salkku ja toiminta';

  @override
  String get walletActionsWalletChanged =>
      'Lompakko vaihtui. Avaa toimintovalikko uudelleen jatkaaksesi.';

  @override
  String get ledgerBuilderReviewEach =>
      'Tarkista jokainen ennuste Ledgerilläsi. Käyttöönotto tai epävarma lähetys keskeyttää salkun.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Yhdistä Ledgerisi vahvistaaksesi käytettävissä olevat varat.';

  @override
  String get builderRunPaused =>
      'Salkku keskeytetty. Tarkista yllä oleva tila ennen kuin jatkat.';

  @override
  String get builderRunReviewRemaining => 'Tarkista jäljellä olevat ennusteet';

  @override
  String get builderRunSummary => 'Salkun lähetykset';

  @override
  String get builderOrderStatusPending =>
      'Toimeksiannon tila odottaa. Tarkista sen tila ennen kuin jatkat.';

  @override
  String get investingTwapPending =>
      'Edellinen ajastettu toimeksiantosi saattaa jo olla käynnissä. Uudet ajastetut toimeksiannot on estetty, kunnes sen tila tiedetään. Tarkista Hyperliquid-tilisi ennen kuin jatkat.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Edellinen ajastettu toimeksianto hyväksyttiin. Uutta toimeksiantoa ei lähetetty. Tarkista tilisi ennen kuin teet uuden.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Edellistä ajastettua toimeksiantoa ei hyväksytty. Uutta toimeksiantoa ei lähetetty. Tarkista toimeksianto ennen kuin yrität uudelleen.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Edellisen ajastetun toimeksiannon aikaikkuna on päättynyt, eikä sen tulosta koskaan vahvistettu. Uutta toimeksiantoa ei lähetetty. Tarkista toteutumat Hyperliquid-tililtäsi ennen kuin teet uuden.';

  @override
  String get investingTotal => 'Sijoita yhteensä';

  @override
  String get predictionsTotal => 'Ennusteet yhteensä';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount avoimissa toimeksiannoissa';
  }

  @override
  String get portfolioTabOpen => 'Avoimet';

  @override
  String get portfolioTabOrders => 'Toimeksiannot';

  @override
  String get portfolioTabStatistics => 'Tilastot';

  @override
  String get portfolioBalanceDollars => 'Dollarit';

  @override
  String get portfolioRebalance => 'Tasapainota';

  @override
  String get portfolioRebalanceMoving => 'Siirretään USDB:hen…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Siirretään USDB:hen… kestää muutaman minuutin';

  @override
  String get portfolioRebalanceHeldOrders => 'Avoimien toimeksiantojen varaama';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Pidetään avoimien positioiden marginaalina';

  @override
  String get portfolioRebalanceBelowMinimum => 'Alle siirron vähimmäismäärän';

  @override
  String get portfolioRebalanceNotNow =>
      'Siirto ei onnistunut nyt. Yritä uudelleen napauttamalla Tasapainota.';

  @override
  String get sendMoreThanAvailable =>
      'Tämä on enemmän kuin sinulla on käytettävissä.';

  @override
  String get receiveRequestAmount => 'Pyydä summaa';

  @override
  String get sendRecentRecipients => 'Viimeisimmät';

  @override
  String get sendClipboardAddressFound =>
      'Leikepöydältä löytyi osoite. Käytetäänkö sitä?';

  @override
  String get useIt => 'Käytä';

  @override
  String get sendFailedTitle => 'Maksua ei lähetetty';

  @override
  String get scannerCameraAccessOff =>
      'Kameran käyttö on estetty. Salli se Asetuksissa.';

  @override
  String get openSettings => 'Avaa Asetukset';

  @override
  String get sendChooseAccountFirst =>
      'Valitse käytettävissä oleva tili ennen lähettämistä.';

  @override
  String get sendWaitForFee => 'Odota verkkomaksua ja tarkista sitten maksu.';

  @override
  String get sendFeeEstimateFailed => 'Verkkomaksua ei voitu arvioida.';

  @override
  String get lightningInvoiceMemo => 'Maksu Kute-käyttäjälle';

  @override
  String get sendEstimatedNetworkFee => 'Arvioitu verkkomaksu';

  @override
  String get searchInvestmentsHint => 'Hae sijoituksia';

  @override
  String get searchPredictionsHint => 'Hae ennusteita';

  @override
  String get assetDollars => 'Dollarit';

  @override
  String get moveSourceDollarsSubtitle => 'Maksa Dollarit-saldollasi';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Pidä $device lähellä ja lukitus avattuna.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Avaa Jaden lukitus';

  @override
  String get hwSignUnlockJadeBody => 'Anna PIN laitteella.';

  @override
  String get hwSignReadyTitle => 'Valmis lähetettäväksi';

  @override
  String get hwSignReadyBody =>
      'Laitteesi allekirjoitti sen. Lompakostasi ei lähde mitään ennen kuin lähetät.';

  @override
  String get hwSignSendingTitle => 'Lähetetään maksuasi';

  @override
  String get hwSignSendingBody =>
      'Tämä kestää muutaman sekunnin. Pidä sovellus auki.';

  @override
  String get usdSendTitle => 'Lähetä dollareita';

  @override
  String get usdSendPickCoin =>
      'Valitse, mitä vastaanottaja saa. Dollarisi muunnetaan matkalla.';

  @override
  String get usdSendAddressHint => 'Liitä vastaanottajan osoite';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Tämä ei ole $network-osoite.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Kohteita ladataan vielä. Yritä hetken päästä uudelleen.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Kohteita ei ole nyt saatavilla. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String usdSendMinimum(String amount) {
    return 'Pienin lähetettävä summa on $amount.';
  }

  @override
  String get usdSendNotEnough => 'Sinulla ei ole niin paljon dollareita.';

  @override
  String get usdSendFailed =>
      'Lähetys epäonnistui. Dollarisi eivät liikkuneet.';

  @override
  String get receiveOneOffTag => 'yksi maksu';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Vanhenee $time kuluttua';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Myöhäiset talletukset voivat saada eri hinnan.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Väärä kolikko tai verkko? Rahasi voivat kadota.';

  @override
  String get receiveOneOffNewAddress => 'Hae uusi osoite';

  @override
  String get usdFlowStepCoin => 'Valitse kolikko';

  @override
  String get usdSendAmountSubtitle => 'Kuinka monta dollaria lähetät?';

  @override
  String get usdReceiveTitle => 'Vastaanota dollareita';

  @override
  String get usdReceivePickCoin =>
      'Valitse, mitä sinulle lähetetään. Se saapuu dollareihisi.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Kolikoita ladataan vielä. Yritä hetken päästä uudelleen.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Kolikoita ei ole nyt saatavilla. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get usdReceiveShareStep => 'Jaa tämä';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Lähetä tähän osoitteeseen vain $asset verkossa $network.';
  }

  @override
  String get usdReceiveCreating => 'Osoitettasi luodaan.';

  @override
  String get receiveAlsoAccepts => 'Hyväksyy myös';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Kolikoita ladataan vielä. Yritä hetken päästä uudelleen.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Valitse, mitä sinulle lähetetään. Se saapuu bitcoinina.';

  @override
  String get receivePickNetwork => 'Mikä verkko?';

  @override
  String get betAdvancedSale => 'Edistynyt myynti';

  @override
  String get betSaleStatusChecked => 'Myynnin tila tarkistettu';

  @override
  String get betSaleStatusCheckedDetail =>
      'Tarkista positiosi ja avoimet toimeksiannot nähdäksesi, miten myynti toteutui.';

  @override
  String get betSoldConfirming => 'Myyty · vahvistetaan';

  @override
  String get betSaleNotMatched =>
      'Hinnallasi ei ollut enää ostajia, joten mitään ei myyty. Osuutesi ovat turvassa.';

  @override
  String get betSaleFailedOnChain =>
      'Myynti täsmättiin, mutta se ei mennyt läpi verkossa. Osuudet ovat yhä sinun.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Myyty $sold/$total osuutta hintaan $price. $remaining osuutta on yhä myynnissä hinnallasi.';
  }

  @override
  String get betSaleSettlingNote =>
      'Selvitetään verkossa. Saldosi päivittyy hetken kuluttua.';

  @override
  String get betPlacingPrediction => 'Tehdään ennustetta…';

  @override
  String get betMatchedConfirming => 'Täsmätty · vahvistetaan';

  @override
  String get betSettingUpWallet => 'Ennustelompakkoasi otetaan käyttöön…';

  @override
  String get betSetupSlow =>
      'Ennusteet-tiliäsi otetaan vielä käyttöön. Tämä voi kestää minuutin. Yritä pian uudelleen.';

  @override
  String get betSetupFailed =>
      'Ennusteet-tilisi käyttöönotto ei valmistunut. Rahasi ovat turvassa. Yritä uudelleen.';

  @override
  String get betVenueBalanceRefused =>
      'Saldo tai hyväksyntä ei riitä tälle markkinalle. Rahasi ovat turvassa. Kokeile pienempää summaa.';

  @override
  String get betVenueSettling =>
      'Polymarket selvittää vielä aiempaa kauppaa saldollasi. Rahasi ovat turvassa. Yritä hetken päästä uudelleen.';

  @override
  String get betDepositStillConverting =>
      'Talletustasi valmistellaan vielä käyttöön. Yritä hetken päästä uudelleen.';

  @override
  String get betPreviousStillPlacing =>
      'Viimeisintä ennustettasi tehdään vielä. Tarkista sen tila hetken päästä.';

  @override
  String get betApprovingSpend => 'Hyväksytään…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Ostettu $bought/$total osuutta hintaan $price. Hinnallasi ei ollut enempää myyjiä, joten loppua ei ostettu.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Myyty $sold/$total osuutta hintaan $price. Hinnallasi ei ollut enempää ostajia, joten loppua ei myyty.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Ostettu $bought/$total osuutta hintaan $price. Loput odottavat hinnallasi avoimissa toimeksiannoissa.';
  }

  @override
  String get betBuyNotMatched =>
      'Hinnallasi ei ollut enää myyjiä, joten mitään ei ostettu. Rahojasi ei käytetty.';

  @override
  String get betBuyFailedOnChain =>
      'Ennuste täsmättiin, mutta se ei mennyt läpi verkossa. Rahojasi ei käytetty.';

  @override
  String get sendAlsoSendsTo => 'Lähettää myös';

  @override
  String get ledgerSellOrderType => 'Toimeksiannon tyyppi';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Nämä ehdot ovat kiinteät. Ledgerisi tarkistaa ja allekirjoittaa juuri tämän toimeksiannon.';

  @override
  String get betSharesToSell => 'Myytävät osuudet';

  @override
  String get betPricePerShare => 'Hinta per osuus';

  @override
  String get betOrderDuration => 'Kesto';

  @override
  String get betUntilCanceled => 'Kunnes peruttu';

  @override
  String get advancedFillsNow => 'Toteutuu heti';

  @override
  String get advancedRests => 'Odottaa kirjassa';

  @override
  String get betLimitOrderFilled => 'Rajahintatoimeksianto toteutui';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Ostettu $shares osuutta $outcome hintaan $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Valitse hinta $step askelin.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Valitse hinta väliltä $low–$high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Pienin toimeksianto tässä on $count osuutta.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count osuutta avoimissa toimeksiannoissa';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Vain $count osuutta on vapaana myytäväksi. Loput ovat avoimissa toimeksiannoissasi.';
  }

  @override
  String get ordersCancelAllTitle => 'Perutaanko kaikki toimeksiannot?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tämä poistaa $count avointa toimeksiantoa:',
      one: 'Tämä poistaa 1 avoimen toimeksiannon:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Pidä toimeksiannot';

  @override
  String get betOrderTypeRow => 'Toimeksiannon tyyppi';

  @override
  String get betReservedRow => 'Varattu';

  @override
  String get betProceedsToPredictions => 'Ennusteisiin';

  @override
  String get betYourPosition => 'Positiosi';

  @override
  String get betAdvancedSaleSellingAll => 'Myydään koko positiosi';

  @override
  String get moveWithdrawDestinationHint =>
      'Valitse, mitä käyttötilillesi saapuu.';

  @override
  String get moveDestDollarsSubtitle => 'Dollarit-saldoosi';

  @override
  String get moveConversionOngoing => 'Muunnos käynnissä';

  @override
  String get quotedReceiveExpired =>
      'Tämä osoite on vanhentunut. Älä lähetä uutta maksua. Tarkista Toiminta, jos olet jo maksanut.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Odotettu vastaanotto $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tilisi vaihtui. Sulje tämä ja aloita alusta.';

  @override
  String get onetimeRefundAddressTitle => 'Palautusosoite';

  @override
  String get optionalLabel => 'Valinnainen';

  @override
  String get quotedReceiveReturnsTo => 'Palautetaan osoitteeseen';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Palautettu osoitteeseen $address verkossa $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Vahvista nosto $amount, verkkomaksu enintään $fee. Enimmäisveloitus: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Verkon aktivointimaksua ei voitu tarkistaa. Yritä uudelleen.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Verkon aktivointimaksu muuttui. Tarkista tämä nosto uudelleen.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Jätä 1 USDC käytettäväksi verkon aktivointimaksua varten ja yritä sitten uudelleen.';

  @override
  String get salProgressPreparing => 'Valmistellaan vastaustasi…';

  @override
  String get salProgressReading => 'Luetaan kysymystäsi…';

  @override
  String get salProgressConnecting => 'Yhdistetään tietoja…';

  @override
  String get salProgressWriting => 'Muotoillaan vastausta…';

  @override
  String get salProgressChecking => 'Tarkistetaan tietoja…';

  @override
  String get receiveOwnRefundAddress =>
      'Käytä palautuksiin omaa lompakko-osoitettasi, joka ei vaadi muistiota tai tagia.';

  @override
  String get standingDepositsRefund => 'Pyydä palautusta';

  @override
  String get standingDepositsRefundRequested =>
      'Palautusta pyydetty. Sitä ei ole vielä lähetetty.';

  @override
  String get standingDepositsRefundNote =>
      'Palauta tämä talletus hallitsemaasi osoitteeseen lähdeverkossa. Verkkomaksuja voi tulla.';

  @override
  String get standingDepositsOperatorRefund =>
      'Tämän talletuksen palauttaminen vaatii palveluntarjoajan tukea.';

  @override
  String get standingDepositsUnknownRefund =>
      'Palautuksen tilaa tarkistetaan. Älä lähetä uutta pyyntöä.';

  @override
  String get activityNeedsReturn => 'Vaatii palautuksen';

  @override
  String get activityReturnRequested => 'Palautusta pyydetty';

  @override
  String get betOrderAcceptedPendingFill =>
      'Toimeksianto hyväksytty. Tarkista toteutuma positioistasi ja avoimista toimeksiannoista.';

  @override
  String get betAccountUnavailable =>
      'Ennusteet-tiliäsi ei voitu vahvistaa. Päivitä Ennusteet ja yritä uudelleen.';

  @override
  String get betConnectionUnavailable =>
      'Polymarketiin ei saatu yhteyttä. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get betConnectionSlowNotSent =>
      'Yhteytesi on hidas, eikä tämä toimeksianto mennyt läpi.';

  @override
  String get betFeesUnavailable =>
      'Kaupankäyntimaksuja ei voitu vahvistaa. Päivitä arvio ja yritä uudelleen.';

  @override
  String get betMarketUnavailable =>
      'Tämä markkina ei ole valmis vastaanottamaan tätä toimeksiantoa. Päivitä markkina ja yritä uudelleen.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket hylkäsi toimeksiannon muodon. Toimeksiantoa ei tehty.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Tällä hinnalla ei ole tarpeeksi osuuksia saatavilla. Kokeile pienempää määrää tai odota.';

  @override
  String get betSideMismatchStopped =>
      'Toimeksianto ei vastannut valitsemaasi puolta, joten mitään ei tehty. Tarkista valintasi ja yritä uudelleen.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Tähän hintaan voidaan nyt toteuttaa enintään $amount. Mitään ei ostettu. Kokeile tätä summaa tai vähemmän.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Hinta nousi $price, yli rajasi $limit, joten mitään ei ostettu. Yritä uudelleen uudella hinnalla.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Enintään $price osuudelta';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Yritä uudelleen hintaan $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Hinta laski $price, alle rajasi $limit, joten mitään ei myyty. Yritä uudelleen uudella hinnalla.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Sijoita ja Ennusteet';

  @override
  String get walletsEvmKey => 'Sijoita- ja Ennusteet-avain';

  @override
  String get walletsInvestingAccount => 'Sijoita-tili';

  @override
  String get walletsInvestingAccountNote =>
      'Sijoita-varasi Hyperliquidissa ovat tässä osoitteessa. Se on Sijoita- ja Ennusteet-avaimesi osoite. Turvallinen jakaa. Se ei anna pääsyä varoihisi.';

  @override
  String get walletsPredictionsWallet => 'Ennusteet-lompakko';

  @override
  String get walletsPredictionsWalletNote =>
      'Ennusteet-varasi ovat tässä Polymarketin älylompakossa, jota Sijoita- ja Ennusteet-avaimesi hallitsee. Turvallinen jakaa. Se ei anna pääsyä varoihisi.';

  @override
  String get walletsEvmNotSetUp => 'Ei vielä käytössä';

  @override
  String get walletsEvmFormatStandard => 'Vakiomuoto';

  @override
  String get walletsEvmFormatLegacy => 'Vanhempi muoto';

  @override
  String get walletsPrivateKey => 'Yksityinen avain';

  @override
  String get walletsPrivateKeyWarning =>
      'Kuka tahansa, jolla on tämä avain, hallitsee Sijoita- ja Ennusteet-varojasi. Älä koskaan jaa sitä.';

  @override
  String get walletsShowPrivateKey => 'Näytä avain';

  @override
  String get walletsPrivateKeyCopied =>
      'Avain kopioitu. Leikepöytä tyhjenee 60 sekunnin kuluttua.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Avainta ei voitu lukea. Yritä uudelleen.';

  @override
  String get settingsNotifications => 'Ilmoitukset';

  @override
  String get settingsNotificationsOn => 'Päällä';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Pois · Ota käyttöön napauttamalla';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Pois · Ota käyttöön laitteen Asetuksissa';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Ota Kuten ilmoitukset käyttöön laitteesi Asetukset-sovelluksessa.';

  @override
  String get buyUnavailableTitle => 'Osto ei saatavilla';

  @override
  String get buyUnavailableBody =>
      'Ostopalveluita ei ole tällä hetkellä saatavilla.';

  @override
  String get capabilityComingSoon => 'Tulossa pian.';

  @override
  String get capabilityRegionRestricted =>
      'Tämä ominaisuus on rajoitettu alueella, jossa internetyhteytesi näyttää olevan. Jos et ole siellä, tarkista VPN-asetuksesi.';

  @override
  String get capabilityUpdateRequired =>
      'Päivitä Kute uusimpaan versioon käyttääksesi tätä ominaisuutta.';

  @override
  String get capabilityDeviceRestricted =>
      'Tämä ominaisuus ei ole käytettävissä tällä laitteella.';

  @override
  String get capabilityAccountRestricted =>
      'Tämä ominaisuus ei ole vielä käytettävissä tilillesi.';

  @override
  String get capabilityCountryUnknown =>
      'Aluettasi ei voitu vahvistaa Kuten kanssa. Yritä uudelleen.';

  @override
  String get capabilityPolicyUnavailable =>
      'Saatavuutta ei voitu tarkistaa Kuten kanssa. Yritä uudelleen.';

  @override
  String get capabilityOfflineGrace =>
      'Kuteen ei saada yhteyttä juuri nyt. Tämä on edelleen käytettävissä viimeisen tarkistuksesi perusteella.';

  @override
  String get capabilityUnavailable =>
      'Tämä ominaisuus ei ole tällä hetkellä käytettävissä Kutessa.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Yli ${maxLeverage}x vipu ei ole saatavilla alueellasi.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider on rajoitettu alueella, jossa internetyhteytesi näyttää olevan. Jos et ole siellä, tarkista VPN-asetuksesi.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Saatavuutta ei voitu vahvistaa palveluntarjoajalta $provider. Yritä uudelleen.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Tämä ei ole saatavilla alueellasi.';

  @override
  String get gateNotAvailableFromConnection => 'Ei saatavilla tällä yhteydellä';

  @override
  String get gatePredictionsUnavailable => 'Ennusteet ei saatavilla';

  @override
  String get gateInvestingUnavailable => 'Sijoita ei saatavilla';

  @override
  String get capabilityRegionTitle => 'Ei saatavilla alueellasi';

  @override
  String get capabilityNotAvailableNow => 'Ei saatavilla juuri nyt';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Ei saatavilla: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Jos et ole siellä, tarkista VPN-asetuksesi.';

  @override
  String get checkConnection => 'Tarkista yhteys';

  @override
  String get gateUnavailableTitle => 'Ei saatavilla';

  @override
  String get ledgerInvestingUnavailable =>
      'Sijoittaminen Ledgerillä ei ole tällä hetkellä käytettävissä.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Ennusteet Ledgerillä eivät ole tällä hetkellä käytettävissä.';

  @override
  String get salActionUnavailable => 'Tämä toiminto ei ole käytettävissä.';

  @override
  String get salPredictionMarketUnavailable =>
      'Tämä ennustemarkkina ei ole saatavilla.';

  @override
  String get salMarketUnavailable => 'Tämä markkina ei ole saatavilla.';

  @override
  String get salOpenFromOrder =>
      'Avaa Kysy Salilta toimeksiannosta käyttääksesi tätä säädintä.';

  @override
  String get salCouldNotOpenMarket =>
      'Markkinaa ei voitu avata. Yritä uudelleen.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Osoitemuotoa ei tueta tai se on virheellinen';

  @override
  String get errorCopyDepositTermsChanged =>
      'Talletusehdot muuttuivat. Yritä uudelleen.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Uudelleenkäytettävän talletuksen ehdot muuttuivat. Käytä kertakäyttöistä talletusosoitetta.';

  @override
  String get errorCopyFeesUnavailable =>
      'Maksuja ei voitu ladata. Yritä uudelleen.';

  @override
  String get errorCopyWalletNameLength =>
      'Anna lompakon nimi, jossa on enintään 60 merkkiä.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Valitse tuettu Bitcoin-osoitetyyppi.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Anna kelvollinen 12 sanan palautuslauseke.';

  @override
  String get feeUiEstimatedFees => 'Arvioidut maksut';

  @override
  String get feeUiNetworkActivation => 'Verkon aktivointi';

  @override
  String get feeUiNetworkActivationUpTo => 'Verkon aktivointi (enintään)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Maksuasetukset ei saatavilla';

  @override
  String get fillExecutionPrice => 'Toteutushinta';

  @override
  String get fillDirection => 'Suunta';

  @override
  String get fillId => 'Toteutuman tunnus';

  @override
  String get ledgerTotalWithdrawal => 'Nosto yhteensä';

  @override
  String get hlFillLiquidated => 'Positio likvidoitu';

  @override
  String get hlFillBoughtAsset => 'Vara ostettu';

  @override
  String get hlFillSoldAsset => 'Vara myyty';

  @override
  String get hlFillOpened => 'Positio avattu';

  @override
  String get hlFillClosed => 'Positio suljettu';

  @override
  String get hlFillReversed => 'Positio käännetty';

  @override
  String get hlFillAdded => 'Positiota kasvatettu';

  @override
  String get hlFillReduced => 'Positiota pienennetty';

  @override
  String get hlFillTradeFilled => 'Toimeksianto toteutui';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uutta ilmoitusta',
      one: '1 uusi ilmoitus',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Ilmoituksesi';

  @override
  String get notificationsLoadFailedRetry =>
      'Ilmoituksia ei voitu ladata. Yritä uudelleen';

  @override
  String get notificationsEmpty =>
      'Ratkaistut ennusteet ja sulkeutuvat positiot näkyvät täällä.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Toteutumia ei voitu päivittää. Yritä uudelleen';

  @override
  String poweredByProvider(String provider) {
    return 'Palvelun tarjoaa $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Teemme kovasti töitä tuodaksemme $title Kuteen. Pysy kuulolla!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount saapumassa · talletus käsittelyssä';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount lähdössä · nosto käsittelyssä';
  }

  @override
  String get btcPredictPriceToBeat => 'Ylitettävä hinta';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Luo uusi lompakko';

  @override
  String get addWalletCreateNewSubtitle =>
      'Nopea käyttöönotto päivittäiseen käyttöön.';

  @override
  String get addWalletRecover => 'Palauta lompakko';

  @override
  String get addWalletRecoverSubtitle =>
      'Palauta 12/24 sanan palautuslausekkeella.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Verkosta eristetty itse rakennettava allekirjoittaja';

  @override
  String get addWalletKruxSubtitle =>
      'Avoimen lähdekoodin verkosta eristetty allekirjoittaja';

  @override
  String get addWalletOther => 'Muu lompakko';

  @override
  String get addWalletOtherSubtitle => 'QR-koodi, tiedosto tai liittäminen';

  @override
  String get addWalletTrackSubtitle =>
      'Seuraa mitä tahansa Bitcoin-osoitetta (vain katselu).';

  @override
  String addWalletImportDevice(String device) {
    return 'Tuo $device';
  }

  @override
  String get addWalletImportWallet => 'Tuo lompakko';

  @override
  String get btcSetupSubtitle =>
      'Luo uusi lompakko tai palauta jo olemassa oleva.';

  @override
  String get btcSetupCreateSubtitle =>
      'Erillinen lompakko uudella 12 sanan palautuslausekkeella.';

  @override
  String get btcSetupRecoverTitle => 'Palauta 12 sanalla';

  @override
  String get btcSetupRecoverSubtitle =>
      'Palauta Bitcoin-lompakkosi sen palautuslausekkeella.';

  @override
  String get btcSetupUnlockFirst => 'Avaa Kute ennen lompakon lisäämistä.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoin-lompakkoa ei voitu luoda. Tarkista nimi ja yritä uudelleen.';

  @override
  String get btcSetupCreateTitle => 'Luo Bitcoin-lompakko';

  @override
  String get btcSetupCreateBody =>
      'Lähetä ja vastaanota Bitcoinia erillisellä 12 sanan palautuslausekkeella.';

  @override
  String get btcSetupBackupTitle => 'Varmuuskopioi 12 sanaasi';

  @override
  String get btcSetupBackupBody =>
      'Kirjoita ne ylös turvalliseen paikkaan. Tarvitset niitä tämän lompakon palauttamiseen.';

  @override
  String get btcSetupCreateOrRecover => 'Luo tai palauta 12 sanalla';

  @override
  String get kuteTagline01 =>
      'Vanhaa järjestelmää ei rakennettu sinulle. Siksi rakensimme uuden.';

  @override
  String get kuteTagline02 =>
      'He tekivät rahasta monimutkaista. Me teimme siitä yksinkertaista.';

  @override
  String get kuteTagline03 => 'Et tarvitse lupaa vaurastuaksesi.';

  @override
  String get kuteTagline04 =>
      'Sinun rahasi. Sinun tulevaisuutesi. Sinun ehtosi.';

  @override
  String get kuteTagline05 =>
      'Omista vähän tänään. Omista tulevaisuutesi huomenna.';

  @override
  String get kuteTagline06 =>
      'Lopeta tulevaisuutesi vuokraaminen. Ala omistaa se.';

  @override
  String get kuteTagline07 =>
      'Tulevaisuus kuuluu niille, jotka sen rakentavat.';

  @override
  String get kuteTagline08 => 'Et ole jäljessä. Olet vasta alussa.';

  @override
  String get kuteTagline09 => 'Suuret asiat alkavat pienestä.';

  @override
  String get kuteTagline10 => 'Vaikeinta on aloittaa. Sinä teit sen jo.';

  @override
  String get kuteTagline11 =>
      'Valoisammat päivät eivät tule itsestään. Sinä rakennat niitä.';

  @override
  String get kuteTagline12 =>
      'Paras hetki aloittaa oli eilen. Toiseksi paras on nyt.';

  @override
  String get splashTagline => 'Muutos alkaa sinusta';

  @override
  String get shareCodeTitle => 'Kutsu ystäviä, ansaitkaa yhdessä';

  @override
  String get shareCodeStartUsing => 'Aloita Kuten käyttö';

  @override
  String get shareCodeSettingUp => 'Luodaan koodiasi…';

  @override
  String get shareCodeTimedOut =>
      'Koodiasi luodaan. Löydät sen milloin tahansa kohdasta Asetukset → Suositteluohjelma.';

  @override
  String get referrerCaptureInvalid =>
      'Kutsukoodiasi ei voitu vahvistaa. Anna se käsin, jos sinulla on sellainen.';

  @override
  String get referrerCodeNotFound =>
      'Koodia ei löytynyt. Tarkista se ystävältäsi.';

  @override
  String get referrerCodeNetwork =>
      'Koodia ei voitu vahvistaa. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier-kumppanin kutsu';
  }

  @override
  String get referrerGotCode => 'Onko sinulla ystävän koodi?';

  @override
  String get referrerCodeAdded => 'Koodi lisätty';

  @override
  String get referrerAddLater =>
      'Voit lisätä sen myös myöhemmin kohdasta Asetukset → Suositteluohjelma (7 päivän sisällä).';

  @override
  String get referrerSkip => 'Ohita, minulla ei ole koodia';

  @override
  String get recoverBtcFailed =>
      'Bitcoin-lompakkoa ei voitu palauttaa. Tarkista 12 sanaa ja yritä uudelleen.';

  @override
  String get recoverOriginalAddressType => 'Alkuperäinen osoitetyyppi';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Valitse tyyppi, jota palautettava lompakko käytti.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Osoitteet alkavat $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Luotu $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Löytyi tältä laitteelta. Tarkista, että saldo näyttää oikealta, ennen kuin palautat.';

  @override
  String get recoverOlderVersionSection =>
      'Tämän puhelimen vanhemmasta versiosta';

  @override
  String get recoverOlderVersionWallet => 'Lompakko vanhemmasta versiosta';

  @override
  String get recoverOlderVersionNeedsPin => 'Avautuu sen version PIN-koodilla';

  @override
  String get recoverOlderVersionIcloud => 'Tallennettu iCloud-avainnippuun';

  @override
  String get recoverOlderVersionEnterPin =>
      'Syötä sen version käyttämä PIN-koodi';

  @override
  String get recoverOlderVersionFailed => 'Tätä kopiota ei voitu palauttaa.';

  @override
  String get restoreRescueOfferBody =>
      'Lompakkojesi kopiot Kuten vanhemmasta versiosta ovat yhä tässä puhelimessa. Käytetäänkö niitä sen sijaan, että aloitetaan alusta?';

  @override
  String get restoreRescueOfferConfirm => 'Käytä tallennettuja kopioita';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Vahvista, niin $wallet avataan.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Luo uusi lompakko';

  @override
  String get btcSetupWalletNameHint => 'Lompakon nimi';

  @override
  String get salControlUnavailable =>
      'Tämä säädin ei ole käytettävissä tässä näkymässä.';

  @override
  String get salChatWith => 'Keskustele Salin kanssa';

  @override
  String get salUnavailable => 'Sal ei ole nyt käytettävissä.';

  @override
  String get salDisclaimer => 'Faktatietoa tekoälyltä. Ei sijoitusneuvontaa.';

  @override
  String get salAskQuestionHint => 'Kysy kysymys';

  @override
  String get salStopResponse => 'Pysäytä vastaus';

  @override
  String get salSendQuestion => 'Lähetä kysymys';

  @override
  String get salPrivateDetailsRemoved => 'Yksityiset tiedot poistettu';

  @override
  String get salPrivateInputBlocked =>
      'Poista yksityiset tiedot, kuten lompakko-osoitteet, palautuslausekkeet, sähköpostiosoitteet tai henkilökohtaiset tilisummat, ja kysy sitten yleinen kysymys.';

  @override
  String get salAlreadyAccepted =>
      'Tämä kysymys on jo hyväksytty. Se ei kuluttanut toista kysymystä päivittäisestä kiintiöstäsi.';

  @override
  String get salResponseStopped => 'Vastaus pysäytetty.';

  @override
  String get salResponseStoppedEarly =>
      'Vastaus pysäytettiin ennen kuin se valmistui.';

  @override
  String get salResetNextDaily => 'seuraavassa päivittäisessä nollauksessa';

  @override
  String salResetAt(String time, String day, String month) {
    return 'klo $time $day.$month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Olet käyttänyt tämän päivän kysymykset. Kiintiösi nollautuu $reset. Voit silti hakea markkinoita.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'noin $minutes minuutin kuluttua';
  }

  @override
  String get salRetryInAMinute => 'noin minuutin kuluttua';

  @override
  String get salRetryInAMoment => 'hetken kuluttua';

  @override
  String salRateLimited(String when) {
    return 'Olet toistaiseksi saavuttanut kysymysrajasi. Kysy uudelleen $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Valitettavasti en saanut koottua vastausta juuri nyt. Voisitko muotoilla kysymyksen toisin?';

  @override
  String get salStubReceiveLightning =>
      'Napauta Kutessa Vastaanota ja valitse käyttölompakko. Voit jakaa sen Lightning-osoitteen tai QR-koodin. Pyytääksesi tiettyä summaa avaa ”Lisää vaihtoehtoja”, valitse ”Pyydä tiettyä summaa”, anna summa ja napauta ”Luo pyyntö”. Jaa pyyntö tai QR-koodi lähettäjälle. Tavallinen Bitcoin-, laite- tai vain seuranta -tili vastaanottaa on-chain. Valitse käyttölompakko vastaanottaaksesi Lightningilla.';

  @override
  String get salStubReceiveBitcoin =>
      'Napauta Kutessa Vastaanota ja valitse tili, jonka pitäisi vastaanottaa Bitcoinit. Jaa sen Bitcoin-osoite tai QR-koodi lähettäjälle. Käyttölompakko tukee myös Lightningia. Tavallinen Bitcoin-tili vastaanottaa suoraan on-chain.';

  @override
  String get salStubSendBuy =>
      'Napauta Kutessa Vastaanota saadaksesi Bitcoinia toisesta lompakosta. Ostaaksesi napauta Kotinäkymässä Osta ja seuraa Cash Appin ostovaiheita. Lähettääksesi napauta Lähetä, valitse lähdetili, anna summa ja skannaa tai liitä vastaanottaja kohtaan ”Lähetä kohteeseen”. Tarkista kohde ja maksu ja vahvista sitten maksu. Tavalliset Bitcoin-tilit lähettävät on-chain. Käyttölompakko tukee myös Lightningia. Sijoita-position avaaminen bitcoinissa ei tuo Bitcoinia lompakkoon.';

  @override
  String get salStubWallets =>
      'Kutessa on käyttölompakko Bitcoinille ja Lightningille. Lisää lompakko -kohdassa ”Bitcoin-lompakko” luo erillisen on-chain-tilin uudella 12 sanan palautuslausekkeella tai palauttaa olemassa olevan lausekkeen. Sen varmuuskopio näkyy erikseen kohdassa Palautuslausekkeet. Vain seuranta -tilit seuraavat Bitcoinia tallentamatta allekirjoitusavaimia. Pidä kaikki palautussanat yksityisinä ja syötä ne vain lompakon palautusnäkymään, ei koskaan Salille.';

  @override
  String get salStubLimitOrder =>
      'Limiittitoimeksianto määrittää korkeimman hinnan, jonka maksat ostaessasi, tai alimman hinnan, jonka hyväksyt myydessäsi. Se voi toteutua osittain tai jäädä toteutumatta, jos markkina ei saavuta tätä hintaa.';

  @override
  String get salStubLeverage =>
      'Vipu luo positiota tukevaa marginaalia suuremman altistuksen. Se moninkertaistaa voitot ja tappiot. Likvidaatio voi tapahtua, kun marginaali ei enää täytä markkinan ylläpitovaatimusta.';

  @override
  String get salStubFunding =>
      'Perpetuaalisilla sopimuksilla ei ole erääntymispäivää. Long- ja short-positioiden väliset rahoitusmaksut pitävät sopimuksen hinnan lähellä sen viitehintaa. Taso ja maksaja voivat muuttua.';

  @override
  String get salStubRecoveryPhrase =>
      'Palautuslausekkeella voi palauttaa pääsyn lompakkoon. Kuka tahansa, jolla se on, voi pystyä hallitsemaan lompakkoa. Pidä se yksityisenä äläkä koskaan liitä sitä Salille tai tukichattiin.';

  @override
  String get salStubApy =>
      'APY kuvaa vuositasolle muutettua tuottoa, joka sisältää koron koron. Näytetty taso voi muuttua eikä takaa tulevia tuottoja.';

  @override
  String get salStubPredictionMarket =>
      'Ennustemarkkinalla käydään kauppaa sopimuksilla, jotka liittyvät ilmoitettuun tapahtumaan. Markkinan julkaistut ratkaisusäännöt määräävät tuloksen. Hinnat heijastavat kaupankäyntiä eivätkä takaa lopputulosta.';

  @override
  String get salStubStocksPerps =>
      'Osake edustaa omistusta yhtiössä. Perpetuaalinen sopimus on johdannainen ilman erääntymispäivää, ja siihen voi liittyä rahoitus- ja likvidaatioriski. Osakkeeseen sidottu perpetuaalinen sopimus ei anna omistusta yhtiön osakkeisiin.';

  @override
  String get salStubOffline =>
      'Sal ei voi juuri nyt hakea ajantasaista julkista tietoa. Yritä pian uudelleen. Voit silti kysyä yleisen kysymyksen toimeksiantotyypeistä, vivusta tai ennustemarkkinoista.';

  @override
  String get salStubLiveUnavailable => 'Ajantasaista tietoa ei ole saatavilla.';

  @override
  String searchNoResultsFor(String query) {
    return 'Ei tuloksia haulle ”$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Hae markkinoita kirjoittamalla';

  @override
  String get searchMarketsHint => 'Hae markkinoita';

  @override
  String get searchYourWallet => 'Hae lompakostasi';

  @override
  String get searchNoMatchingActivity => 'Ei vastaavaa toimintaa';

  @override
  String searchYourPosition(String outcome) {
    return 'Positiosi · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$ticker: vielä $count tapaa käydä kauppaa',
      one: '$ticker: vielä 1 tapa käydä kauppaa',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Haetaan markkinoita…';

  @override
  String get searchFilterAll => 'Kaikki';

  @override
  String get searchSearching => 'Haetaan…';

  @override
  String get salViewMarket => 'Näytä markkina';

  @override
  String get salPredictionsMarket => 'Ennusteet-markkina';

  @override
  String get salMarket => 'Markkina';

  @override
  String get salStockLinkedInvestingMarket =>
      'Osakkeeseen sidottu Sijoita-markkina';

  @override
  String get salCryptoInvestingMarket => 'Krypto-Sijoita-markkina';

  @override
  String get salSpotMarket => 'Spot-markkina';

  @override
  String get salStockLinkedSpotMarket => 'Osakkeeseen sidottu spot-markkina';

  @override
  String get salInvestingMarket => 'Sijoita-markkina';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Julkinen toiminta';

  @override
  String get salMarkPrice => 'Merkintähinta';

  @override
  String get salResolutionRules => 'Ratkaisusäännöt';

  @override
  String get salStockLinkedDisclaimer =>
      'Osakkeeseen sidottu tuote, ei omistusta kohde-etuutena oleviin osakkeisiin.';

  @override
  String salAsOf(String date) {
    return 'Tilanne $date';
  }

  @override
  String get salShowLess => 'Näytä vähemmän';

  @override
  String salShowMore(int count) {
    return 'Näytä $count lisää';
  }

  @override
  String salTransactionDate(String date) {
    return 'Tapahtuma: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Julkistettu: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Lähdettä ei voitu avata.';

  @override
  String get tnPredictionWon => 'Ennuste voitti';

  @override
  String get tnPredictionLost => 'Ennuste hävisi';

  @override
  String get tnPredictionSettled => 'Ennuste ratkaistu';

  @override
  String get tnPredictionBought => 'Ennuste ostettu';

  @override
  String get tnPredictionSold => 'Ennuste myyty';

  @override
  String get tnTradeClosedProfit => 'Positio suljettu voitolla';

  @override
  String get tnTradeClosed => 'Positio suljettu';

  @override
  String get tnClosingFill => 'Sulkeva toteutuma';

  @override
  String get tnSettlementPayout => 'Ratkaisun maksu';

  @override
  String get tnPositionCostBasis => 'Position hankintameno';

  @override
  String get tnReturnLessCost => 'Tuotto vähennettynä hankintamenolla';

  @override
  String get tnProfitDetails => 'Voiton tiedot';

  @override
  String get tnFeesMayAffect => 'Lisämaksut voivat vaikuttaa nettovoittoon';

  @override
  String get tnResult => 'Tulos';

  @override
  String get tnCheckClaimStatus => 'Tarkista lunastuksen tila Positioista';

  @override
  String get tnNetProfit => 'Nettovoitto';

  @override
  String get tnTradingPnl => 'Positioiden voitot';

  @override
  String get tnAllTradingFees => 'Kaikki toimeksiantomaksut';

  @override
  String get tnFunding => 'Saatu / maksettu rahoitus';

  @override
  String get tnIncludes => 'Sisältää';

  @override
  String get tnIncludesAllCloses =>
      'Avaus, osittaiset sulkemiset ja lopullinen sulkeminen';

  @override
  String get tnClosedPnlExchange => 'Suljetut voitot (markkinapaikka)';

  @override
  String get tnFillFee => 'Toteutusmaksu';

  @override
  String get tnFilledSize => 'Toteutunut koko';

  @override
  String get tnFillPrice => 'Toteutushinta';

  @override
  String get tnAccounting => 'Kirjanpito';

  @override
  String get tnSeeTradeHistory =>
      'Katso kaikki maksut ja rahoitus toimeksiantohistoriasta';

  @override
  String get tnClaimCredited => 'Lunastus hyvitetty';

  @override
  String get tnAverageFillPrice => 'Keskimääräinen toteutushinta';

  @override
  String get tnTransaction => 'Tapahtuma';

  @override
  String get tnFullPosition => 'Koko positio';

  @override
  String get tnPrediction => 'Ennuste';

  @override
  String txValueAtTx(String value, String change) {
    return 'Arvo tapahtumahetkellä: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain-nosto';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Tuntematon';

  @override
  String get openInvestPlacementFailed => 'Toimeksianto epäonnistui';

  @override
  String get openInvestUpdatingPosition => 'Päivitetään positiota…';

  @override
  String get openInvestOpenPredictions => 'Avoimet ennusteet';

  @override
  String get openInvestPositionsUnavailable => 'Positiot ei saatavilla';

  @override
  String get openInvestNoOpenPredictions => 'Ei avoimia ennusteita';

  @override
  String get openInvestNoOpenInvestments => 'Ei avoimia sijoituksia';

  @override
  String openInvestHeld(String amount) {
    return '$amount omistuksessa';
  }

  @override
  String get walletNotFound => 'Lompakkoa ei löytynyt';

  @override
  String get settingsSupportInfo => 'Tukitiedot';

  @override
  String get settingsAppVersion => 'Sovelluksen versio';

  @override
  String get settingsAffiliateId => 'Käyttäjänumero';

  @override
  String get settingsAffiliateIdNotRegistered => 'Ei vielä rekisteröity';

  @override
  String get feeVendorLightningRouting => 'Lightning-reititys';

  @override
  String liveSince(String time) {
    return 'alkaen $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth-lupa evätty. Ota se käyttöön Asetuksissa.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth ei ole käytettävissä. Ota Bluetooth käyttöön ja yritä uudelleen.';

  @override
  String get jadeScanFailed => 'Bluetooth-haku epäonnistui. Yritä uudelleen.';

  @override
  String get jadeDisconnected =>
      'Jaden yhteys katkesi. Yhdistä uudelleen ja yritä uudelleen.';

  @override
  String get jadePinAuthFailed =>
      'PIN-tunnistautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get jadeNotConnected => 'Jade ei ole yhdistetty tai tunnistautunut';

  @override
  String get jadeCancelledOnDevice => 'Toiminto peruttiin Jade-laitteella.';

  @override
  String get jadeBadParams =>
      'Jadelle lähetettiin virheelliset parametrit. Yritä uudelleen.';

  @override
  String get jadeCommunicationError =>
      'Tiedonsiirtovirhe Jaden kanssa. Yhdistä uudelleen.';

  @override
  String get jadeLocked => 'Jaden lukitusta ei ole avattu. Anna PIN.';

  @override
  String get jadeWrongPin =>
      'Väärä PIN. Huomaa: 3 epäonnistunutta yritystä nollaa laitteen.';

  @override
  String get jadeNotAJade =>
      'Laite ei ole Blockstream Jade. Tarkista laitteesi.';

  @override
  String get jadeNotFound =>
      'Jadea ei löytynyt. Tarkista:\n1. Jade on päällä\n2. Bluetooth on käytössä Jadessa ja puhelimessasi\n\nVinkki: Voit myös skannata xpubin QR-tilassa.';

  @override
  String get jadePinServerUnreachable =>
      'PIN-palvelimeen ei saada yhteyttä. Tarkista internetyhteytesi tai käytä QR-tilaa.';

  @override
  String get jadePinServerEmpty =>
      'PIN-palvelin palautti tyhjän vastauksen. Tarkista internetyhteytesi tai kokeile QR-tilaa.';

  @override
  String get jadePinServerBlockstream =>
      'Blockstreamin PIN-palvelimeen ei saada yhteyttä. Tarkista internetyhteytesi tai käytä sen sijaan QR-tilaa.';

  @override
  String get betConfirmedAppearing => 'Vahvistettu. Näkyy pian ennusteissasi…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Talletuksesi saapui. Hinnat ovat muuttuneet vahvistuksesi jälkeen. Avaa toimeksianto uudelleen tehdäksesi sen.';

  @override
  String get hlFundsTimeout =>
      'Varat eivät saapuneet ajoissa. Yritä uudelleen.';

  @override
  String get betAutofireFundsTimeout =>
      'Varasi ovat turvassa Polymarket-saldossasi, mutta ennustetta ei voitu tehdä automaattisesti. Avaa Ennusteet ja napauta tehdäksesi sen uudelleen. Sen pitäisi onnistua heti.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarketiin ei saatu yhteyttä ennusteen tekemiseksi. Varasi ovat turvassa Polymarket-saldossasi. Yritä uudelleen.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Sijoita-talletukset eivät ole tilapäisesti käytettävissä.';

  @override
  String get movePredictionsWalletNotReady =>
      'Ennusteet-lompakko ei ole vielä valmis.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Ennusteisiin ei saada yhteyttä juuri nyt. Mitään ei lähetetty. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get moveDepositRouteUnavailable =>
      'Tämä talletusreitti ei ole tilapäisesti käytettävissä. Yritä myöhemmin uudelleen.';

  @override
  String get moveWalletNotReady =>
      'Lompakko ei ole vielä valmis. Yritä hetken päästä uudelleen.';

  @override
  String get moveSelectCurrency => 'Valitse valuutta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Avaa Ennusteet ja valitse Tee varat käytettäviksi vahvistaaksesi Ledgerilläsi.';

  @override
  String get moveEstimatedConversionCost => 'Arvioitu muunnoskulu';

  @override
  String get moveNotQuoted => 'Ei hinnoiteltu';

  @override
  String get moveCashAppMayCharge => 'Cash App voi veloittaa lisämaksuja.';

  @override
  String get moveAvailableCaption => 'käytettävissä';

  @override
  String moveFeeAbout(String amount) {
    return 'Maksu noin $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount lähteestä $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount kohteeseen $destination';
  }

  @override
  String get moveBankComingSoon => 'Pankkisiirrot ovat tulossa pian.';

  @override
  String get moveShownBeforeSigning => 'Näytetään ennen allekirjoitusta';

  @override
  String get movePurchaseFee => 'Ostomaksu';

  @override
  String get moveAddFunds => 'Lisää varoja';

  @override
  String get moveHintAWallet => 'lompakko';

  @override
  String moveHintTwo(String first, String second) {
    return '$first tai $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Valitse, mistä rahat tulevat: $list.';
  }

  @override
  String get moveBuyFrom => 'Osta lähteestä';

  @override
  String get moveMoveFrom => 'Siirrä lähteestä';

  @override
  String get moveMoveTo => 'Siirrä kohteeseen';

  @override
  String get moveSelectedBadge => 'VALITTU';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Live-kierros';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset ylös vai alas $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Tavoite $price';
  }

  @override
  String get predictPastRounds => 'Aiemmat kierrokset';

  @override
  String get predictNoOpenMarketsCategory =>
      'Tässä kategoriassa ei ole nyt avoimia markkinoita';

  @override
  String predictSharesCount(String count) {
    return '$count osuutta';
  }

  @override
  String predictStartsIn(String time) {
    return 'Alkaa $time kuluttua';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Päättyy $time kuluttua';
  }

  @override
  String predictEndsIn(String time) {
    return 'Päättyy $time kuluttua';
  }

  @override
  String get predictYesChance => 'Kyllä-todennäköisyys';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome johtaa';
  }

  @override
  String get betSlipBalanceUpdating => 'Päivitetään saldoa…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Käytettävissä $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Edistynyt ennuste';

  @override
  String betSlipLimitAt(String price) {
    return 'Limiitti · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Odottaa hinnallasi, kunnes se toteutuu tai peruutat sen. Se ei välttämättä toteudu koskaan.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Toteutuu heti nykyiseen markkinahintaan ja maksaa enintään $slippage % enemmän, jos hinta liikkuu ennen toteutumista.';
  }

  @override
  String get slipExpertSettings => 'Asiantuntija-asetukset';

  @override
  String get betSlipEstimatedShares => 'Arvioidut osuudet';

  @override
  String get betSlipFromPredictions => 'Ennusteista';

  @override
  String marketCardStartsIn(String time) {
    return 'Alkaa $time kuluttua';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Alkaa $date';
  }

  @override
  String get marketCardSoon => 'pian';

  @override
  String get pmOrdersConnectLedger =>
      'Yhdistä Ennusteet tälle Ledgerille ladataksesi toimeksiannot.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Kaikkia toimeksiantoja ei voitu peruuttaa. Yritä uudelleen.';

  @override
  String get ordersCancelAll => 'Peruuta kaikki';

  @override
  String get betHistoryTitle => 'Ennustehistoria';

  @override
  String get betHistoryEmpty => 'Ei vielä ennusteita';

  @override
  String get betHistoryEmptyBody =>
      'Tekemäsi, voitetut ja hävityt ennusteet näkyvät täällä.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Ei osumia kohteessa $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Hae kohteesta $title';
  }

  @override
  String get clearRulesTitle => 'Markkinan säännöt';

  @override
  String get clearRulesUnavailable =>
      'Täydellisiä ratkaisusääntöjä ei voitu nyt ladata. Voit silti poistaa tämän position.';

  @override
  String get marketResolved => 'Markkina ratkaistu';

  @override
  String get slipDependsOnPosition => 'Riippuu avoimesta positiostasi';

  @override
  String get slipEnterLimitPrice => 'Anna limiittihinta.';

  @override
  String get slipEnterStartEndPrices => 'Anna alku- ja loppuhinta.';

  @override
  String get slipScaleMinOrders =>
      'Porrastus vaatii vähintään 2 toimeksiantoa.';

  @override
  String get slipTwapDurationRange =>
      'Keston on oltava 5 minuutin ja 7 päivän välillä.';

  @override
  String get slipEnterTriggerPrice => 'Anna laukaisuhinta.';

  @override
  String get slipTpAboveEntry =>
      'Voitonkotiutuksen on oltava avaushinnan yläpuolella.';

  @override
  String get slipTpBelowEntry =>
      'Voitonkotiutuksen on oltava avaushinnan alapuolella.';

  @override
  String get slipSlBelowEntry =>
      'Stop-lossin on oltava avaushinnan alapuolella.';

  @override
  String get slipSlAboveEntry =>
      'Stop-lossin on oltava avaushinnan yläpuolella.';

  @override
  String get slipTrailingBelow100 => 'Anna alle 100 % liukuva etäisyys.';

  @override
  String get slipEnterTrailingDistance => 'Anna liukuva etäisyys.';

  @override
  String get slipEnterActivationPrice => 'Anna aktivointihinta.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Omistat $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Sinulla ei ole myytävää $coin.';
  }

  @override
  String get slipWaitingForPrice => 'Odotetaan hintaa…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Lisäasetukset';
  }

  @override
  String get slipMarketOrder => 'Markkinatoimeksianto';

  @override
  String get slipLimitOrder => 'Limiittitoimeksianto';

  @override
  String get slipReduceOnly => 'Vain pienennys';

  @override
  String get slipTakeProfitStopLoss => 'Voitonkotiutus / stop-loss';

  @override
  String get slipPostOnly => 'Vain post';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent % enimmäisliukuma';
  }

  @override
  String get slipScaleOrder => 'Porrastettu toimeksianto';

  @override
  String get slipStopLimit => 'Stop-limiitti';

  @override
  String get slipStopMarket => 'Stop-markkina';

  @override
  String get slipTakeLimit => 'Take-limiitti';

  @override
  String get slipTakeMarket => 'Take-markkina';

  @override
  String get slipTwapOrder => 'TWAP-toimeksianto';

  @override
  String get slipScale => 'Porrastus';

  @override
  String get slipProtectPosition => 'Suojaa tämä positio';

  @override
  String get slipAttachTrailing => 'Liitä liukuva stop';

  @override
  String get slipTrailingExplainLong =>
      'Seuraa huippua ja myy position, kun hinta laskee asettamasi etäisyyden verran. Asetetaan heti, kun toimeksianto toteutuu.';

  @override
  String get slipTrailingExplainShort =>
      'Seuraa pohjaa ja ostaa position takaisin, kun hinta nousee asettamasi etäisyyden verran. Asetetaan heti, kun toimeksianto toteutuu.';

  @override
  String get slipPercent => 'Prosentti';

  @override
  String get slipDistancePercent => 'Etäisyys (%)';

  @override
  String get slipDistance => 'Etäisyys';

  @override
  String get slipActivationPrice => 'Aktivointihinta';

  @override
  String get slipStartFollowingAtPrice =>
      'Aloita seuraaminen tietystä hinnasta';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Toimeksianto toteutui, mutta liukuvaa stopia ei asetettu: $reason';
  }

  @override
  String get slipCross => 'Yhteinen';

  @override
  String get slipIsolated => 'Erillinen';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Enint. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Vain erillinen marginaali. Tämä markkina ei tue yhteistä marginaalia.';

  @override
  String slipHeld(String amount) {
    return 'Omistuksessa: $amount';
  }

  @override
  String get slipTotalMargin => 'Marginaali yhteensä';

  @override
  String get slipStartPrice => 'Alkuhinta';

  @override
  String get slipEndPrice => 'Loppuhinta';

  @override
  String get slipNumberOfOrders => 'Toimeksiantojen määrä';

  @override
  String get slipTwapMinutes => 'Kesto (minuuttia, väh. 5)';

  @override
  String get slipRandomizeTiming => 'Satunnaista osatoimeksiantojen ajoitus';

  @override
  String get slipTriggerPrice => 'Laukaisuhinta';

  @override
  String get slipPostOnlyOption => 'Vain post (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Vain pienennys (ei koskaan avaa uutta positiota)';

  @override
  String get slipTimeInForce => 'Voimassaoloaika';

  @override
  String get slipAttachTpSl => 'Liitä voitonkotiutus / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Voitonkotiutushinta';

  @override
  String get slipStopLossPrice => 'Stop-loss-hinta';

  @override
  String get slipVerbBuys => 'ostaa';

  @override
  String get slipVerbSells => 'myy';

  @override
  String get slipVerbGoesLong => 'avaa longin';

  @override
  String get slipVerbGoesShort => 'avaa shortin';

  @override
  String get slipMarginCross => 'yhteisellä';

  @override
  String get slipMarginIsolated => 'erillisellä';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' ${leverage}x vivulla ja $mode marginaalilla';
  }

  @override
  String get slipReduceSentence =>
      ' Se voi vain pienentää positiotasi, ei koskaan avata uutta.';

  @override
  String get slipTpSlSentence =>
      ' Siihen on liitetty voitonkotiutus ja stop-loss, jotka sulkevat position, kun ne laukeavat.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb osan $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Toteutuu heti parhaaseen saatavilla olevaan hintaan, enintään $slippage % nykyhinnasta. Se $action.$extra';
  }

  @override
  String get slipTifIoc => ' Kaikki, mikä ei toteudu heti, perutaan.';

  @override
  String get slipTifAlo =>
      ' Se odottaa aina kirjassa (vain post), joten se maksaa tarjoajan maksun.';

  @override
  String get slipTifGtc =>
      ' Se odottaa kirjassa, kunnes se toteutuu tai perutaan.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Odottaa hinnassa $price ja toteutuu vain sillä hinnalla tai paremmalla. Se $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Tekee $count limiittitoimeksiantoa välille $start ja $end. Jokainen $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Jakaa toimeksiannon pieniksi markkinatoimeksiannoiksi $minutes minuutin ajalle keskihinnan seuraamiseksi. Se $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Odottaa, kunnes $coin on hinnassa $trigger, ja lähettää sitten markkinatoimeksiannon, joka $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Odottaa, kunnes $coin on hinnassa $trigger, ja tekee sitten limiittitoimeksiannon hintaan $limit, joka $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Kotiuttaa voiton: kun $coin saavuttaa hinnan $trigger, markkinatoimeksianto $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Kotiuttaa voiton: kun $coin saavuttaa hinnan $trigger, limiittitoimeksianto hintaan $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Position arvo';

  @override
  String get slipEstLiquidation => 'Arv. likvidaatio';

  @override
  String get slipNotional => 'Nimellisarvo';

  @override
  String get slipEstEntry => 'Arv. avaus';

  @override
  String get slipRange => 'Väli';

  @override
  String slipLegsCount(int count) {
    return '$count osaa';
  }

  @override
  String get slipOver => 'Aikana';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Laukaisu';

  @override
  String get slipLiqNoteCross =>
      'Arvioitu tilisi pääoman, vipusi ja Hyperliquidin ylläpitomarginaalin perusteella (puolet alkumarginaalista enimmäisvivulla). Muut positiot, maksut ja rahoitus vaikuttavat siihen. Markkinapaikka määrittää lopullisen luvun toteutuksen jälkeen.';

  @override
  String get slipLiqNoteIsolated =>
      'Arvioitu marginaalisi, vipusi ja Hyperliquidin ylläpitomarginaalin perusteella (puolet alkumarginaalista enimmäisvivulla). Maksut, rahoitus ja suurten positioiden tasot vaikuttavat siihen. Markkinapaikka määrittää lopullisen luvun toteutuksen jälkeen.';

  @override
  String slipWideSpread(String percent) {
    return 'Leveä hintaero: $percent %. Markkinatoimeksiannot voivat toteutua täällä selvästi keskihinnasta poiketen.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$side $coin limiitillä';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Tee $count porrastettua toimeksiantoa: $side';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Aloita TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Tee stop-toimeksianto';

  @override
  String get slipCtaTakeProfit => 'Aseta voitonkotiutus';

  @override
  String get closeMarketUnavailable =>
      'Markkina ei saatavilla. Yritä myöhemmin uudelleen.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Toimeksiannon tiedot eivät ole saatavilla tälle markkinalle.';

  @override
  String closeTitle(String coin) {
    return 'Sulje $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Sulje $percent % nyt';
  }

  @override
  String get closeMarketCta => 'Sulje markkinahintaan';

  @override
  String get closeLimitCta => 'Sulje limiitillä';

  @override
  String get closeStopMarketCta => 'Sulje stop-markkinalla';

  @override
  String get closeStopLimitCta => 'Sulje stop-limiitillä';

  @override
  String get closeTakeMarketCta => 'Sulje take-markkinalla';

  @override
  String get closeTakeLimitCta => 'Sulje take-limiitillä';

  @override
  String get closeTwapCta => 'Sulje TWAP-toimeksiannolla';

  @override
  String get closeTwapMinutes => 'Kesto (minuuttia, 5–10080)';

  @override
  String get trailingClose => 'Sulje';

  @override
  String get trailingFollowsLowBuys =>
      'Seuraa pohjaa ja ostaa, kun hinta nousee liukuvan etäisyyden verran.';

  @override
  String get trailingFollowsHighSells =>
      'Seuraa huippua ja myy, kun hinta laskee liukuvan etäisyyden verran.';

  @override
  String get trailingDistance => 'Liukuva etäisyys';

  @override
  String get trailingDistanceUsd => 'Etäisyys (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivointihinta (USD)';

  @override
  String get trailingPlace => 'Aseta liukuva stop';

  @override
  String get hlOrdersEmpty =>
      'Ei odottavia toimeksiantoja.\nToimeksiannot, jotka eivät toteudu heti, näkyvät tässä.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Vain pienennys';

  @override
  String get hlOrdersTrailingStopMarket => 'Liukuva stop-markkina';

  @override
  String get hlNoHistoryYet => 'Ei vielä historiaa';

  @override
  String get hlClosePosition => 'Sulje positio';

  @override
  String get hlLongsPayShorts => 'Longit maksavat shorteille';

  @override
  String get hlShortsPayLongs => 'Shortit maksavat longeille';

  @override
  String get hlChartEntry => 'Avaus';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Avaushintasi $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidaatio $price';
  }

  @override
  String get hlPositionYouPutIn => 'Sijoitit';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x vipu';
  }

  @override
  String get hlPositionNoLeverage => 'Ei vipua';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Arvo nyt $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Voitto $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Tappio $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Liukuva';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Voitonkotiutus';

  @override
  String get hlStopLoss => 'Stop-loss';

  @override
  String get hlBuyLimit => 'Ostolimiitti';

  @override
  String get hlSellLimit => 'Myyntilimiitti';

  @override
  String get hlOrderBookUnavailable => 'Tilauskirja ei saatavilla';

  @override
  String get hlOrderBook => 'Tilauskirja';

  @override
  String get hlEmptyBook => 'Tyhjä kirja';

  @override
  String get hlSpread => 'Hintaero';

  @override
  String get hlRecentTrades => 'Viimeisimmät kaupat';

  @override
  String get hlWaitingNextTrade => 'Odotetaan seuraavaa kauppaa';

  @override
  String get hlMark => 'Merkintä';

  @override
  String get hlOpenInterest => 'Avoimet positiot';

  @override
  String get hlFunding => 'Rahoitus';

  @override
  String hlChartBoughtSize(String size) {
    return 'Ostettu $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Myyty $size';
  }

  @override
  String get hlChartYouTraded => 'Teit kaupan tässä';

  @override
  String get hlChartYouBought => 'Ostit tässä';

  @override
  String get hlChartYouSold => 'Myit tässä';

  @override
  String hlChartOpenedLong(String size) {
    return 'Avattu long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Avattu short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Lisätty long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Lisätty short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Pienennetty long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Pienennetty short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Suljettu long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Suljettu short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Käännetty long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Käännetty short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvidoitu $size';
  }

  @override
  String get hlChartYouWentLong => 'Avasit longin tässä';

  @override
  String get hlChartYouWentShort => 'Avasit shortin tässä';

  @override
  String get hlChartYouClosedHere => 'Suljit tässä';

  @override
  String get hlWithdrawalsUnavailable =>
      'Nostot eivät ole tilapäisesti käytettävissä. Yritä myöhemmin uudelleen.';

  @override
  String get hlNoMarketsNow => 'Ei näytettäviä markkinoita juuri nyt';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin hintaan $price';
  }

  @override
  String get ledgerSummaryOrder => 'Toimeksianto';

  @override
  String get ledgerSummaryReduceOnly => 'Vain pienennys';

  @override
  String get ledgerSummaryTrailingDistance => 'Liukuva etäisyys';

  @override
  String get ledgerSummaryActivation => 'Aktivointi';

  @override
  String get ledgerSummaryImmediately => 'Heti';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Verkon aktivointimaksu (enintään)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Tee varat nostettaviksi';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Nosta Ledgerisi Bitcoin-lompakkoon';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Liukuva stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5 minuutin markkinat';

  @override
  String get builderSetAmount => 'Aseta summa';

  @override
  String get builderOrderNotPlaced => 'Toimeksiantoa ei voitu tehdä.';

  @override
  String get builderBetNotPlaced => 'Ennustetta ei voitu tehdä.';

  @override
  String get builderMarketGone => 'Tämä markkina ei ole enää saatavilla.';

  @override
  String get builderStepBuild => 'Rakenna salkku';

  @override
  String get builderStepAmounts => 'Aseta summat';

  @override
  String get builderStepReview => 'Tarkista ja tee';

  @override
  String get builderClearSearch => 'Tyhjennä haku';

  @override
  String get builderSearchCoinsStocks => 'Hae kolikoita ja osakkeita';

  @override
  String get builderNoMarketsNow => 'Ei markkinoita juuri nyt.';

  @override
  String get builderNoMarketsFound => 'Markkinoita ei löytynyt.';

  @override
  String get builderMarketsLoadFailed =>
      'Markkinoita ei voitu ladata. Yritä myöhemmin uudelleen.';

  @override
  String get builderSelectMarkets => 'Valitse markkinat';

  @override
  String builderContinueSelected(int count) {
    return 'Jatka · $count valittu';
  }

  @override
  String get builderChooseMarkets =>
      'Valitse markkinat salkkusi rakentamiseksi.';

  @override
  String get builderReviewPortfolio => 'Tarkista salkku';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Muokkaa summaa, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Osta $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Poista markkina';

  @override
  String builderFailedCount(int count) {
    return '$count epäonnistui. Katso tiedot yltä.';
  }

  @override
  String get builderAllPlaced => 'Kaikki tehtiin.';

  @override
  String builderAddToContinue(String amount) {
    return 'Lisää $amount jatkaaksesi.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Tehdään $done/$total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done/$total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Talleta kohteeseen $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tee $count ennustetta',
      one: 'Tee 1 ennuste',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tee $count toimeksiantoa',
      one: 'Tee 1 toimeksianto',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount käytettävissä kohteessa $pool';
  }

  @override
  String get importEnterXpub => 'Anna xPub';

  @override
  String get importInvalidXpub =>
      'Virheellinen laajennetun julkisen avaimen muoto';

  @override
  String importAlreadyImported(String name) {
    return 'Tämä lompakko on jo tuotu nimellä \"$name\"';
  }

  @override
  String get importEnterAddress => 'Anna Bitcoin-osoite';

  @override
  String get importInvalidAddress => 'Virheellinen Bitcoin-osoitteen muoto';

  @override
  String get pdfNotTaxShort => 'Ei verotusasiakirja. Vain omaksi tiedoksesi.';

  @override
  String pdfPage(String number) {
    return 'Sivu $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Sivu $number/$count';
  }

  @override
  String get pdfTotalReceived => 'Vastaanotettu yhteensä';

  @override
  String get pdfTotalSent => 'Lähetetty yhteensä';

  @override
  String get pdfNetFlow => 'Nettovirta';

  @override
  String get pdfOpeningBalance => 'Alkusaldo';

  @override
  String pdfBefore(String date) {
    return 'Ennen $date';
  }

  @override
  String get pdfStartOfHistory => 'Historian alku';

  @override
  String get pdfClosingBalance => 'Loppusaldo';

  @override
  String get pdfOpeningPlusNet => 'Alkusaldo plus nettovirta';

  @override
  String get pdfFeesPaid => 'Maksetut maksut';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Lisäksi $amount markkinapaikan maksuja';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Sijoita: toteutunut V/T';

  @override
  String get pdfPredictionsNet => 'Ennusteet netto';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Myynnit ja lunastukset miinus ennusteet';

  @override
  String get pdfPredictionsClaimed => 'Lunastetut ennusteet';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount ennusteissa';
  }

  @override
  String get pdfLargestTransaction => 'Suurin tapahtuma';

  @override
  String get pdfSummary => 'Yhteenveto';

  @override
  String get pdfSummaryDesc =>
      'Jakson summat, saldot, maksut ja toteutuneet tulokset';

  @override
  String get pdfYearlyBreakdown => 'Vuosierittely';

  @override
  String get pdfYearlyDesc => 'Vuosi- ja neljännesvuosisummat kategorioittain';

  @override
  String get pdfPortfolioOverview => 'Salkun yleiskatsaus';

  @override
  String get pdfPortfolioDesc =>
      'Lompakoiden allokaatio ja tapahtumatyyppien jakauma';

  @override
  String get pdfActivityAnalysis => 'Toiminta-analyysi';

  @override
  String get pdfActivityDesc => 'Volyymimallit ja keskeiset tunnusluvut';

  @override
  String get pdfActivityLedger => 'Toimintakirjanpito';

  @override
  String get pdfLedgerDesc =>
      'Markkinapaikkakohtaiset taulukot jakson kaikista kirjauksista';

  @override
  String get pdfActivityReport => 'Toimintaraportti';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get pdfGenerated => 'Luotu';

  @override
  String get pdfWallets => 'Lompakot';

  @override
  String get pdfTransactions => 'Tapahtumat';

  @override
  String get pdfDays => 'Päivät';

  @override
  String get pdfBtcPrice => 'BTC-hinta';

  @override
  String get pdfExecutiveSummary => 'Tiivistelmä';

  @override
  String get pdfContents => 'Sisältö';

  @override
  String pdfCoversOne(String venue) {
    return 'Kattaa: $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Kattaa: $list ja $last.';
  }

  @override
  String get pdfYear => 'Vuosi';

  @override
  String get pdfReceived => 'Vastaanotettu';

  @override
  String get pdfReceivedUsd => 'Vastaanotettu (USD)';

  @override
  String get pdfSent => 'Lähetetty';

  @override
  String get pdfSentUsd => 'Lähetetty (USD)';

  @override
  String get pdfTxs => 'Tap.';

  @override
  String get pdfCategory => 'Kategoria';

  @override
  String get pdfValueUsd => 'Arvo (USD)';

  @override
  String get pdfShare => 'Osuus';

  @override
  String get pdfAnnualSummary => 'Vuosiyhteenveto';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Neljännesvuosierittely ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Kategoriaerittely';

  @override
  String get pdfNotTaxTitle => 'Ei verotusasiakirja';

  @override
  String get pdfTaxAdvice =>
      'Kysy pätevältä veroasiantuntijalta ohjeita oman lainkäyttöalueesi ilmoitusvelvollisuuksista. Näytetyt tapahtuma-arvot eivät välttämättä vastaa tarkkaa fiat-arvoa kunkin tapahtuman hetkellä.';

  @override
  String get pdfNoActivity => 'Ei toimintaa';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Lompakko';

  @override
  String pdfAsOf(String date) {
    return 'Tilanne $date';
  }

  @override
  String get pdfWalletAllocation => 'Lompakoiden allokaatio';

  @override
  String get pdfTransactionTypes => 'Tapahtumatyypit';

  @override
  String get pdfWalletBreakdown => 'Lompakkoerittely';

  @override
  String get pdfType => 'Tyyppi';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Allokaatio';

  @override
  String get pdfWalletTracked => 'Seurattu';

  @override
  String get pdfWalletHardware => 'Laite';

  @override
  String get pdfWalletWatchOnly => 'Vain seuranta';

  @override
  String get pdfWalletStandard => 'Tavallinen';

  @override
  String get pdfKeyMetrics => 'Keskeiset tunnusluvut';

  @override
  String get pdfMostActiveWallet => 'Aktiivisin lompakko';

  @override
  String get pdfMostActiveMonth => 'Aktiivisin kuukausi';

  @override
  String get pdfLargestReceive => 'Suurin vastaanotto';

  @override
  String get pdfLargestSend => 'Suurin lähetys';

  @override
  String get pdfMedianTx => 'Tapahtuman mediaanikoko';

  @override
  String get pdfActiveMonths => 'Aktiiviset kuukaudet';

  @override
  String get pdfActivityByDay => 'Toiminta päivittäin';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from–$to. Vaihto- ja pankkitilaukset näyttävät molemmat varat. Niiden selvityssiirrot näkyvät erikseen.';
  }

  @override
  String get pdfLedgerContinued => 'Toimintakirjanpito (jatkuu)';

  @override
  String get pdfDate => 'Päivämäärä';

  @override
  String get pdfMarket => 'Markkina';

  @override
  String get pdfDetails => 'Tiedot';

  @override
  String get pdfAmountUsd => 'Summa (USD)';

  @override
  String get pdfAmount => 'Summa';

  @override
  String get pdfRealizedPnl => 'Toteutunut V/T';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Maksu';

  @override
  String get pdfStatus => 'Tila';

  @override
  String get pdfNoBalanceData => 'Ei saldotietoja';

  @override
  String get pdfWeekdaysShort => 'Ma,Ti,Ke,To,Pe,La,Su';

  @override
  String get pdfVenueInvesting => 'Sijoita (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Ennusteet (Polymarket)';

  @override
  String get pdfOther => 'Muu';

  @override
  String pdfRowSent(String rail) {
    return '$rail lähetetty';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail vastaanotettu';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider-osto';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider-vaihto';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Lunastamaton talletus';

  @override
  String get pdfRowBankPurchase => 'Pankkiosto';

  @override
  String get pdfRowBankWithdrawal => 'Pankkinosto';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin-talletus';

  @override
  String get pdfRowPredictionsReceived => 'Ennusteet: vastaanotettu';

  @override
  String get pdfRowPredictionsDeposit => 'Ennusteet: talletus';

  @override
  String get pdfRowPredictionsWithdrawal => 'Ennusteet: nosto';

  @override
  String get pdfRowPredictionsBuy => 'Ennusteet: osto';

  @override
  String get pdfRowPredictionsSell => 'Ennusteet: myynti';

  @override
  String get pdfRowPredictionsClaim => 'Ennusteet: lunastus';

  @override
  String get pdfCatExchange => 'Vaihto';

  @override
  String get pdfStatusConfirmed => 'Vahvistettu';

  @override
  String get pdfStatusPending => 'Odottaa';

  @override
  String get pdfStatusUnclaimed => 'Lunastamaton';

  @override
  String get pdfStatusCompleted => 'Valmis';

  @override
  String get pdfStatusFilled => 'Toteutunut';

  @override
  String get pdfStatusFailed => 'Epäonnistui';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toteutumaa',
      one: '1 toteutuma',
    );
    return '$_temp0, maksut $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjausta',
      one: '1 kirjaus',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC-hinta $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa',
      one: '1 tapahtuma',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, netto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Tämä raportti on vain omaksi tiedoksesi. Se ei ole verotusasiakirja ja voi olla puutteellinen tai virheellinen.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute-toimintaraportti. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Hinta';

  @override
  String get hlBookSize => 'Koko';

  @override
  String get hl24hHigh => '24 h ylin';

  @override
  String get hl24hLow => '24 h alin';

  @override
  String get hl24hVolume => '24 h volyymi';

  @override
  String hlFundingIn(int minutes) {
    return '$minutes min kuluttua';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual vuodessa)';
  }

  @override
  String get chartIndFundingNote => 'Maksut pitkien ja lyhyiden välillä';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual vuodessa) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kertynyt $value';
  }

  @override
  String get chartFundingEmpty => 'Ei rahoitusta näille päiville';

  @override
  String get chartFundingError => 'Rahoitusta ei voitu ladata';

  @override
  String get hlWideSpreadAck =>
      'Ymmärrän, että tällä markkinalla on juuri nyt erittäin leveä hintaero.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size $minutes min aikana';
  }

  @override
  String get ledgerNoPositionsYet => 'Ei vielä positioita';

  @override
  String get pdfFooterTagline => 'kute. Itsesäilytteinen Bitcoin-lompakko.';

  @override
  String get psbtShareText => 'Allekirjoita tämä tapahtuma';

  @override
  String get usdSendAddressUnsupported =>
      'Dollareita ei voi lähettää tähän osoitteeseen.';

  @override
  String get usdSendConvertedFromDollars => 'Muunnettu dollareistasi';

  @override
  String get polyPillTrending => 'Suosittu';

  @override
  String get polyPillBreaking => 'Tuoreet';

  @override
  String get polyPillNew => 'Uudet';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politiikka';

  @override
  String get polyPillSports => 'Urheilu';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Talous';

  @override
  String get polyPillWorld => 'Maailma';

  @override
  String get polyPillMore => 'Lisää';

  @override
  String get polySubAll => 'Kaikki';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 tunti';

  @override
  String get polySub4h => '4 tuntia';

  @override
  String get polySubDaily => 'Päivittäin';

  @override
  String get polySubWeekly => 'Viikoittain';

  @override
  String get polySubMonthly => 'Kuukausittain';

  @override
  String get polySubYearly => 'Vuosittain';

  @override
  String get polySubPreMarket => 'Esimarkkina';

  @override
  String get polySubFutures => 'Futuurit';

  @override
  String get polySubFinance => 'Rahoitus';

  @override
  String get polyPillEsports => 'E-urheilu';

  @override
  String get polyPillGeopolitics => 'Geopolitiikka';

  @override
  String get polyPillTech => 'Teknologia';

  @override
  String get polyPillCulture => 'Kulttuuri';

  @override
  String get polyPillWeather => 'Sää';

  @override
  String get polyPillMentions => 'Maininnat';

  @override
  String get polyPillElections => 'Vaalit';

  @override
  String get polyPillArt => 'Taide';

  @override
  String get polySubTargets => 'Tavoitteet';

  @override
  String get polySubInstitutions => 'Instituutiot';

  @override
  String get polySubIndustry => 'Toimiala';

  @override
  String get polySubProtocolMetrics => 'Protokollan tunnusluvut';

  @override
  String get polySubStocks => 'Osakkeet';

  @override
  String get polySubEarnings => 'Tulokset';

  @override
  String get polySubIndices => 'Indeksit';

  @override
  String get polySubCommodities => 'Hyödykkeet';

  @override
  String get polySubForex => 'Valuutat';

  @override
  String get polySubPrivates => 'Listaamattomat';

  @override
  String get polySubAcquisitions => 'Yritysostot';

  @override
  String get polySubIpos => 'Listautumiset';

  @override
  String get polySubFedRates => 'Fedin korot';

  @override
  String get polySubPredictionMarkets => 'Ennustemarkkinat';

  @override
  String get polySubTreasuries => 'Valtionlainat';

  @override
  String get polySubKpis => 'KPI:t';

  @override
  String get polySubTemperature => 'Lämpötila';

  @override
  String get polySubPrecipitation => 'Sademäärä';

  @override
  String get polySubDrought => 'Kuivuus';

  @override
  String get polySubGlobal => 'Maailmanlaajuinen';

  @override
  String get polySubTornadoes => 'Tornadot';

  @override
  String get polySubHurricanes => 'Hurrikaanit';

  @override
  String get polySubEarthquakes => 'Maanjäristykset';

  @override
  String get polySubVolcanoes => 'Tulivuoret';

  @override
  String get polySubPandemics => 'Pandemiat';

  @override
  String get polySportSoccer => 'Jalkapallo';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Kriketti';

  @override
  String get polySportBasketball => 'Koripallo';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Amerikkalainen jalkapallo';

  @override
  String get polySportHockey => 'Jääkiekko';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Pöytätennis';

  @override
  String get polySportDarts => 'Tikanheitto';

  @override
  String get polySportVolleyball => 'Lentopallo';

  @override
  String get polySportHandball => 'Käsipallo';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Kamppailulajit';

  @override
  String get polySportMotorsports => 'Moottoriurheilu';

  @override
  String get polySportCycling => 'Pyöräily';

  @override
  String get polySportChess => 'Shakki';

  @override
  String get polyDayTomorrow => 'Huomenna';

  @override
  String get polyMoreTitle => 'Kaikki kategoriat';

  @override
  String get polyStatsTitle => 'Tilastot';

  @override
  String get polyStatEnds => 'Päättyy';

  @override
  String get polyStatEnded => 'Päättyi';

  @override
  String get polyRulesAndResolution => 'Säännöt ja ratkaisu';

  @override
  String polyCardMoveToday(String move) {
    return '$move tänään';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count lisää';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count markkinaa';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Määrä tähän mennessä';

  @override
  String get polyCountNow => 'Nyt';

  @override
  String get polyMapRepublican => 'Republikaanit';

  @override
  String get polyMapDemocratic => 'Demokraatit';

  @override
  String get polyMapIndependent => 'Sitoutumattomat';

  @override
  String get polyMapNotRepublican => 'Ei republikaanit';

  @override
  String get polyMapNotDemocratic => 'Ei demokraatit';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikaanit johtavat $count/$total osavaltiossa';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraatit johtavat $count/$total osavaltiossa';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Kyllä johtaa $count/$total osavaltiossa';
  }

  @override
  String get polyMapNoMarket => 'Ei avointa markkinaa';

  @override
  String get polyMapChanceOfYes => 'Kyllä-todennäköisyys';

  @override
  String get polyMapTapToBuild =>
      'Napauta osavaltioita ja rakenna oma karttasi';

  @override
  String get polyMapMostLikely => 'Todennäköisin kartta';

  @override
  String get polyMapYourMap => 'Oma karttasi';

  @override
  String get polyMapNoSuchMap => 'Tälle kartalle ei ole markkinaa';

  @override
  String get polyMapBackToMostLikely => 'Takaisin todennäköisimpään karttaan';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side kartallasi';
  }

  @override
  String get polyPillWatchlist => 'Seurantalista';

  @override
  String get polyWatchlistAdd => 'Lisää seurantalistalle';

  @override
  String get polyWatchlistRemove => 'Poista seurantalistalta';

  @override
  String get hlWatchlistCreate => 'Luo seurantalista';

  @override
  String get hlWatchlistCreateHint =>
      'Valitse seuraamasi markkinat. Sijoita avautuu niihin.';

  @override
  String get livestreamInMiniPlayer => 'Toistetaan minisoittimessa';

  @override
  String polyLivePossession(String team) {
    return 'Pallo: $team';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Paine: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Päätelty vain markkinahinnoista: voiton todennäköisyys noussut $points prosenttiyksikköä $minutes minuutissa ilman tilanteen muutosta.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Päätelty vain markkinahinnoista: voiton todennäköisyys noussut $points prosenttiyksikköä $minutes minuutissa ilman tilanteen muutosta, ja myös Yli-hinta nousee.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Aiemmat kartat $score';
  }

  @override
  String get polyGameMoneyline => 'Voittaja';

  @override
  String get polyGameSpread => 'Tasoitus';

  @override
  String get polyGameTotal => 'Yhteensä';

  @override
  String get polyMoreMarkets => 'Lisää markkinoita';

  @override
  String get polyGroupHalves => 'Puoliajat';

  @override
  String get polyGroupQuarters => 'Neljännekset';

  @override
  String get polySubStreams => 'Lähetykset';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Kun peli on käynnissä, toimeksiannot odottavat $seconds s ennen kuin ne päätyvät kirjaan.';
  }

  @override
  String get polyMarkerGoal => 'Maali';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Piste';

  @override
  String get polyMarkerCorrection => 'Tilannetta korjattu';

  @override
  String get polyMarkerFinal => 'Lopputulos';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Lopputulos · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Tänään $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Huomenna $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Päättyy tänään klo $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Päättyy huomenna klo $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Alkaa $minutes min kuluttua';
  }

  @override
  String get polyMarkerHalfTime => 'Puoliaika';

  @override
  String get polyMarkerSecondHalf => '2. puoliaika';

  @override
  String get polyMarkerFullTime => 'Ottelu päättyi';

  @override
  String polyMarkerSet(String number) {
    return 'Erä $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Kartta $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Kartta $number voitettu';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Kartta $number: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (aika arvio)';
  }

  @override
  String get livestreamMiniPlayer => 'Minisoitin';

  @override
  String livestreamOnHost(String host) {
    return 'Live palvelussa $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Nyt toistetaan: $title';
  }

  @override
  String get hlPillTrending => 'Suosittu';

  @override
  String get hlKindAll => 'Kaikki';

  @override
  String get comboCombineTitle => 'Yhdistä yhdeksi ennusteeksi';

  @override
  String get comboCombineSubtitle =>
      'Yksi summa. Jokaisen kohteen on voitettava, jotta saat suuremman maksun.';

  @override
  String get comboStake => 'Summa';

  @override
  String get comboGettingPrice => 'Haetaan hintaa';

  @override
  String get comboPaysIfAllWin => 'Maksaa, jos jokainen kohde voittaa';

  @override
  String get comboMultiplier => 'Kerroin';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Hinta voimassa $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Päivitetään hintaa';

  @override
  String get comboGetNewPrice => 'Hae uusi hinta';

  @override
  String get comboNoPrice =>
      'Tälle yhdistelmälle ei ole nyt hintaa. Kokeile toista summaa tai muita kohteita.';

  @override
  String get comboPriceFailed => 'Hintaa ei saatu. Yritä uudelleen.';

  @override
  String get comboTooManyPrices =>
      'Liian monta hintapyyntöä. Odota minuutti ja yritä uudelleen.';

  @override
  String get comboPlace => 'Tee yhdistelmä';

  @override
  String get comboPlaced => 'Yhdistelmä tehty';

  @override
  String comboPlacedBody(String amount) {
    return 'Maksaa $amount, jos jokainen kohde voittaa.';
  }

  @override
  String get comboSettling =>
      'Yhdistelmääsi selvitetään. Tarkistamme sitä jatkuvasti.';

  @override
  String get comboDeclined =>
      'Hinta peruttiin ennen kuin yhdistelmäsi toteutui. Mitään ei käytetty.';

  @override
  String get comboPriceChanged =>
      'Hinta muuttui. Tarkista uusi hinta ja vahvista uudelleen.';

  @override
  String get comboStillSettling =>
      'Aiempaa yhdistelmää selvitetään vielä. Yritä hetken päästä uudelleen.';

  @override
  String comboLegsLabel(int count) {
    return 'Yhdistelmä · $count kohdetta';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Vahvista $count kohteen yhdistelmäsi';
  }

  @override
  String get stepUpReasonComboClose => 'Vahvista yhdistelmän sulkeminen';

  @override
  String get combosTitle => 'Yhdistelmät';

  @override
  String get comboPotentialPayout => 'Mahdollinen maksu';

  @override
  String get comboEstimatedValue => 'Arv. arvo';

  @override
  String get comboEstimateNote =>
      'Arvio kohteiden hinnoista. Tarkka hinta näkyy, kun suljet.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled/$total kohdetta ratkaistu';
  }

  @override
  String get comboLegWon => 'Voitti';

  @override
  String get comboLegLost => 'Hävisi';

  @override
  String get comboLegOpen => 'Avoin';

  @override
  String get comboLegVoid => 'Mitätöity';

  @override
  String get comboLegs => 'Kohteet';

  @override
  String get comboChartEstimate => 'Arvioitu arvo ajan mittaan';

  @override
  String get comboChartUnavailable =>
      'Tälle yhdistelmälle ei ole vielä kaaviota';

  @override
  String get comboClose => 'Sulje yhdistelmä';

  @override
  String comboCloseFor(String amount) {
    return 'Saat $amount';
  }

  @override
  String get comboCloseExact => 'Tarkka summa maksujen jälkeen';

  @override
  String comboClosed(String amount) {
    return 'Yhdistelmä suljettu summalla $amount';
  }

  @override
  String get comboNoBuyers =>
      'Kukaan ei osta tätä yhdistelmää juuri nyt. Yritä myöhemmin uudelleen.';

  @override
  String comboClaim(String amount) {
    return 'Lunasta $amount';
  }

  @override
  String get comboLost => 'Tämä yhdistelmä hävisi';

  @override
  String get hlOrdersEndedTitle => 'Hyperliquidin päättämät';

  @override
  String get hlOrderEndedMargin =>
      'Peruttu: marginaali ei riittänyt sen pitämiseen auki.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Peruttu: se pystyi vain pienentämään positiota, jota ei enää ole.';

  @override
  String get hlOrderEndedSibling =>
      'Peruttu: siihen liitetty voitonkotiutus tai stop-loss toteutui.';

  @override
  String get hlOrderEndedOiCap =>
      'Peruttu: tämä markkina saavutti avoimien positioiden rajansa.';

  @override
  String get hlOrderEndedDelisted =>
      'Peruttu: tämä markkina poistettiin listalta.';

  @override
  String get hlOrderEndedLiquidated => 'Peruttu: positio likvidoitiin.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Peruttu: se olisi toteutunut toista omaa toimeksiantoasi vastaan.';

  @override
  String get hlOrderEndedScheduled => 'Peruttu ajastetulla peruutuksella.';

  @override
  String get hlOrderEndedTriggered =>
      'Lauennut: hinta saavutettiin ja toimeksianto lähetettiin.';

  @override
  String get hlOrderEndedRejected => 'Hyperliquid hylkäsi.';

  @override
  String get hlOrderEndedOther => 'Hyperliquid päätti.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin-toimeksianto toteutui';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin-voitonkotiutus laukesi';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin-stop-loss laukesi';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin-ehtotoimeksianto lähetetty';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return '$coin-positiosi likvidoitiin';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin on $distance päässä likvidaatiohinnastaan ($price). Lisää marginaalia tai pienennä positiota.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin-rahoitus on korkea: positiosi maksaa noin $amount päivässä.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin-toimeksianto: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Seuraava rahoitus $time kuluttua: maksat noin $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Seuraava rahoitus $time kuluttua: saat noin $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin on $distance päässä voitonkotiutushinnastasi ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin on $distance päässä stop-loss-hinnastasi ($price).';
  }

  @override
  String get hlLayerPressure => 'Osto-/myyntipaine';

  @override
  String get hlLayerPressureNote =>
      'Ostettu ja myyty osuus viimeisten 5 minuutin aikana';

  @override
  String get hlLayerBigTrades => 'Suuret kaupat';

  @override
  String get hlLayerBigTradesNote =>
      'Poikkeuksellisen suuret kaupat sen jälkeen, kun avasit kaavion';

  @override
  String get hlLayerOi => 'Avoimien positioiden signaali';

  @override
  String get hlLayerOiNote =>
      'Näytetään 10 minuutin jälkeen kaaviossa, kun se liikkuu jyrkästi';

  @override
  String get hlLayerCrowd => 'Ennusteiden tasot';

  @override
  String get hlLayerCrowdNote =>
      'Todennäköisyys hinnan saavuttamiselle, Ennusteista';

  @override
  String get hlLayerMacro => 'Fedin ja inflaation päivät';

  @override
  String get hlLayerMacroNote =>
      'Seuraava Fedin päätös ja Yhdysvaltain inflaatioraportti';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent $date mennessä';
  }

  @override
  String get hlChartFedDecision => 'Fedin päätös';

  @override
  String get hlChartUsInflation => 'Yhdysvaltain inflaatio';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Avoimet positiot kasvavat: $percent $minutes minuutissa';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Avoimet positiot laskevat: $percent $minutes minuutissa';
  }

  @override
  String get hlMarginAdd => 'Lisää marginaalia';

  @override
  String get hlMarginRemove => 'Poista marginaalia';

  @override
  String get hlMarginAddExplain =>
      'Lisämarginaali siirtää likvidaatiohintaa kauemmas. Se otetaan käytettävissä olevasta käteisestäsi.';

  @override
  String get hlMarginRemoveExplain =>
      'Pienempi marginaali tuo likvidaatiohinnan lähemmäs. Se palaa käytettävissä olevaan käteiseesi.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Käytettävissä: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Voidaan poistaa: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Vipu jälkeen';

  @override
  String get hlMarginTooMuch => 'Tämä on enemmän kuin voit siirtää.';

  @override
  String get hlMarginAdded => 'Marginaalia lisätty';

  @override
  String get hlMarginRemoved => 'Marginaalia poistettu';

  @override
  String hlMarginStepUp(String coin) {
    return 'Muuta $coin-marginaalia';
  }

  @override
  String get hlPositionMoney => 'Rahasi positiossa';

  @override
  String get hlIfYouCloseNow => 'Jos suljet nyt';

  @override
  String get hlMargin => 'Marginaali';

  @override
  String get hlPositionSizeExplain =>
      'Position koko on summa, jota vipusi ohjaa, ei rahasi. Sulkiessasi saat takaisin marginaalisi sekä voiton tai tappion.';

  @override
  String get hlLiquidation => 'Likvidaatio';

  @override
  String hlLiqAway(String percent) {
    return '$percent päässä';
  }

  @override
  String get hlNoLiquidationPrice => 'Ei likvidaatiohintaa';

  @override
  String get hlMarginModeAdd => 'Lisää';

  @override
  String get hlMarginModeRemove => 'Poista';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Lisää marginaalia: $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Poista marginaalia: $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Lisää tähän positioon $amount Sijoita-saldostasi.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Ottaa tästä positiosta $amount takaisin Sijoita-saldoosi.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidaatiohinta muuttuu: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Sijoita-saldosi muuttuu: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Tämä muuttaa myös avoimen $coin-positiosi vipua ja marginaalitilaa.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin on avoimien positioiden rajallaan. Positiota kasvattavat toimeksiannot voidaan hylätä. Pienentäminen tai sulkeminen toimii yhä.';
  }

  @override
  String get hlRejectTick =>
      'Hinta ei sovi tämän markkinan hinta-askeliin. Kokeile pyöreämpää hintaa.';

  @override
  String get hlRejectMinNotional =>
      'Toimeksiantojen arvon on oltava vähintään 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Tämä toimeksianto voi vain pienentää positiotasi, mutta se olisi kasvattanut sitä. Positio on ehkä jo suljettu.';

  @override
  String get hlRejectPostOnly =>
      'Vain post -toimeksianto ei voi toteutua heti. Siirrä hinta kauemmas markkinahinnasta.';

  @override
  String get hlRejectNoLiquidity =>
      'Tällä hinnalla ei ollut vastapuolta. Yritä uudelleen tai salli suurempi liukuma.';

  @override
  String get hlRejectTpsl =>
      'Voitonkotiutus- tai stop-loss-hinta on nykyhinnan väärällä puolella.';

  @override
  String get hlRejectOiCap =>
      'Tämä markkina on avoimien positioiden rajallaan, joten positioiden kasvattaminen on keskeytetty. Voit silti pienentää tai sulkea.';

  @override
  String get hlRejectOracle => 'Hinta on liian kaukana markkinahinnasta.';

  @override
  String amountMinimumInline(String amount) {
    return 'Vähintään $amount';
  }

  @override
  String get salSource => 'Lähde';

  @override
  String get portfolioStatVolume => 'Vaihdettu volyymi';

  @override
  String get portfolioStatTrades => 'Toimeksiannot';

  @override
  String get investingDeposit => 'Talletus sijoituksiin';

  @override
  String get predictionsDeposit => 'Talletus ennusteisiin';

  @override
  String get walletActionsTitle => 'Raha-asiat';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent kokonaismäärästä';
  }

  @override
  String get shareHeaderLabel => 'Lähetä ystävälle';

  @override
  String get bragPositionAction => 'Esittele tätä positiota';

  @override
  String get bragPositionActionSub => 'Kortti tuloksestasi';

  @override
  String get bragPortfolioAction => 'Esittele salkkuasi';

  @override
  String get bragBarLabel => 'Jaa ja leveile';

  @override
  String get bragPortfolioBarLabel => 'Jaa salkku';

  @override
  String get bragPnlBarLabel => 'Jaa voitot';

  @override
  String get bragMyPnl => 'Omat voitot';

  @override
  String bragShareText(String title, String link) {
    return '$title Kutessa $link';
  }

  @override
  String get bragMyPortfolio => 'Oma salkku';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count lisää',
      one: '+$count lisää',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Koodi';

  @override
  String get bragSinceYouBought => 'Ostosta lähtien';

  @override
  String get bragAboutIt => 'Leveile sillä';

  @override
  String get positionShareCardSub => 'Lähetä markkina tai esittele tuloksesi';

  @override
  String get recoverYourAccountTitle => 'Palauta tilisi';

  @override
  String get barNeedAmount => 'Anna summa';

  @override
  String get barNeedLowerAmount => 'Pienennä summaa';

  @override
  String get barNeedRaiseAmount => 'Suurenna summaa';

  @override
  String get barNeedRecipient => 'Lisää vastaanottaja';

  @override
  String get barNeedNetwork => 'Valitse verkko';

  @override
  String get barNeedCoin => 'Valitse kolikko';

  @override
  String get barNeedAddress => 'Liitä osoite';

  @override
  String get barNeedValidAddress => 'Tarkista osoite';

  @override
  String get barNeedTick => 'Jatka rastittamalla ruutu';

  @override
  String get barNeedPin => 'Anna 6-numeroinen PIN-koodisi';

  @override
  String get barNeedPinAgain => 'Anna PIN-koodi uudelleen';

  @override
  String get barNeedPinCreate => 'Luo';

  @override
  String get barNeedName => 'Anna nimi';

  @override
  String get barNeedCode => 'Anna koodi';

  @override
  String get barNeedPhrase => 'Anna 12 sanaasi';

  @override
  String get passkeyChoiceHaveWallet => 'Minulla on jo lompakko';

  @override
  String get startLogIn => 'Kirjaudu sisään';

  @override
  String get logInChoiceDescription => 'Valitse, miten avaat lompakkosi.';

  @override
  String get logInWithWords => 'Käytä 12 sanaasi';

  @override
  String get barNeedPublicKey => 'Liitä julkinen avain';

  @override
  String get barNeedNote => 'Kirjoita muistiinpano';

  @override
  String get barNeedFee => 'Valitse maksu';

  @override
  String get barNeedPrice => 'Haetaan hintaa…';

  @override
  String get barNeedOption => 'Valitse vaihtoehto';

  @override
  String get barNeedWallet => 'Valitse lompakko';

  @override
  String get barNeedCheckAmount => 'Tarkista summa';

  @override
  String get barNeedWait => 'Hetki…';

  @override
  String get searchPredictionsOrManageAi =>
      'Hae ennusteita tai hallitse tekoälyllä';

  @override
  String get searchInvestmentsOrManageAi =>
      'Hae sijoituksia tai hallitse tekoälyllä';

  @override
  String get searchOrManageAi => 'Hae tai hallitse tekoälyllä';

  @override
  String get connectOwnAiTitle => 'Yhdistä oma tekoälysi';

  @override
  String get connectOwnAiSubtitle =>
      'Anna Clauden, ChatGPT:n tai Grokin hallita lompakkoasi';

  @override
  String get financialHubAndSettings => 'Raha-asiat ja asetukset';

  @override
  String get portfolioStatsActive => 'Aktiiviset';

  @override
  String get portfolioStatsHistoric => 'Historia';

  @override
  String get portfolioStatAtStake => 'Panoksena oleva summa';

  @override
  String get portfolioProfitLoss => 'Voitot';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Kasvata long-positiota · $amount',
        'other': 'Kasvata short-positiota · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pienennä long-positiota · $amount',
        'other': 'Pienennä short-positiota · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sulje long-positio',
        'other': 'Sulje short-positio',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Käännä long-positioksi · $amount',
        'other': 'Käännä short-positioksi · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sinulla on long-positio, $size $coin — tämä kasvattaa sitä',
        'other': 'Sinulla on short-positio, $size $coin — tämä kasvattaa sitä',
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
            'Sinulla on long-positio, $size $coin — tämä pienentää sen kokoon $remaining $coin',
        'other':
            'Sinulla on short-positio, $size $coin — tämä pienentää sen kokoon $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sinulla on long-positio, $size $coin — tämä sulkee sen',
        'other': 'Sinulla on short-positio, $size $coin — tämä sulkee sen',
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
            'Sinulla on long-positio, $size $coin — tämä sulkee sen ja avaa short-position, $remainder $coin',
        'other':
            'Sinulla on short-positio, $size $coin — tämä sulkee sen ja avaa long-position, $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positiota kasvatettu',
        'other': 'Short-positiota kasvatettu',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positiota pienennetty · $size $coin',
        'other': 'Short-positiota pienennetty · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positio suljettu',
        'other': 'Short-positio suljettu',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Käännetty long-positioksi · $size $coin',
        'other': 'Käännetty short-positioksi · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Sijoitukset yhteensä';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount siirtymässä kohteeseen $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount palaa kohteesta $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount ei käytettävissä ennen kuin tasapainotus valmistuu';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Saapumassa $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Lisää $amount Dollareihin';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimi: $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Aseta minimi: $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount: $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Lisää $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount alle minimin';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Kasvattaa Long-positiotasi',
        'other': 'Kasvattaa Short-positiotasi',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · maksaa $amount, jos voitat';
  }

  @override
  String get slipMoveFee => 'Siirtomaksu';

  @override
  String get slipMoveFromDollars => 'Siirto Dollareista';

  @override
  String get slipMoveFromBitcoin => 'Siirto Bitcoinista';

  @override
  String get slipMoveFromInvesting => 'Siirto Sijoituksista';

  @override
  String get slipMoveFromPredictions => 'Siirto Ennusteista';

  @override
  String get addMoneyToInvestments => 'Lisää rahaa Dollareihin';

  @override
  String get depositFromSpendingWallet => 'Käyttölompakkosi';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Käyttölompakkosi · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Hae osoite, johon lähettää dollareita';

  @override
  String get portfolioStatOpenPnl => 'Avoimet voitot';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Lähetä $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Siirrä $amount kohteeseen $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered perillä · $remaining jäljellä';
  }

  @override
  String get activityPartlyDone => 'Osittain valmis';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount on yhä tilillä $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return '$amount on kohteessa $balance. Siirrä se Bitcoiniin napauttamalla';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return '$amount on kohteessa $balance. Lähetys ei mennyt läpi';
  }

  @override
  String get usdReceiveDepositNow => 'Talleta nyt';

  @override
  String get usdReceiveFromYourWallet => 'Lompakostasi';

  @override
  String get usdReceiveFromAnotherWallet => 'Toisesta lompakosta tai pörssistä';

  @override
  String get receiveAnotherCrypto => 'Muu krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins ja muita';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first ja $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Lompakkoosi';

  @override
  String get usdWithdrawToAnotherWallet => 'Toiseen lompakkoon tai pörssiin';

  @override
  String get usdWithdrawNow => 'Nosta nyt';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Lisätään $amount Dollareihin';
  }

  @override
  String get slipStepPreparingPrediction => 'Valmistellaan ennustustasi';

  @override
  String get slipStepPreparingOrder => 'Valmistellaan toimeksiantoasi';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Asetetaan $amount vaihtoehdolle $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Avataan $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Kestää odotettua kauemmin. Hetki vielä, melkein valmista.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return '$amount on Dollareissasi. Napauta asettaaksesi.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Lisäys Dollareihin ei onnistunut. Bitcoinisi palaavat.';

  @override
  String get slipFundingPriceMoved => 'Hinta muuttui liian nopeasti.';

  @override
  String get slipFundingRoundClosed =>
      'Tämä kierros sulkeutui ennen kuin rahasi saapuivat.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Hinta muuttui arvoon $price, kun rahasi olivat matkalla.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Tämä kierros päättyi, kun rahasi olivat matkalla. $amount on tililläsi Ennusteet.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return '$amount on tililläsi Ennusteet. Napauta yrittääksesi uudelleen.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return '$amount on tililläsi Sijoita. Napauta yrittääksesi uudelleen.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Lisätään $amount marginaalia kohteeseen $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return '$amount on Dollareissasi. Napauta lisätäksesi marginaalia.';
  }

  @override
  String get positionProtectIt => 'Suojaa se';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Jos $market laskee hintaan $price, tämä positio suljetaan ja menetät $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Jos $market nousee hintaan $price, tämä positio suljetaan ja menetät $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Jos $outcome häviää, menetät $cost; jos se voittaa, saat $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Siirretään $amount tililtä $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Siirretty $amount tililtä $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Siirretään $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Siirretty $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount tililtä $source ei siirtynyt';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Tilin $source reitti on varattu, kuljetaan tilin $via kautta';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Tililtä $source kuljetaan tilin $via kautta';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Tilin $source reitti ei ole käytettävissä, kuljetaan tilin $via kautta';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Liian pieni summa suoraan tililtä $source, kuljetaan tilin $via kautta';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return '$amount on kohteessa $balance. Toimeksianto ei mennyt läpi';
  }

  @override
  String get moneyStepConverting => 'Muunnetaan pUSD:ksi';

  @override
  String get moneyStepConverted => 'Muunnettu pUSD:ksi';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odotetaan, että kaikki saapuu',
      two: 'Odotetaan, että molemmat saapuvat',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaikki saapui',
      two: 'Molemmat saapuivat',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Siirretään $amount1 kohteesta $source1 ja $amount2 kohteesta $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Siirretään $amount $count saldosta';
  }

  @override
  String get moneyStepApproving => 'Hyväksytään käyttö';

  @override
  String get moneyStepApproved => 'Käyttö hyväksytty';

  @override
  String get moneyStepConfirming => 'Vahvistetaan saldoa';

  @override
  String get moneyStepConfirmed => 'Saldo vahvistettu';

  @override
  String get moneyStepCrediting => 'Hyvitetään kaupankäyntisaldoon';

  @override
  String get moneyStepCredited => 'Hyvitetty kaupankäyntisaldoon';

  @override
  String moneyStepBuying(String amount) {
    return 'Siirretään $amount Bitcoiniin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Siirretty $amount Bitcoiniin';
  }

  @override
  String get moneyStepArriving => 'Saapuu tilille Bitcoin';

  @override
  String get moneyStepArrived => 'Saapui tilille Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Lähetetään $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Lähetetty $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Kohteessa $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count/$total perillä';
  }

  @override
  String get moneyJourneyPlaced => 'Tehty!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Palautettu $network-osoitteeseesi $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Siirtääksesi sen käytä MetaMaskin kaltaista lompakkoa samalla palautuslausekkeella.';

  @override
  String get cctpRefundContactSupport =>
      'Siirtääksesi sen ota yhteyttä tukeen.';

  @override
  String get portfolioSectionPnlCharts => 'Voitot';

  @override
  String get portfolioSectionBalances => 'Positiot';

  @override
  String balanceChangePastWeek(String change) {
    return '$change viimeisen viikon aikana';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change viimeisen kuukauden aikana';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change viimeisten 3 kuukauden aikana';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change viimeisen vuoden aikana';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change yhteensä';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change $date lähtien';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Ei muutosta viimeisen viikon aikana';

  @override
  String get balanceNoChangePastMonth =>
      'Ei muutosta viimeisen kuukauden aikana';

  @override
  String get balanceNoChangePast3Months =>
      'Ei muutosta viimeisten 3 kuukauden aikana';

  @override
  String get balanceNoChangePastYear => 'Ei muutosta viimeisen vuoden aikana';

  @override
  String balanceNoChangeSince(String date) {
    return 'Ei muutosta $date lähtien';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Ei muutosta, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Saldosi kehitys näkyy tässä, kun sinulla on bitcoinia';

  @override
  String get balanceChartEmptyDollars =>
      'Saldosi kehitys näkyy tässä, kun sinulla on dollareita';

  @override
  String get chartPeriodPastDay => 'Viime vuorokausi';

  @override
  String get chartPeriodPastWeek => 'Viime viikko';

  @override
  String get chartPeriodPastMonth => 'Viime kuukausi';

  @override
  String get chartPeriodPast3Months => 'Viimeiset 3 kuukautta';

  @override
  String get chartPeriodPastYear => 'Viime vuosi';

  @override
  String get chartPeriodAllTime => 'Koko ajalta';

  @override
  String get chartNoChange => 'Ei muutosta';

  @override
  String get pnlChartNoHistory =>
      'Voittosi näkyvät ensimmäisen position jälkeen.';

  @override
  String get balanceChartNoHistory =>
      'Saldohistoriasi alkaa ensimmäisestä tapahtumastasi.';

  @override
  String get pnlChartEmpty =>
      'Voittosi näkyvät tässä, kun käyt kauppaa tai ennustat';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positiota',
      one: '1 positio',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Sijoitettavissa';

  @override
  String get portfolioNoOpenPositions => 'Ei avoimia positioita';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares osuutta · keskim. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'avaus $price';
  }

  @override
  String get activityOnItsWay => 'Matkalla';

  @override
  String get investingTradfi => 'Perinteiset';

  @override
  String get purchaseShort => 'Osta';

  @override
  String get categoryGroupDiscover => 'Löydä';

  @override
  String get categoryGroupMarkets => 'Markkinat';

  @override
  String get categoryGroupTopics => 'Aiheet';

  @override
  String get categoryGroupTrendingNow => 'Nyt pinnalla';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count markkinaa',
      one: '1 markkina',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Aktiivisimmat';

  @override
  String get categoryStatToday => 'tänään';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. tänään';
  }

  @override
  String categoryAllOf(String group) {
    return 'Kaikki: $group';
  }

  @override
  String get searchHomeMovingNow => 'Liikkeessä nyt';

  @override
  String get searchHomeTrendingPredictions => 'Suositut ennusteet';

  @override
  String get barPickMarketGroup => 'Valitse markkinaryhmä';

  @override
  String get barPickMarketGroupSub => 'tai pyydä Salia etsimään sellainen';

  @override
  String get barShareWithFriends => 'Lähetä ystävälle';

  @override
  String get barShareMarketSub => 'Lähetä markkina tai ennuste';

  @override
  String get barSharePositionSub => 'Lähetä markkina tai positiosi';

  @override
  String get shareTheMarket => 'Lähetä markkina';

  @override
  String get shareTheMarketSub => 'He saavat linkin, josta katsoa sitä';

  @override
  String get shareThisPosition => 'Lähetä tämä positio';

  @override
  String get shareThisPositionSub => 'Markkina ja miten sinulla menee';

  @override
  String get sendThisPrediction => 'Lähetä tämä ennuste';

  @override
  String get sendThisInvestment => 'Lähetä tämä sijoitus';

  @override
  String get sendThisPickSub => 'Valintasi saapuu valmiina tehtäväksi';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Sijoitettu';

  @override
  String get portfolioAvailableLabel => 'Käytettävissä';

  @override
  String get balanceNoHistoryTitle => 'Ei vielä saldohistoriaa';

  @override
  String get balanceNoHistorySub => 'Se alkaa ensimmäisestä tapahtumastasi.';

  @override
  String balanceGoalLevel(int level) {
    return 'Taso $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Nokoset';

  @override
  String get balanceLevelName1 => 'Kute Kolikko';

  @override
  String get balanceLevelName2 => 'Kute Pino';

  @override
  String get balanceLevelName3 => 'Kute Koroke';

  @override
  String get balanceLevelName4 => 'Kute Salkku';

  @override
  String get balanceLevelName5 => 'Kute Holvi';

  @override
  String get balanceLevelName6 => 'Kute Torni';

  @override
  String get balanceLevelName7 => 'Kute Harkot';

  @override
  String get balanceLevelName8 => 'Kute Kasa';

  @override
  String get balanceLevelName9 => 'Kute Kruunu';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Kuten kaavioiden ulkopuolella';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % tavoitteesta $goal';
  }

  @override
  String get balanceGoalsHeading => 'Tavoitteet';

  @override
  String get balanceGoalsTab => 'Tavoitteet';

  @override
  String get balanceLadderTitle => 'Tasot';

  @override
  String balanceLadderFrom(String amount) {
    return 'Alkaen $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Alle $amount';
  }

  @override
  String get balanceGoalNext => 'Seuraava tavoite';

  @override
  String balanceGoalToGo(String amount) {
    return '$amount jäljellä';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Seuraava: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Siirrä $amount dollareihin';
  }

  @override
  String get balanceGoalMovePlain => 'Siirrä dollareihin';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Ohitit $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin ja dollarit yhteensä. Sal esittää, ettei tämä ole mitään.';

  @override
  String get pnlNoHistoryTitle => 'Ei vielä voittoja';

  @override
  String get pnlByVenue => 'Alustoittain';

  @override
  String get portfolioPnlAllVenues => 'Kaikki';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positiota ei ole kaaviossa (historiaa ei saatavilla)',
      one: '1 positio ei ole kaaviossa (historiaa ei saatavilla)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Nousu $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Lasku $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Olet $amount plussalla';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Olet $amount miinuksella';
  }

  @override
  String get portfolioPnlFromClosed => 'Suljetuista positioista';

  @override
  String get portfolioPnlOnOpen => 'Avoimissa positioissa';

  @override
  String get portfolioPnlByProduct => 'Tuotteittain';

  @override
  String get portfolioClosedPositions => 'Suljetut positiot';

  @override
  String get portfolioBrowseInvesting => 'Selaa sijoituskohteita';

  @override
  String get dollarsStartInvesting => 'Aloita sijoittaminen';

  @override
  String get activityFilterTrades => 'Kaupat';

  @override
  String get activityFilterPayouts => 'Voitonmaksut';

  @override
  String get activityFilterTransfers => 'Siirrot';

  @override
  String activityRowClosedLong(String coin) {
    return 'Suljettu · $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Suljettu · $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Toteutunut yhteensä';

  @override
  String get pnlStatUnrealisedAllTime => 'Toteutumaton yhteensä';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Sijoitettu: $venue';
  }

  @override
  String get pnlStatWinRate => 'Voittoprosentti';

  @override
  String get portfolioAllTime => 'Koko ajalta';

  @override
  String get barWhatIsThis => 'Mikä tämä on?';

  @override
  String get barReceiveExplainSub =>
      'Sal kertoo, miten vastaanottaminen toimii';

  @override
  String get barReceiveQuestion =>
      'Selitä tämä vastaanottonäkymä: QR-koodi, Lightning-osoite, Yhdistetty vs Vain Bitcoin vs Vain Lightning, ja mitä ”Hyväksyy myös” tarkoittaa';

  @override
  String get barScannerLabel => 'Mitä voin skannata?';

  @override
  String get barScannerQuestion =>
      'Mitä voin skannata Kuten skannerilla: osoitteita, laskuja, QR-koodeja, ja mitä skannauksen jälkeen tapahtuu?';

  @override
  String get barBackupLabel => 'Miksi varmuuskopioida?';

  @override
  String get barBackupQuestion =>
      'Miksi minun pitäisi varmuuskopioida lompakkoni, mikä palautuslauseke on ja miten säilytän sen turvassa?';

  @override
  String get barReceiptLabel => 'Mitä tässä tapahtui?';

  @override
  String get barReceiptQuestion =>
      'Selitä tämä tapahtumakuitti: mitä siirtyi, kulut, tila ja mitä kukin rivi tarkoittaa';

  @override
  String get barAskSalSub => 'Kysy Salilta tästä näkymästä';

  @override
  String get barMoveMoney => 'Siirrä rahaa';

  @override
  String get barMoveMoneySub => 'kysy Salilta, minne sen pitäisi mennä';

  @override
  String get barAskWhatNext => 'Kysy Salilta, mitä seuraavaksi tapahtuu';

  @override
  String get barAskAboutKute => 'Kysy Salilta Kutesta';

  @override
  String get searchHomeRecent => 'Viimeisimmät';

  @override
  String get searchHomeClear => 'Tyhjennä';

  @override
  String get searchScopeTitle => 'Hakukohde';

  @override
  String get searchShowMore => 'Näytä lisää';

  @override
  String get shareSendToAnyone => 'Lähetä kenelle tahansa';

  @override
  String get shareSendToAnyoneSubtitle => 'Linkki, joka lunastetaan Kutella';

  @override
  String get shareWhoIsItFor => 'Kenelle se on?';

  @override
  String get shareFirstNameHint => 'Etunimi (valinnainen)';

  @override
  String get shareCreateLink => 'Luo linkki';

  @override
  String get shareCreatingLink => 'Luodaan linkkiä';

  @override
  String get shareCreateFailed => 'Linkkiä ei voitu luoda. Yritä uudelleen.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount Bitcoinina';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, lähetin sinulle $amount Kutella. Lunasta se täältä: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Lähetin sinulle $amount Kutella. Lunasta se täältä: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, lähetin sinulle ennusteen Kutessa: $title: $outcome, $amount. Lunasta se: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Lähetin sinulle ennusteen Kutessa: $title: $outcome, $amount. Lunasta se: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, lähetin sinulle sijoituksen Kutessa: $title: $outcome, $amount. Lunasta se: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Lähetin sinulle sijoituksen Kutessa: $title: $outcome, $amount. Lunasta se: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Linkki lähetetty · odottaa, että $name lunastaa';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Linkki lähetetty · odottaa lunastusta';

  @override
  String get shareLinkClaimedReady => 'Lunastettu · valmis lähetettäväksi';

  @override
  String get shareLinkPaid => 'Lähetetty';

  @override
  String get shareLinkCancelled => 'Peruttu';

  @override
  String get shareLinkExpired => 'Vanhentunut';

  @override
  String get shareLinkCancel => 'Peru linkki';

  @override
  String get shareLinkCancelFailed =>
      'Linkkiä ei voitu perua. Yritä uudelleen.';

  @override
  String get shareLinkShareAgain => 'Jaa uudelleen';

  @override
  String get sharePendingLinksTitle => 'Lähettämäsi linkit';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name lunasti $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return '$amount on lunastettu';
  }

  @override
  String get shareClaimedPromptBody =>
      'Lähetä nyt viimeistelläksesi. Varat lähtevät lompakostasi vasta, kun vahvistat.';

  @override
  String get shareSendNow => 'Lähetä nyt';

  @override
  String get shareLater => 'Myöhemmin';

  @override
  String get storageWarningBackupTitle => 'Kirjoita 12 sanaasi muistiin';

  @override
  String get storageWarningBackupBody =>
      'Tämä lompakko on tässä selaimessa. Selain voi poistaa sivuston tiedot, jos et avaa sitä 7 päivään. 12 sanaasi ovat ainoa tapa saada se takaisin.';

  @override
  String get storageWarningHomeScreenTitle => 'Lisää Kute Koti-valikkoon';

  @override
  String get storageWarningHomeScreenBody =>
      'Koti-valikossa Kute säilyttää tietonsa, vaikka et avaisi sitä hetkeen. Avaa Jaa-valikko ja valitse Lisää Koti-valikkoon. Siellä Kute alkaa tyhjänä: napauta Kirjaudu sisään ja syötä 12 sanaasi.';

  @override
  String get storageWarningDockTitle => 'Lisää Kute Dockiin';

  @override
  String get storageWarningDockBody =>
      'Valitse Safarissa Arkisto ja sitten Lisää Dockiin. Silloin Kute avautuu Dockista omana appinaan, erillään Safarista. Se alkaa tyhjänä: valitse Kirjaudu sisään ja syötä 12 sanaasi.';

  @override
  String get shareSendFailed =>
      'Lähetys epäonnistui. Kute kysyy uudelleen, kun se avataan seuraavan kerran.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender lähetti sinulle $amount';
  }

  @override
  String get claimSomeone => 'Joku';

  @override
  String claimMarketLine(String market) {
    return 'ennusteeseen: $market';
  }

  @override
  String get claimButton => 'Lunasta';

  @override
  String get claimClaiming => 'Lunastetaan';

  @override
  String get claimOnItsWay => 'Matkalla';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Se saapuu, kun $sender avaa Kuten.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender lähetti sinulle ennusteen';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender lähetti sinulle sijoituksen';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Odotetaan, että $sender lähettää sen';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount on nyt Dollareissasi';
  }

  @override
  String get claimPlacePrediction => 'Tee ennuste';

  @override
  String get claimPlaceInvestment => 'Tee sijoitus';

  @override
  String get claimOpenMarket => 'Avaa markkina';

  @override
  String get claimAlreadyClaimed => 'Tämä linkki on jo lunastettu.';

  @override
  String get claimExpired => 'Tämä linkki on vanhentunut.';

  @override
  String get claimUnavailable => 'Tämä linkki ei ole käytettävissä.';

  @override
  String get claimFailed => 'Lunastus epäonnistui. Yritä uudelleen.';

  @override
  String get claimNeedsWallet =>
      'Lompakkoasi valmistellaan vielä. Yritä hetken päästä uudelleen.';

  @override
  String get shareMarketShareLink => 'Lähetä linkki';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Katso tämä Kutessa: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance %:n todennäköisyys';
  }

  @override
  String get sendRecipientSearchHint => 'Nimi, puhelin tai kryptoosoite';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nimi tai kryptoosoite';

  @override
  String get sendMoveToYourDollars => 'Siirrä Dollareihisi';

  @override
  String get sendMoveToYourBitcoin => 'Siirrä Bitcoiniisi';

  @override
  String sendWhatTitle(String name) {
    return 'Vastaanottaja: $name';
  }

  @override
  String get sendWhatSubtitle => 'Mitä lähetät?';

  @override
  String get sendWhatGift => 'Ennuste tai sijoitus';

  @override
  String get sendDollarsTitle => 'Lähetä dollareita';

  @override
  String sendCoinTitle(String coin) {
    return 'Lähetä $coin';
  }

  @override
  String get sendContacts => 'Yhteystiedot';

  @override
  String get sendToAFriend => 'Lähetä ystävälle';

  @override
  String get sendToAFriendSub => 'Lunastus Kutella, lompakkoa ei tarvita';

  @override
  String get sendDollarsToAFriend => 'Lähetä dollareita ystävälle';

  @override
  String get sendSomeoneElse => 'Joku muu';

  @override
  String get sendAllowContactsInSettings => 'Salli yhteystiedot asetuksissa';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute voi näyttää vain sallimasi yhteystiedot';

  @override
  String get sendNoContactsMatch => 'Ei osuvia yhteystietoja';

  @override
  String get sendContactsSearchHint => 'Hae yhteystietoja';

  @override
  String get sendContactsSeeYours => 'Näytä yhteystietosi';

  @override
  String get sendContactsSeeYoursSub => 'Lähetä ystäville puhelinluettelostasi';

  @override
  String sendLinkToPhone(String phone) {
    return 'Lähetä linkki numeroon $phone';
  }

  @override
  String get sendBadgeKute => 'Käyttää Kutea';

  @override
  String get sendBadgeLightning => 'Lightning-osoite';

  @override
  String get usdReceiveFromYourBitcoin => 'Bitcoinistasi';

  @override
  String get receiveFromYourDollars => 'Dollareistasi';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount Dollareissa';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin ja Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Ei $network-osoite';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Lähetä ennuste tai sijoitus';

  @override
  String get sendPickMarketSub => 'Hae markkina ja valitse sitten puoli';

  @override
  String get sendPickMarketSearchHint => 'Hae ennusteista ja sijoituksista';

  @override
  String get sendPickMarketNoResults => 'Ei osumia';

  @override
  String get sendPickSideSub => 'Valitse puoli, jonka he saavat';

  @override
  String get shareSendAgainWhatsApp => 'Lähetä uudelleen WhatsAppilla';

  @override
  String get shareSendAgainSms => 'Lähetä uudelleen tekstiviestillä';

  @override
  String get sendToLabel => 'Vastaanottaja';

  @override
  String get predictionsChance => 'todennäköisyys';

  @override
  String get actionSoon => 'Pian';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Osta dollareita';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Tämä salasanojen hallinta ei voi säilyttää Kute-lompakkoasi';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Se ei tue avainta, jota Kute tarvitsee, joten mitään ei luotu.';

  @override
  String get passkeyPrfUseApplePasswords => 'Käytä Applen Salasanat-appia';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Käytä Google Password Manageria';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Valitse Salasanat, kun sitä kysytään';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Valitse Google Password Manager, kun sitä kysytään';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Käytä sen sijaan palautuslauseketta';

  @override
  String get passkeyPrfTryAgain => 'Yritä uudelleen';

  @override
  String get passkeyPrfSignInTitle =>
      'Tämä salasanojen hallinta ei palauttanut Kute-avaintasi';

  @override
  String get passkeyPrfSignInBody =>
      'Mitään ei muutettu. Yritä uudelleen ja valitse salasanojen hallinta, jossa Kute-avainkoodisi on.';

  @override
  String get passkeyPrfRestoreBody =>
      'Se ei tue avainta, jota Kute tarvitsee lompakkosi avaamiseen. Palauta sen sijaan palautuslausekkeellasi.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Palauta palautuslausekkeellasi';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Toimii Applen Salasanat-apin kanssa';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Toimii Google Password Managerin kanssa';

  @override
  String get sendRecipientSendingTo => 'Vastaanottaja';

  @override
  String get sendRecipientChange => 'Vaihda';

  @override
  String get sendOtherContacts => 'Muut yhteystiedot';

  @override
  String get chartSheetTitle => 'Kaavio';

  @override
  String get chartIndEmaNote => 'Lyhyen aikavälin trendi, kääntyy nopeasti';

  @override
  String get chartIndBb => 'Bollinger-nauhat';

  @override
  String get chartIndBbNote => 'Kuinka paljon hinta yleensä heiluu';

  @override
  String get chartIndRsiNote => 'Onko osto tai myynti ylivenytetty';

  @override
  String get chartIndMacdNote => 'Momentum kääntyy ylös tai alas';

  @override
  String get chartIndVwapNote =>
      'Keskimääräinen maksettu hinta volyymilla painotettuna';

  @override
  String get chartIndVolumeNote =>
      'Kuinka paljon kullakin jaksolla vaihdettiin';

  @override
  String get chartReset => 'Palauta';

  @override
  String chartPaneLimit(String name) {
    return '$name pois päältä: kaavion alle mahtuu kaksi';
  }

  @override
  String get chartToolCursor => 'Osoitin';

  @override
  String get chartToolHorizontalLine => 'Vaakaviiva';

  @override
  String get chartToolPriceLine => 'Hintaviiva';

  @override
  String get chartPriceLines => 'Hintaviivat';

  @override
  String get chartPriceLineNew => 'Uusi viiva';

  @override
  String get chartPriceLineNewNote => 'Tarkistetaan vain, kun Kute on auki';

  @override
  String get chartPriceLineAbove => 'Hinnan yläpuolella';

  @override
  String get chartPriceLineBelow => 'Hinnan alapuolella';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Saavutettu $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin saavutti hinnan $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Sinulla on $count hintaviivaa. Poista yksi, jotta voit lisätä uuden.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Se on nykyinen hinta. Valitse taso sen ylä- tai alapuolelta.';

  @override
  String get chartPriceLineTooFar =>
      'Se on liian kaukana hinnasta. Valitse lähempi taso.';

  @override
  String get chartPriceLineRemoveTitle => 'Poistetaanko tämä hintaviiva?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin hintaan $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Poista';

  @override
  String get chartMoreTools => 'Lisää';

  @override
  String get chartColor => 'Väri';

  @override
  String get chartBlueColor => 'Sininen';

  @override
  String get chartLineSolid => 'Yhtenäinen viiva';

  @override
  String get chartLineDashed => 'Katkoviiva';

  @override
  String get chartExtendLine => 'Jatka oikealle';

  @override
  String get chartLock => 'Lukitse';

  @override
  String get chartUnlock => 'Avaa lukitus';

  @override
  String get chartDuplicate => 'Monista';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Napauta ensimmäistä pistettä: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Napauta nyt toista pistettä.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool pysyy valittuna. Lopeta napauttamalla sitä.';
  }

  @override
  String get chartHintLocked => 'Lukittu. Avaa lukitus siirtääksesi.';

  @override
  String get chartHintPickToolKeep =>
      'Valitse työkalu. Kaksoisnapauta pitääksesi sen valittuna.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Kaupankäynti: $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, jolla käydään kauppaa alustalla $venue Hyperliquidin kautta.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, jolla käydään kauppaa Hyperliquidissa.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'kryptotokenin perpetuaalinen sopimus';

  @override
  String get hlAboutKindStockPerp =>
      'osakkeeseen sidottu perpetuaalinen sopimus';

  @override
  String get hlAboutKindCommodityPerp =>
      'hyödykkeeseen sidottu perpetuaalinen sopimus';

  @override
  String get hlAboutKindIndexPerp => 'indeksiin sidottu perpetuaalinen sopimus';

  @override
  String get hlAboutKindFxPerp => 'valuuttaparin perpetuaalinen sopimus';

  @override
  String get hlAboutKindPreIpoPerp =>
      'yksityisen yhtiön perpetuaalinen sopimus ennen sen listautumista';

  @override
  String get hlAboutKindRatesPerp => 'korkoon sidottu perpetuaalinen sopimus';

  @override
  String get hlAboutKindPerp => 'perpetuaalinen sopimus';

  @override
  String get hlAboutKindSpot => 'spot-tokeni';

  @override
  String get hlAboutKindStockSpot => 'osaketta seuraava spot-tokeni';

  @override
  String get hlAboutKindCommoditySpot => 'hyödykettä seuraava spot-tokeni';

  @override
  String get hlAboutKindIndexSpot => 'indeksiä seuraava spot-tokeni';

  @override
  String get receiptAskWhatHappened => 'Mitä tässä tapahtui?';

  @override
  String receiptCardOnSide(String side) {
    return 'Valintani: $side';
  }

  @override
  String get receiptCardEntryChance => 'Todennäköisyys, kun tulin mukaan';

  @override
  String get receiptCardCashedOut => 'Kotiutettu';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Myyty hintaan $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Ei tällä kertaa';

  @override
  String get receiptCardPaidOut => 'Maksettu';

  @override
  String get receiptCardMoved => 'Siirretty';

  @override
  String get receiptEdgeNoBank => 'Yksikään pankki ei vahingoittunut.';

  @override
  String get receiptEdgeSentNext => 'Lähetetty. Seuraava.';

  @override
  String get receiptEdgeLanded => 'Perillä. Ei lomakkeita.';

  @override
  String get receiptEdgeIncoming => 'Tulossa. Kärsivällisyys on ominaisuus.';

  @override
  String get receiptEdgeMoved => 'Samat rahat. Parempi paikka.';

  @override
  String get receiptEdgeStacked => 'Vähän lisää kasaan.';

  @override
  String get receiptEdgeTookSome => 'Otin vähän pöydältä.';

  @override
  String get receiptEdgeLockedIn => 'Lukittu. Nyt odotetaan.';

  @override
  String get receiptEdgeOnRecord => 'Minun ennusteeni. Virallisesti.';

  @override
  String get receiptEdgeTookWin => 'Otin voiton ja lähdin.';

  @override
  String get receiptEdgeCutIt => 'Katkaisin. Eteenpäin.';

  @override
  String get receiptEdgeInAndOut => 'Sisään ja ulos.';

  @override
  String get receiptEdgeWrongToday => 'Tänään väärin. Huomenna uudestaan.';

  @override
  String get receiptEdgeLesson => 'Oppirahat maksettu täysin.';

  @override
  String get receiptEdgeCollected => 'Ennustin. Kotiutin.';

  @override
  String get receiptEdgeOpened => 'Mukana. Nyt on markkinan vuoro.';

  @override
  String get receiptResult => 'Tulos';

  @override
  String get categoryFilterPrompt => 'Suodata';

  @override
  String activityPaidFrom(String source) {
    return 'Maksettu tililtä $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Maksettu tileiltä $first ja $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Seuraava · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset ylös vai alas · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset ylös vai alas · $minutes min';
  }

  @override
  String get sendFrequent => 'Usein käytetyt';

  @override
  String get sendAllContacts => 'Kaikki yhteystiedot';

  @override
  String get shareCardReadyTitle => 'Korttisi on valmis';

  @override
  String shareCardToday(String change) {
    return '$change tänään';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, sinulle';
  }

  @override
  String get shareCardForYou => 'Sinulle';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, vinkki sinulle';
  }

  @override
  String get shareCardPickForYou => 'Vinkki sinulle';

  @override
  String get shareCardInvestmentForYou => 'Sijoitus sinulle';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, sijoitus sinulle';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome voittaa';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'bitcoinina · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Lunasta Kutessa';

  @override
  String get shareEdgeStockEarly => 'Jotkut ostavat ennen otsikoita.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Nousua $change. Ole hyvä.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Mitäs minä sanoin.';
  }

  @override
  String get shareEdgeStockDiscount => 'Alennus, ei katastrofi.';

  @override
  String get shareEdgeStockPanic => 'Ostan, kun sinä panikoit.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance sanoo, että olen etuajassa, en väärässä.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance joukosta on väärässä.';
  }

  @override
  String get shareEdgePredictionDare => 'Valitse toinen puoli. Uskallatko.';

  @override
  String get shareEdgePredictionPolitics =>
      'Mielipidemittaukset ovat mielipiteitä. Tämä on rahaa.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome tai ei mitään.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Käytä viisaasti. Tai älä.';

  @override
  String get shareEdgeMoneyFlex => 'Pidä tätä flexinä.';

  @override
  String get shareEdgeMoneyBitcoin => 'Ilmaista bitcoinia. Harvinainen näky.';

  @override
  String get shareEdgeBragPattern => 'Ei tuuria. Kuvioiden tunnistusta.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount sillä aikaa kun skrollasit.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Pahasti miinuksella, silti kaupoilla.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Luonteenkasvatusta, $amount kerrallaan.';
  }

  @override
  String get shareEdgePatience => 'Kärsivällisyys on positio.';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcome: todennäköisyys';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount: $outcome';
  }

  @override
  String get bragMyPosition => 'Oma positio';

  @override
  String get shareCardOutcomeYes => 'Kyllä';

  @override
  String get shareCardOutcomeNo => 'Ei';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, nousua tänään $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, laskua tänään $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implisiittinen hinta $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price tynnyriltä';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price unssilta';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: markkinoiden mukaan $chance todennäköisyys';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Markkinoiden mukaan $chance todennäköisyys';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Suosikki: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Suosikki: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: voiton todennäköisyys $chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance todennäköisyys, että se tapahtuu';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: todennäköisyys $chance';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance todennäköisyys, että se tapahtuu';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: todennäköisyys $chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance sanoo kyllä';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance sanoo ei';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: todennäköisyys $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, ystävä lähetti sinulle';
  }

  @override
  String get claimCardFromFriend => 'Ystävä lähetti sinulle';

  @override
  String claimCardPickNamed(String name) {
    return '$name, ystävä lähetti sinulle vinkin';
  }

  @override
  String get claimCardPick => 'Ystävä lähetti sinulle vinkin';

  @override
  String get claimCardTapClaim => 'Se on sinun. Napauta Lunasta.';

  @override
  String get bragWonCaps => 'Sanoinhan';

  @override
  String bragWonFrom(String entry) {
    return 'Voitto hinnasta $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Maksoin $paid · Sain $payout';
  }

  @override
  String get bragWonAction => 'Leveile tällä voitolla';

  @override
  String get bragEdgeWonReceipts => 'Ratkaistu. Kuitit liitteenä.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Sisään hintaan $entry. Vanheni hyvin.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount siitä, että olin oikeassa.';
  }

  @override
  String get challengeToggle => 'Haasta';

  @override
  String get challengeToggleSub => 'Haasta valitsemaan toinen puoli';

  @override
  String get challengeCaps => 'Haastan sinut';

  @override
  String challengeCapsNamed(String name) {
    return '$name, haastan sinut';
  }

  @override
  String get challengeCapsRecipient => 'Ystävä haastaa sinut';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, haaste sinulle';
  }

  @override
  String get challengeMySide => 'Minun puoleni';

  @override
  String get challengeFriendSide => 'Ystävän puoli';

  @override
  String get challengeYourSide => 'Sinun puolesi?';

  @override
  String challengeStake(String amount) {
    return '$amount pelattavaksi, minä tarjoan';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Valitsin $side. Väärin? Valitse toinen puoli.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Sanon $side. Uskallatko vastaan?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Todista, että olen väärässä.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Valintani on $side. Sinun vuorosi.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Ei ehtoja. Tarkistin.';

  @override
  String get shareEdgeMoneyMakeItText => 'Rahaa, mutta tekstiviestinä.';

  @override
  String get shareEdgeMoneyLowBar => 'Nopeampi kuin pankki. Matala rima.';

  @override
  String get shareEdgeMoneyNoForms => 'Ei lomakkeita. Ei jutustelua.';

  @override
  String get shareEdgeMoneyActNatural => 'Yllätys. Käyttäydy normaalisti.';

  @override
  String get shareEdgeMoneyInAdvance => 'Ole hyvä. Etukäteen.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, ei kysymyksiä.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Lahja. Ei laina. Luultavasti.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Älä tuhlaa kaikkea kerralla.';

  @override
  String get shareEdgeMoneyGetUsed => 'Älä totu tähän.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Rakkaudella. Ja pienellä egolla.';

  @override
  String get shareEdgeMoneyNoBank => 'Pankilta ei kysytty.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Käsittele kärsivällisesti.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Kasaa vastuullisesti.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Luento ei sisälly.';

  @override
  String get shareEdgeMoneyTinySats => 'Pieniä satseja. Suuri vastuu.';

  @override
  String get shareEdgeMoneySameDollars => 'Digidollarit. Samat dollarit.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Käteistä, ilman kirjekuorta.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollareita. Ei lentokentän kurssia.';

  @override
  String get shareEdgePickScreenshot => 'Valintani. Ota kuvakaappaus.';

  @override
  String get shareEdgePickSaidFirst => 'Arkistoon: minä sanoin ensin.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Lopullinen vastaus.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Ei neuvo. Vain vahva mielipide.';

  @override
  String get shareEdgePickDidReading => 'Tein kotiläksyt. Melkein.';

  @override
  String get shareEdgePickToldYouSo => 'Tämä talteen. Mitäs minä sanoin.';

  @override
  String get shareEdgePickConviction => 'Vakaumus pukee minua.';

  @override
  String get shareEdgePickNotFree => 'Mielipiteet ovat ilmaisia. Tämä ei.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount sanoo: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Vähän draamaa. Paljon vakaumusta.';

  @override
  String get shareEdgePickInsufferable => 'Jos tämä osuu, olen sietämätön.';

  @override
  String get shareEdgePickRevolutionary => 'Valitsin suosikin. Mullistavaa.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance samaa mieltä. Fiksua porukkaa.';
  }

  @override
  String get shareEdgePickSafePick => 'Varma valinta. Silti valinta.';

  @override
  String get shareEdgePickWithOdds => 'Menin lukujen mukaan. Järkyttävää.';

  @override
  String get shareEdgePickOnPurpose => 'Altavastaaja. Tarkoituksella.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Vain $chance näkee sen. Sopii minulle.';
  }

  @override
  String get shareEdgePickLongShot => 'Kaukolaukaus. Lyhyt selitys.';

  @override
  String get shareEdgePickContrarian => 'Vastarannan kiiski, ei sekaisin.';

  @override
  String get shareEdgeTopicDebates => 'Väittelyt ovat melua. Luvut eivät.';

  @override
  String get shareEdgeTopicCoach => 'Tänään kaikki ovat valmentajia.';

  @override
  String get shareEdgeTopicVolatility => 'Volatiliteetti kuuluu hintaan.';

  @override
  String get shareEdgeTopicMinutes => 'Lue pöytäkirjat. Kaikki.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Valitse puoli. Tai seuraa sivusta.';

  @override
  String get shareEdgeMarketHasOdds => 'Mielipide on ilmainen. Tässä on luvut.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Jokainen on ekspertti. Tulokseen asti.';

  @override
  String get shareEdgeMarketGroupChat => 'Ryhmächat, tässä luvut.';

  @override
  String get shareEdgeMarketHotTakes => 'Kuumat näkemykset? Luvut liitteenä.';

  @override
  String get shareEdgeMarketJustMarket => 'Ei neuvo. Vain markkina.';

  @override
  String get shareEdgeMarketOddsMove => 'Luvut liikkuvat. Kysymys ei.';

  @override
  String get shareEdgeMarketYourCall => 'Sinun valintasi. Ei paineita.';

  @override
  String get shareEdgeMarketDiscuss => 'Keskustelkaa. Rauhallisesti.';

  @override
  String get shareEdgeMarketWhereLand => 'Mihin sinä päädyt?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance sanoo: $side. Keskustelkaa.';
  }

  @override
  String get shareEdgeMarketHarder => 'Kyllä vai ei. Vaikeampaa kuin luulisi.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Yksi kysymys. Kaksi vastausta.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance ei ole tae.';
  }

  @override
  String get shareEdgeMarketFeelings =>
      'Helppo kysymys. Monimutkaiset tunteet.';

  @override
  String get shareEdgeMarketLikely => 'Todennäköinen ei ole varma.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader johtaa. Kisa on yhä auki.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance ei ole kruunajaiset.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Käyrä: $leader. Historia: odota hetki.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Tänään kärjessä. Kysy huomenna.';

  @override
  String get shareEdgeMarketCrowdedField => 'Paljon ehdokkaita. Yksi vastaus.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Pysy kuulolla.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Johto ei ole voitto.';

  @override
  String get shareEdgeMarketNotSureThing => 'Suosikki, ei varma nakki.';

  @override
  String get shareEdgeMarketUpsets => 'Altavastaajat voittavat. Suosikit myös.';

  @override
  String get shareEdgeMarketGameDecides => 'Peli ratkaisee. Eivät kommentit.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Luvut eivät pelaa ottelua.';

  @override
  String get shareEdgeMarketScoreboard => 'Puhetta nyt. Tulostaulu myöhemmin.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Anna tulla.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Valintani: $side. Olet varoitettu.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Puhe on halpaa. Valitse puoli.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Pelottaako? Ymmärrettävää.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Ellet tiedä paremmin.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return '$side. Sinun vuorosi olla väärässä.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, enkä pyydä anteeksi.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return '$side minulle. Toinen puoli sinulle.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Vakuuta minut muusta.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Nähdään, kun se ratkeaa.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Valitsin $side. Tuo todisteet.';
  }

  @override
  String get shareEdgeStockJustChart => 'Ei neuvo. Vain käyrä.';

  @override
  String get shareEdgeStockFeelings => 'Käyrä ei välitä tunteista.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Olet ehkä kuullut siitä.';
  }

  @override
  String get shareEdgeStockActNormal => 'Vihreä päivä. Käyttäydy normaalisti.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Rauhoitu. Se on vain $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'En sano, että tiesin. Mutta tiesin.';

  @override
  String get shareEdgeStockTomorrow => 'Tänään nousua. Huomisesta en vastaa.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name. Vihreä pukee.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Käyrä nousee. Ego pysyy.';

  @override
  String get shareEdgeStockDontClap => 'Älä taputa. Katso vain.';

  @override
  String get shareEdgeStockDoubleDigits => 'Kaksinumeroinen. Sallittakoon.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Ylös $change. Shorttaajat, kaikki ok?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Punainen päivä. Tyyni kuin aina.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Laskua $change. Katso isoa kuvaa.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Laskuja sattuu. Paniikki on valinnaista.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Laskua $change. Hahmon kasvua.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Notkahdus, ei juonenkäänne.';

  @override
  String get shareEdgeStockStillHere => 'Tänään alas. Yhä täällä.';

  @override
  String get shareEdgeStockAsIntended => 'Volatiliteetti toimii kuten pitää.';

  @override
  String get shareEdgeStockBadDay => 'Jokaisella käyrällä on huono päivä.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Laskua $change. Hengitä syvään.';
  }

  @override
  String get shareEdgeStockRiveting => 'Mitään ei tapahtunut. Jännittävää.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Tasaista. Tylsyys on aliarvostettua.';

  @override
  String get shareEdgeStockSideways => 'Sivuttain on myös suunta.';

  @override
  String get shareEdgeStockSuspicious => 'Ei draamaa tänään. Epäilyttävää.';

  @override
  String get shareEdgeStockNap => 'Käyrä otti nokoset.';

  @override
  String get shareEdgeStockPaintDry => 'Maalin kuivumista, ammattimaisesti.';

  @override
  String get shareEdgeStockUnchanged => 'Ennallaan. Huoletta.';

  @override
  String get shareEdgeStockShortUnbothered => 'Shortissa ja huoletta.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Kaikki ei nouse.';

  @override
  String get shareEdgeStockGravity => 'Painovoimakin on strategia.';

  @override
  String get shareEdgeStockShortHype => 'Shorttaan hypeä. Kohteliaasti.';

  @override
  String get shareEdgeStockShortContrarian =>
      'Vastarannan kiiski, käyrän kanssa.';

  @override
  String get shareEdgeStockFlipSide => 'Jonkun on otettava toinen puoli.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Laskua $change. Kuten suunniteltu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Tänään nousua. Jaksan odottaa.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Hiljaa vihreällä.';

  @override
  String get shareEdgeBragGreenSuits => 'Vihreä pukee minua.';

  @override
  String get shareEdgeBragCopyMe => 'Selittäisin, mutta matkisit minua.';

  @override
  String get shareEdgeBragHumbleWorking => 'Nöyrä? Työn alla.';

  @override
  String get shareEdgeBragNotVibes => 'Tuloksia, ei fiiliksiä.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'En yllättynyt. Lievästi tyytyväinen.';

  @override
  String get shareEdgeBragNotAPromise => 'Mennyt tuotto. Ei lupaus.';

  @override
  String get shareEdgeBragBeforeItChanges =>
      'Kuvakaappaus ennen kuin se muuttuu.';

  @override
  String get shareEdgeBragMainCharacter => 'Päähenkilön energiaa.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Nyt olen sietämätön.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Tämä olen minä rauhallisena.';

  @override
  String get shareEdgeBragAllegedly => 'Iso luku. Pieni ego. Väitetysti.';

  @override
  String get shareEdgeBragStillAWin => 'Pieni voitto. Silti voitto.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rooma ei syntynyt päivässä.';
  }

  @override
  String get shareEdgeBragModest => 'Vaatimaton. Kuten minä.';

  @override
  String get shareEdgeBragHumbled => 'Väliaikaisesti nöyrtynyt.';

  @override
  String get shareEdgeBragRedPhase => 'Punainen on vaihe.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Miinusta $amount. Opit kaupan päälle.';
  }

  @override
  String get shareEdgeBragNotOut => 'Alhaalla, ei ulkona.';

  @override
  String get shareEdgeBragGrowth => 'Julkaisen tappioni. Kasvua.';

  @override
  String get shareEdgeBragHumbleEra => 'Elän nöyrää kautta.';

  @override
  String get shareEdgeBragOnTheChin => 'Otin iskun leukaan. Tyylikkäästi.';

  @override
  String get shareEdgeBragNotMyBest => 'Ei parhaani. Ei viimeiseni.';

  @override
  String get shareEdgeBragDignified => 'Punaista, mutta arvokkaasti.';

  @override
  String get shareEdgeBragTuition => 'Tappiot ovat oppirahoja.';

  @override
  String get shareEdgeBragNetCalm => 'Netto nolla. Netto rauha.';

  @override
  String get shareEdgeBragBalanced => 'Tasan. Täydellisessä tasapainossa.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Ei voittoa. Ei tappiota. Ei paniikkia.';

  @override
  String get shareEdgeBragUndefeated => 'Nollatulos on voittamaton.';

  @override
  String get shareEdgeBragWithStyle => 'Sivuttain, tyylillä.';

  @override
  String get shareEdgeBragSharedAnyway => 'Ei mitään nähtävää. Jaoin silti.';

  @override
  String get shareEdgeBragSteadyHands => 'Suora viiva. Vakaat kädet.';

  @override
  String get shareEdgeBragBlinked => 'Markkina räpäytti. Minä en.';

  @override
  String get shareEdgeBragEvenTemper => 'Tasainen. Kuten luonteeni.';

  @override
  String get shareEdgeBragNoDrama => 'Nolla draamaa. Nolla muutosta.';

  @override
  String get bragEdgeWonToldPolitely => 'Mitäs sanoin. Kohteliaasti.';

  @override
  String get bragEdgeWonNormal => 'Olin oikeassa. Pysyn silti normaalina.';

  @override
  String get bragEdgeWonMyFavour => 'Ratkesi minun edukseni.';

  @override
  String get bragEdgeWonPaysSometimes => 'Oikeassa oleminen kannattaa. Joskus.';

  @override
  String get bragEdgeWonAgreed => 'Markkina oli samaa mieltä. Lopulta.';

  @override
  String get bragEdgeWonMySide => 'Minun puoleni piti.';

  @override
  String get bragEdgeWonThenPayout => 'Kärsivällisyys, sitten tilitys.';

  @override
  String get bragEdgeWonNoNotes => 'Ei huomautettavaa.';

  @override
  String get bragEdgeWonFutureSelf => 'Kuvakaappaus tulevalle itselleni.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Etuajassa. Sitten oikeassa.';

  @override
  String get bragEdgeWonCollecting => 'Kotiutan hiljaa.';

  @override
  String get bragEdgeWonNotSurprised => 'Esittäisin yllättynyttä. En ole.';

  @override
  String get receiptEdgeSentNoHold => 'Lähetetty. Ei jonotusmusiikkia.';

  @override
  String get receiptEdgeSentBeforeBank => 'Valmis ennen kuin pankki aukesi.';

  @override
  String get receiptEdgeSentDrama => 'Raha liikkui. Draama ei.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunteja, ei pankkipäiviä.';

  @override
  String get receiptEdgeSentThankLater => 'Lähetetty. Kiitä myöhemmin.';

  @override
  String get receiptEdgeSentEfficient => 'Antelias ja tehokas.';

  @override
  String get receiptEdgeSentOneTap => 'Yksi napautus. Ei lomakkeita.';

  @override
  String get receiptEdgeSentPaidUp => 'Maksettu. Eteenpäin.';

  @override
  String get receiptEdgeSentAdult => 'Hoidettu. Kuin aikuinen.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, poissa sekunneissa.';
  }

  @override
  String get receiptEdgeSentSaga => 'Rahan lähetys ei ole mikään saaga.';

  @override
  String get receiptEdgeReceivedCasual => 'Rahaa tuli. Esitän rentoa.';

  @override
  String get receiptEdgeReceivedNoted =>
      'Vastaanotettu. Huomioitu. Arvostettu.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount rikkaampi. Silti rento.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Perillä ennen kiitosviestiä.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Raha tuli. Mieli nousi.';

  @override
  String get receiptEdgeReceivedGrace => 'Vastaanotettu arvokkaasti.';

  @override
  String get receiptEdgeReceivedAskTwice =>
      'Ei tarvinnut edes pyytää kahdesti.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Ylimääräinen palkkapäivä.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Perillä. Ei pankkia välissä.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Otan vastaan kehuja ja siirtoja.';

  @override
  String get receiptEdgeIncomingAlmost =>
      'Melkein perillä. Älä hengitä niskaan.';

  @override
  String get receiptEdgeIncomingLoading => 'Latautuu. Pysy rauhallisena.';

  @override
  String get receiptEdgeIncomingRefreshing => 'Tulossa. Päivittäminen ei auta.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Se on tulossa. En tarkistele.';

  @override
  String get receiptEdgeIncomingPending =>
      'Odottaa. Kuten useimmat hyvät asiat.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Matkalla. Kärsivällisyys päällä.';

  @override
  String get receiptEdgeIncomingSnacks => 'Matkalla. Eväät eivät sisälly.';

  @override
  String get receiptEdgeIncomingMinute => 'Hyvää kannattaa odottaa.';

  @override
  String get receiptEdgeIncomingMotion => 'Raha liikkeessä.';

  @override
  String get receiptEdgeIncomingWatched => 'Vahdittu siirto ei koskaan saavu.';

  @override
  String get receiptEdgeMovedFurniture => 'Järjestelen huonekaluja.';

  @override
  String get receiptEdgeMovedDidntLose => 'Siirsin. En hukannut.';

  @override
  String get receiptEdgeMovedPockets => 'Vasen tasku, oikea tasku.';

  @override
  String get receiptEdgeMovedRelocated => 'Raha, uudessa osoitteessa.';

  @override
  String get receiptEdgeMovedNewRoom => 'Sama omistaja. Uusi huone.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Kotitöitä, mutta rahalle.';

  @override
  String get receiptEdgeMovedShuffle => 'Strateginen siirto.';

  @override
  String get receiptEdgeMovedGrownUp => 'Siirrän rahaa kuin aikuinen.';

  @override
  String get receiptEdgeMovedOrganised => 'Järjestyksessä. Hetken.';

  @override
  String get receiptEdgeMovedTidying => 'Siivoilen vain.';

  @override
  String get receiptEdgeMovedAllocating => 'Allokoin. Hyvin rauhallisesti.';

  @override
  String get receiptEdgeBoughtOverthink => 'En miettinyt liikaa.';

  @override
  String get receiptEdgeBoughtPile => 'Lisää kasaan.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Hiljaista kerryttämistä.';

  @override
  String get receiptEdgeBoughtToldNoOne =>
      'En kertonut kenellekään. Tähän asti.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Ostan, en ajoita.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount vakaumusta.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Ensin osta. Sitten odota.';

  @override
  String get receiptEdgeBoughtNoise => 'Ostan. Ohitan melun.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Ostettu. Takaisin päivän pariin.';

  @override
  String get receiptEdgeBoughtShoes => 'Jotkut ostavat kenkiä.';

  @override
  String get receiptEdgeSoldKeptCool => 'Myin vähän. Pidin pään kylmänä.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Vaihdettu. Ei kaduta. Vielä.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Myyty. En katso hintaa enää.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviditeetti hankittu.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Otin rahat. Jätin draaman.';

  @override
  String get receiptEdgeSoldSleeping => 'Myyty. Uni maittaa.';

  @override
  String get receiptEdgeSoldCashPosition => 'Käteinenkin on positio.';

  @override
  String get receiptEdgeSoldDeliberately =>
      'Siirsin käteiseen. Tarkoituksella.';

  @override
  String get receiptEdgeSoldPressed => 'Myyntinappi: painettu. Rauhassa.';

  @override
  String get receiptEdgeSoldLittleCash => 'Vähän käteistä ei ole pahitteeksi.';

  @override
  String get receiptEdgePredictedCommitted => 'Sitoutunut. Enimmäkseen.';

  @override
  String get receiptEdgePredictedHardPart => 'Odottaminen on se vaikea osa.';

  @override
  String get receiptEdgePredictedSkin => 'Mielipide, nyt omalla rahalla.';

  @override
  String get receiptEdgePredictedNails => 'Tehty. Kynnet ehjinä.';

  @override
  String get receiptEdgePredictedTookSide => 'Valitsin puolen. Pysyin tyynenä.';

  @override
  String get receiptEdgePredictedJustMySide => 'Ei neuvo. Vain minun puoleni.';

  @override
  String get receiptEdgePredictedResolution => 'Nähdään, kun se ratkeaa.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount: $side. Siinä koko postaus.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Sisään. Ylös. Ulos.';

  @override
  String get receiptEdgeUpEgo => 'Voitto otettu. Ego jätetty.';

  @override
  String get receiptEdgeUpWhileGreen => 'Lähdin, kun oli vihreää.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Lähteminen on taitolaji.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tämä oli tässä.';
  }

  @override
  String get receiptEdgeUpBooked => 'Kirjattu.';

  @override
  String get receiptEdgeUpNoEncore => 'Vihreä lähtö. Ei encorea.';

  @override
  String get receiptEdgeUpGreed => 'Ahneus ei ole strategia.';

  @override
  String get receiptEdgeUpDiscipline => 'Lähdin plussalla. Harvinaista kuria.';

  @override
  String get receiptEdgeUpWinIsWin => 'Voitto on voitto.';

  @override
  String get receiptEdgeDownDignity => 'Katkaisin tappion. Pidin arvokkuuden.';

  @override
  String get receiptEdgeDownExits => 'Poistuminenkin on taito.';

  @override
  String get receiptEdgeDownQuick => 'Väärässä. Ja nopeasti ulos.';

  @override
  String get receiptEdgeDownLessonKept => 'Ulos ajoissa. Opetus talteen.';

  @override
  String get receiptEdgeDownStubborn => 'Mieluummin ulos kuin jääräpäinen.';

  @override
  String get receiptEdgeDownTookL => 'Otin tappion. Pidin kuitin.';

  @override
  String get receiptEdgeDownNotMyDay => 'Suljin. Ei minun päiväni.';

  @override
  String get receiptEdgeDownZeroTears => 'Punainen lähtö. Nolla kyyneltä.';

  @override
  String get receiptEdgeDownHalfSkill => 'Myöntäminen on puoli taitoa.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Oppirahat maksettu.';
  }

  @override
  String get receiptEdgeFlatRoundTrip =>
      'Edestakainen matka. Ei matkamuistoja.';

  @override
  String get receiptEdgeFlatWiser => 'Lähtöruudussa. Viisaampana.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nollasumma. Nolla stressiä.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ei vahinkoa, ei haittaa.';

  @override
  String get receiptEdgeFlatShrugged => 'Markkina kohautti olkia. Minäkin.';

  @override
  String get receiptEdgeFlatStory => 'Nettotulos: tarina.';

  @override
  String get receiptEdgeLostNextQuestion => 'Seuraava kysymys.';

  @override
  String get receiptEdgeLostRudely => 'Markkina oli eri mieltä. Töykeästi.';

  @override
  String get receiptEdgeLostHumour => 'Hävisin yhden. Huumorintaju säilyi.';

  @override
  String get receiptEdgeLostCompany => 'Väärässä, mutta hyvässä seurassa.';

  @override
  String get receiptEdgeLostOnMe => 'Se meni minun piikkiini.';

  @override
  String get receiptEdgeLostConfidence =>
      'Kevyempi lompakko. Sama itsevarmuus.';

  @override
  String get receiptEdgeLostWrongly => 'Ennustin sen. Väärin.';

  @override
  String get receiptEdgeLostGraceful => 'Arvokas häviäminen on flexi.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Luvut olivat mitä olivat.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Jatketaan. Olen jo jatkanut.';

  @override
  String get receiptEdgeLostUpLesson => 'Ennuste miinus. Opetus plus.';

  @override
  String get receiptEdgePaidResolved => 'Ratkaistu. Vastaanotettu.';

  @override
  String get receiptEdgePaidNormal => 'Maksu tuli. Esitän normaalia.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, maksettu kokonaan.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Palkkapäivä, koska olin oikeassa.';

  @override
  String get receiptEdgeOpenedPulse => 'Positio auki. Pulssi normaali.';

  @override
  String get receiptEdgeOpenedCalmly => 'Sisään rauhassa. Ulos rauhassa.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Sisään hintaan $price. Merkitty.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Sisällä. En päivitä minuutin välein.';

  @override
  String get receiptEdgeOpenedSized => 'Vakaumus, vastuullisesti mitoitettu.';

  @override
  String get receiptEdgeOpenedJustMine => 'Ei neuvo. Vain minun kauppani.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'Käyrä ja minä ymmärrämme toisiamme.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Oma sisääntulo. Oma ongelma.';

  @override
  String get receiptEdgeOpenedEither => 'Valmis kumpaan suuntaan tahansa.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, valintani: $outcome, $title. Valitse toinen puoli tai liity mukaan. $amount minä tarjoan: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Valintani: $outcome, $title. Valitse toinen puoli tai liity mukaan. $amount minä tarjoan: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Valitse toinen puoli';

  @override
  String get claimChallengeSameSide => 'Sama puoli kuin ystävälläsi';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Ystäväsi valitsi: $outcome';
  }

  @override
  String get activityLatest => 'Uusimmat';

  @override
  String get activityEarlier => 'Aiemmat';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader johtaa · $chance';
  }

  @override
  String get predictAboveTarget => 'yli tavoitteen';

  @override
  String get predictBelowTarget => 'alle tavoitteen';

  @override
  String get sendAPrediction => 'Lähetä ennuste';

  @override
  String get sendAnInvestment => 'Lähetä sijoitus';

  @override
  String get sendAPredictionSub => 'He saavat valitsemasi ennusteen';

  @override
  String get sendAnInvestmentSub => 'He saavat valitsemasi sijoituksen';

  @override
  String get sendPickOutcomeSub => 'Valitse lopputulos, jonka he saavat';

  @override
  String get sendPickAmountSub => 'Kuinka paljon he saavat?';

  @override
  String get sendToAFriendLabel => 'Ystävälle';

  @override
  String get sendPickRowSub => 'Tai sijoitus. Hae markkina, valitse puoli';

  @override
  String get chartSheetChartType => 'Kaaviotyyppi';

  @override
  String get chartGroupTrend => 'Trendi';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatiliteetti';

  @override
  String get chartGroupDisplay => 'Näkymä';

  @override
  String get chartLogScaleNote => 'Sama % liike, sama korkeus';

  @override
  String get chartYourTrades => 'Kauppasi';

  @override
  String get chartYourTradesNote => 'Ostosi ja myyntisi täällä';

  @override
  String get chartIndSmaNote => 'Pitkän aikavälin trendi, kääntyy hitaasti';

  @override
  String get chartIndStNote => 'Seuraava stop, joka kääntyy trendin mukana';

  @override
  String get chartIndSrsiNote => 'Nopeat yliostetun ja ylimyydyn heilahdukset';

  @override
  String get chartIndAtrNote => 'Kuinka paljon yksi jakso yleensä liikkuu';

  @override
  String get chartIndIchimokuNote => 'Trendi ja tasot yhdessä pilvessä';

  @override
  String get chartIndPivotNote => 'Tämän päivän tasot eilisestä';

  @override
  String get chartIndAdxNote => 'Kuinka vahva trendi on';

  @override
  String get chartIndObvNote => 'Tukeeko volyymi liikettä';

  @override
  String get chartIndVp => 'Volyymiprofiili';

  @override
  String get chartIndVpNote => 'Hinnat, joilla käytiin eniten kauppaa';

  @override
  String chartPriceLimit(String name) {
    return '$name pois päältä: hinnan päälle mahtuu neljä';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name-asetukset';
  }

  @override
  String get chartParamLength => 'Pituus';

  @override
  String get chartParamFast => 'Nopea';

  @override
  String get chartParamSlow => 'Hidas';

  @override
  String get chartParamSignal => 'Signaali';

  @override
  String get chartParamMultiplier => 'Kerroin';

  @override
  String get chartParamRsiLength => 'RSI:n pituus';

  @override
  String get chartParamStochLength => 'Stokastisen pituus';

  @override
  String get chartParamSmoothK => '%K-tasoitus';

  @override
  String get chartParamSmoothD => '%D-tasoitus';

  @override
  String get chartParamRows => 'Rivit';

  @override
  String get chartParamSmoothing => 'Tasoitus';

  @override
  String get chartParamConversion => 'Muuntoviiva';

  @override
  String get chartParamBase => 'Perusviiva';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Siirtymä';

  @override
  String get polyPeriodMatch => 'Ottelu';

  @override
  String get polyPeriodFullGame => 'Koko ottelu';

  @override
  String polyPeriodGame(int number) {
    return 'Peli $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Kartta $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Erä $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. puoliaika';

  @override
  String get polyPeriodSecondHalf => '2. puoliaika';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. erä';
  }

  @override
  String get polyPeriodFirstFive => 'Ensimmäiset 5 vuoroparia';

  @override
  String get polyPeriodFirstInning => '1. vuoropari';

  @override
  String get polyLineSetHandicap => 'Erätasoitus';

  @override
  String get polyLineTotalGames => 'Pelejä yhteensä';

  @override
  String get polyLineTotalSets => 'Eriä yhteensä';

  @override
  String get polyLineTotalKills => 'Tappoja yhteensä';

  @override
  String get polyLineTotalRounds => 'Kierroksia yhteensä';

  @override
  String get polyLineDuration => 'Kesto';

  @override
  String get polyLineTeamTotals => 'Joukkueen määrät';

  @override
  String get polyLinePlayers => 'Pelaajat';

  @override
  String polyLinesNotTrading(int count) {
    return 'Ei vielä kaupankäyntiä · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Ratkenneet · $count';
  }

  @override
  String get polySideOver => 'Yli';

  @override
  String get polySideUnder => 'Alle';

  @override
  String get sendPickCardSub => 'Valitse markkina, puoli ja summa';

  @override
  String get sendPredictionCta => 'Lähetä ennuste';

  @override
  String get sendInvestmentCta => 'Lähetä sijoitus';

  @override
  String get sendPickYourFriend => 'Ystäväsi';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who saa $amount: $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side, todennäköisyys $chance';
  }

  @override
  String get sendPickHowItWorks =>
      'Hän lunastaa sen ja tekee sen yhdellä napautuksella';

  @override
  String get shareCardPredictionForYou => 'Ennuste sinulle';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, ennuste sinulle';
  }

  @override
  String get slipShareEnterAmount => 'Syötä lähetettävä summa';

  @override
  String slipShareMinimum(String amount) {
    return 'Syötä vähintään $amount lähettääksesi';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Vain Kyllä kohteeseen $outcome voidaan lähettää. Vaihda Kyllä lähettääksesi.';
  }

  @override
  String get sendPickMarketHow =>
      'Etsi markkina, valitse puoli ja summa ja napauta sitten Salia lähettääksesi';

  @override
  String slipSendCta(String amount, String side) {
    return 'Lähetä $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Vain Kyllä kohteeseen $outcome voidaan lähettää';
  }

  @override
  String get sendPickChipFriend => 'Lähetetään ystävälle';

  @override
  String get sendPickSearchHint => 'Hae ennusteita ja sijoituksia';

  @override
  String get sendPickSheetTitle => 'Valitse lahja';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Valitse lahja saajalle $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Saaja: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Lähetä $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Valitse lopputulos';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Ostat sen, ja $name saa sen';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Ostat sen ystävälle';

  @override
  String get inviteCardCaps => 'Sinut on kutsuttu';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount alennus';
  }

  @override
  String get inviteCardFees => 'Kuten maksuista';

  @override
  String get inviteCardJoin => 'Liity kanssani Kuteen';

  @override
  String get inviteCardUseCode => 'Käytä koodiani liittyessäsi';

  @override
  String get shareEdgeInviteWelcome => 'Toin sinut tänne. Ole hyvä.';

  @override
  String get shareEdgeInviteGroupChat => 'Ryhmächattisi tarvitsi tätä.';

  @override
  String get shareEdgeInviteSurprised =>
      'Sinua on suositeltu. Esitä yllättynyttä.';

  @override
  String get shareEdgeInviteTwice => 'Älä pakota kysymään kahdesti.';

  @override
  String get shareEdgeInviteChainLetter => 'Ei ketjukirje. Vähän parempi.';

  @override
  String get shareEdgeInviteCut =>
      'Minä saan osuuden. Sinä alennuksen. Kaikilla on hyvin.';

  @override
  String get shareEdgeInviteFees =>
      'Pienemmät maksut. Yhtä monta mielipidettä.';

  @override
  String get shareEdgeInviteDog => 'Alennus on aito. Koira on välinpitämätön.';

  @override
  String get balanceGoalShareMyLevel => 'Jaa tasoni';

  @override
  String get goalCardCaps => 'Tasoni';

  @override
  String get shareEdgeGoalNotFlex => 'Ei kehuskelua. Pelkkä taso.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal tarkisti. Ei vieläkään vaikuttunut.';

  @override
  String get shareEdgeGoalNoRush => 'Taso kerrallaan. Ei kiirettä.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Kukaan ei kysynyt. Jaan silti.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal sanoo, ettei tämä ole mitään. Sanoo niin usein.';

  @override
  String get shareEdgeGoalOnPurpose => 'Hidas nousu. Tahallaan.';

  @override
  String get shareEdgeGoalNoTrophy => 'Ei pokaalia. Vain koira ja taso.';

  @override
  String get shareEdgeGoalYourTurn => 'Sinun vuorosi. Sal odottaa.';

  @override
  String get receiveArrivesAsBitcoin => 'Saapuu bitcoinina';

  @override
  String get sendEmailNoLightning => 'Sähköposti, ei Lightning-osoitetta';

  @override
  String get barNeedLightningAddress => 'Ei Lightning-osoitetta';

  @override
  String get orderNoticePlacingPrediction => 'Tehdään ennustettasi';

  @override
  String get orderNoticePlacingOrder => 'Tehdään toimeksiantoasi';

  @override
  String get orderNoticeWaitingMoney => 'Odotetaan rahojesi saapumista';

  @override
  String get orderNoticeConverting => 'Vaihdetaan dollareitasi';

  @override
  String get orderNoticeSettingUp => 'Määritetään tiliäsi';

  @override
  String get orderNoticeSending => 'Lähetetään toimeksiantoasi';

  @override
  String get orderNoticeConfirming => 'Vahvistetaan alustan kanssa';

  @override
  String get orderNoticePredictionPlaced => 'Ennuste tehty';

  @override
  String get orderNoticeOrderPlaced => 'Toimeksianto tehty';

  @override
  String get orderNoticePredictionNotPlaced => 'Ennustetta ei tehty';

  @override
  String get orderNoticeOrderNotPlaced => 'Toimeksiantoa ei tehty';

  @override
  String get orderNoticeNotConfirmed => 'Ei vielä vahvistettu';

  @override
  String get orderNoticeOpenToSee => 'Avaa Kute nähdäksesi, mitä tapahtui.';

  @override
  String get orderNoticeProgressChannel => 'Käsiteltävät toimeksiannot';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Ennusteen tai toimeksiannon eteneminen, kun Kute on taustalla.';

  @override
  String get orderNoticeResultChannel => 'Toimeksiantojen tulokset';

  @override
  String get orderNoticeResultChannelDescription =>
      'Menikö Kuten ollessa taustalla tehty ennuste tai toimeksianto läpi.';

  @override
  String get predictionsInstant => 'Pikaiset';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 tunti · 4 tuntia';

  @override
  String get categoryFiveMinuteMarkets => '5 minuutin markkinat';

  @override
  String predictRoundNow(String time) {
    return 'Nyt · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Ei vielä hintoja';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · voitto $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset ylös vai alas · $length';
  }

  @override
  String get standingPlacingPrediction => 'Ennustettasi asetetaan';

  @override
  String get standingPlacingOrder => 'Toimeksiantoasi asetetaan';

  @override
  String get standingPlacingInvestment => 'Sijoitustasi asetetaan';

  @override
  String get standingPredictionPlaced => 'Ennuste asetettu';

  @override
  String get standingOrderPlaced => 'Toimeksianto asetettu';

  @override
  String get standingPredictionFailed =>
      'Ennustettasi ei asetettu. Rahat ovat Ennusteissa, käytettävissä.';

  @override
  String get standingOrderFailed =>
      'Toimeksiantoasi ei asetettu. Rahat ovat Sijoittamisessa, käytettävissä.';

  @override
  String get standingPredictionCancelled =>
      'Peruttu. Rahat pysyvät Ennusteissa, käytettävissä.';

  @override
  String get standingOrderCancelled =>
      'Peruttu. Rahat pysyvät Sijoittamisessa, käytettävissä.';

  @override
  String standingPriceMoved(String price) {
    return 'Hinta muuttui: $price. Napauta asettaaksesi uuteen hintaan.';
  }

  @override
  String get standingStagePlacing => 'Asetetaan';

  @override
  String get standingStageApproval => 'Vaatii hyväksyntäsi';

  @override
  String get activityDollarsYield => 'Dollarien tuotto';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Piste $current/$total: napauta kaaviota.';
  }

  @override
  String get chartHintFinishShape =>
      'Napauta viimeistä pistettä uudelleen lopettaaksesi.';

  @override
  String get chartToolGroupChannels => 'Kanavat';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positiot ja mittaus';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Kaikki työkalut: $group';
  }

  @override
  String get chartLineWidth => 'Viivan paksuus';

  @override
  String get chartFillOpacity => 'Täyttö';

  @override
  String get chartDrawingLabels => 'Tunnisteet';

  @override
  String get chartTextSize => 'Tekstin koko';

  @override
  String get chartFibLevels => 'Tasot';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Tavoite $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'Stop $price  $change';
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
      other: '$count kynttilää',
      one: '1 kynttilä',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profitia ei asetettu.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-lossia ei asetettu.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profitia ja stop-lossia ei asetettu.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Vain $placed/$total toimeksiantoa asetettiin.';
  }

  @override
  String get hlAdvPartlyFilled => 'Toimeksianto osittain toteutunut';

  @override
  String get hlAdvStillOpen => 'Yhä avoinna';

  @override
  String get hlAdvRestStillOpen => 'Loput toimeksiannosta on yhä avoinna.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP-toimeksiannon on oltava vähintään $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'TWAP-toimeksiantosi on käynnissä $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Porrastus ottaa $min–$max toimeksiantoa.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Alku- ja loppuhinnan on oltava eri.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Kummankin hinnan on oltava nykyhinnan alapuolella.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Kummankin hinnan on oltava nykyhinnan yläpuolella.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Tämä stop-loss on arvioidun likvidaatiohinnan takana, joten positio voidaan likvidoida ensin.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Toimeksianto toteutui, mutta seuraavaa stoppia ei asetettu, koska sitä ei hyväksytty.';

  @override
  String get getAppBannerTitle => 'Lataa Kute-sovellus';

  @override
  String get getAppBannerSubtitle => 'Saatavilla iPhonelle ja Androidille';

  @override
  String get chartPriceScale => 'Hinta-asteikko';

  @override
  String get shareOpenInBrowserSafari =>
      'Tämä sivu on auki toisessa sovelluksessa. Avaa se Safarissa, jotta voit käyttää Face ID:tä ja lompakkosi säilyy.';

  @override
  String get shareOpenInBrowserChrome =>
      'Tämä sivu on auki toisessa sovelluksessa. Avaa se Chromessa, jotta voit käyttää pääsyavainta ja lompakkosi säilyy.';

  @override
  String get shareOpenInAppBody =>
      'Onko sinulla Kute-sovellus? Avaa tämä siellä.';

  @override
  String get shareOpenInApp => 'Avaa sovelluksessa';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Sulkeminen Ledgerillä ei peru position stop- ja take profit -toimeksiantoja: jokainen peruutus tarvitsee Ledgerisi. Peru ne Toimeksiannoissa, jotta ne eivät sulje uutta positiota.';

  @override
  String get maxChoiceDollars => 'Dollarit';

  @override
  String get maxChoiceWallet => 'Dollarit ja Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Bitcoinisi vaihdetaan dollareiksi tätä toimeksiantoa varten.';

  @override
  String get passkeyFoundTitleOne => 'Löysimme lompakkosi';

  @override
  String get passkeyFoundTitleMany => 'Löysimme lompakoitasi';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Se on tallennettu menetelmällä $method. Palauta se tai luo uusi lompakko.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Ne on tallennettu menetelmällä $method. Palauta yksi tai luo uusi lompakko.';
  }

  @override
  String get passkeyFoundRestore => 'Palauta';

  @override
  String get passkeyFoundCreateNew => 'Luo uusi lompakko';

  @override
  String get passkeyFoundFindOlder => 'Etsi vanhempia lompakoita';

  @override
  String get passkeyFoundFindNewer => 'Etsi uudempia lompakoita';

  @override
  String get passkeyReadyTitle => 'Luo lompakkosi';

  @override
  String passkeyReadyBody(String method) {
    return 'Menetelmä $method on valmis. Luodaanko lompakkosi sillä?';
  }

  @override
  String get orderWaiting => 'Odottaa';

  @override
  String positionCardStopChip(String price) {
    return 'Stop $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Voitonkotiutus $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Osta $outcome · hintaan $price tai alle';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Myy $outcome · hintaan $price tai yli';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Nyt $now · toteutuu hintaan $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Toteutuu hintaan $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'osta hintaan $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'myy hintaan $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Nyt $now · $percent hintasi yläpuolella';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Nyt $now · $percent hintasi alapuolella';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Nyt $now · hinnassasi';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent % kulunut';
  }

  @override
  String get orderScreenYourPrice => 'Hintasi';

  @override
  String get orderScreenNow => 'Nyt';

  @override
  String orderScreenAbove(String percent) {
    return '$percent yli';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent alle';
  }

  @override
  String get orderScreenFilledSoFar => 'Toteutunut tähän mennessä';

  @override
  String get orderScreenChangePrice => 'Muuta hintaa';

  @override
  String get orderScreenChangePriceSub => 'Vedä hintaviivaasi kaaviossa';

  @override
  String get orderScreenCancel => 'Peru tilaus';

  @override
  String get orderScreenEnded => 'Ei enää odota';

  @override
  String get webMovedTitle => 'Kute Money on muuttanut';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money on nyt osoitteessa $address. Kirjaudu sinne: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money on nyt osoitteessa $address. Kirjoita 12 sanaasi muistiin ja kirjaudu sitten niillä sinne.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Avaa $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Selaimesi tai salasanojen hallintasi tallentaa kirjautumisesi pääsyavaimena. Kun pidät pääsyavaimen, pääset aina takaisin sisään.';

  @override
  String get restoreUsePasskeyWeb => 'Käytä pääsyavaintasi';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute ei voinut palauttaa tätä lompakkoa pääsyavaimellasi. Yritä uudelleen.';
}
