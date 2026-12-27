// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Os seus $amount estão em Investir. O formulário voltou a uma ordem normal de 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Os seus $amount estão em Dólares. O formulário voltou a uma ordem normal de 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'A sua ordem de Avançado ainda está a caminho. Pode colocar uma nova ordem quando terminar.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Não foi colocada nenhuma ordem. O dinheiro está no seu saldo de investimento.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Esta ordem não é só para reduzir, por isso não pode ser movida enquanto a sua posição aqui usa alavancagem ou um saldo partilhado. Cancele-a e coloque uma ordem só para reduzir.';

  @override
  String get slipLiqDependsOnShared =>
      'Depende das outras posições que partilham este saldo';

  @override
  String get slipLiqNoteTiers =>
      'Posições grandes são liquidadas mais cedo (os escalões de margem da plataforma).';

  @override
  String get hlExpoReductionNoBracket =>
      'Uma ordem que reduz esta posição é enviada só para reduzir, por isso não pode ter take profit nem stop loss. Remova-os para a colocar.';

  @override
  String get hlLeverageNotAvailable =>
      'A alavancagem não está disponível neste momento.';

  @override
  String get hlExpoAboveOffer =>
      'Esta posição usa mais alavancagem do que a oferecida aqui, por isso só pode reduzi-la ou fechá-la.';

  @override
  String get hlExpoCloseFirst =>
      'Esta posição usa alavancagem ou um saldo partilhado. Feche-a antes de abrir o lado oposto.';

  @override
  String get hlLeverageSettingGone =>
      'A posição ou as ordens para as quais esta ordem foi calculada já não existem. Reveja a ordem novamente.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'A sua posição neste mercado usa $setting. Reforçá-la faz-se em Avançado.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'As suas ordens abertas neste mercado usam $setting. Novas ordens aqui são colocadas em Avançado.';
  }

  @override
  String get slipLiqNotEstimated => 'Sem estimativa';

  @override
  String get hlExpoCrossPosition =>
      'Esta posição usa um saldo partilhado, por isso aqui só pode reduzi-la ou fechá-la.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Este mercado permite alavancagem até $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'O saldo partilhado não está disponível para esta ordem.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'A sua posição neste mercado usa $setting. Uma ordem aqui tem de usar o mesmo.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'As suas ordens abertas neste mercado usam $setting. Uma ordem aqui tem de usar o mesmo.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Não foi possível verificar a alavancagem deste mercado. Tente novamente daqui a pouco.';

  @override
  String get hlLeverageSettingChecking =>
      'A verificar a alavancagem deste mercado.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'A $leverage×, um movimento de cerca de $pct% contra si faz perder o montante inteiro.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Com um saldo partilhado, uma perda nesta posição pode levar o resto do seu dinheiro em Investimentos, não só este montante.';

  @override
  String get hlLeverageLockedPosition =>
      'Definido pela sua posição aberta neste mercado.';

  @override
  String get hlLeverageLockedOrders =>
      'Definido pelas suas ordens abertas neste mercado.';

  @override
  String get hlExpoLeveragedPosition =>
      'Esta posição usa alavancagem, por isso aqui só pode reduzi-la ou fechá-la.';

  @override
  String get webBiometricOfferBody =>
      'Da próxima vez, abra a Kute sem escrever o PIN. O PIN continua a funcionar.';

  @override
  String get webBiometricOfferFailed =>
      'Não foi possível ativar neste navegador. O PIN continua a abrir a Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Abrir a Kute com $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Use o mesmo $method da sua carteira em vez do PIN. Não é criada nenhuma passkey nova.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Guardar uma passkey para este navegador?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Ao ativar, é guardada uma passkey para este navegador no seu gestor de palavras-passe. Só abre a Kute aqui, e o PIN continua a funcionar.';

  @override
  String get hlExpoNothingToReduce =>
      'Não há aqui nenhuma posição que esta ordem possa reduzir.';

  @override
  String get hlRejectNoAccount =>
      'Ainda não há dinheiro para negociar. Adicione dinheiro antes de colocar esta ordem.';

  @override
  String get hlExpoPositionUnknown =>
      'Não foi possível verificar a sua posição neste mercado. Tente novamente daqui a pouco.';

  @override
  String get hlProtectStopBelowPrice =>
      'Coloque o stop loss abaixo do preço atual, ou ele fecha a posição de imediato.';

  @override
  String get hlProtectStopAbovePrice =>
      'Coloque o stop loss acima do preço atual, ou ele fecha a posição de imediato.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Coloque o take profit acima do preço atual, ou ele fecha a posição de imediato.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Coloque o take profit abaixo do preço atual, ou ele fecha a posição de imediato.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Coloque o preço limite igual ou abaixo do preço de ativação.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Coloque o preço limite igual ou acima do preço de ativação.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Este stop está além do preço de liquidação: a posição seria liquidada antes de ele disparar.';

  @override
  String get hlProtectLimitFillsNow =>
      'Este preço está além do preço de mercado: é executado já, com a taxa taker mais alta.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Fechar tudo também cancela as suas ordens stop e take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Ordens de proteção canceladas';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Ordens de proteção ainda abertas';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Não foi possível cancelar as ordens stop e take profit. Cancele-as em Ordens para que não fechem uma nova posição.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'O novo stop loss foi colocado, mas não foi possível cancelar o antigo. Cancele-o em Ordens.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Esta posição já tem um stop loss em $price. Ao substituí-lo, o antigo só é cancelado quando o novo estiver colocado.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Esta posição já tem $count stop loss. Ao substituí-los, os antigos só são cancelados quando o novo estiver colocado.';
  }

  @override
  String get hlProtectReplaceStop => 'Substituir';

  @override
  String get hlProtectAddStop => 'Adicionar outro';

  @override
  String get hlProtectCancelAllTitle => 'Cancelar todas as ordens?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Isto cancela todas as ordens abertas ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Isto cancela todas as ordens abertas ($count), incluindo $stops que protegem uma posição.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'As suas ordens de Predictions também são canceladas.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Restam $left de $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent% executado';
  }

  @override
  String get hlProtectTrailPending =>
      'O seu último trailing stop neste mercado ainda não está confirmado. Verifique as suas ordens abertas. Não foi enviada uma segunda ordem.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop em $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Cancelar esta ordem?';

  @override
  String get totalBalance => 'Saldo Total';

  @override
  String get or => 'ou';

  @override
  String get recoverAccount => 'Recuperar Conta';

  @override
  String get recoverPickWalletOne => 'Restaurar esta carteira?';

  @override
  String get recoverPickWalletMany => 'Escolha uma carteira para restaurar';

  @override
  String get setPin => 'Definir PIN';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get exchange => 'Trocar';

  @override
  String get pay => 'Pagar';

  @override
  String get home => 'Início';

  @override
  String get analytics => 'Análises';

  @override
  String get currency => 'Moeda';

  @override
  String get language => 'Idioma';

  @override
  String get bitcoinUnit => 'Unidade de Bitcoin';

  @override
  String get deleteWallet => 'Eliminar Carteira';

  @override
  String get receiving => 'A receber';

  @override
  String get sending => 'A enviar';

  @override
  String get portuguese => 'Português';

  @override
  String get english => 'Inglês';

  @override
  String get assets => 'Ativos';

  @override
  String get comingSoon => 'Brevemente';

  @override
  String get swap => 'Trocar';

  @override
  String get receive => 'Receber';

  @override
  String get fastest => 'Mais rápido';

  @override
  String get paste => 'Colar';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Enviado';

  @override
  String get received => 'Recebido';

  @override
  String get fee => 'Taxa';

  @override
  String get allTransactions => 'Todas as Transações';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get yes => 'Sim';

  @override
  String get outgoing => 'Saída';

  @override
  String get incoming => 'Entrada';

  @override
  String get multiple => 'Múltiplas';

  @override
  String get amount => 'Montante';

  @override
  String get type => 'Tipo';

  @override
  String get invoice => 'Fatura';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Autentique-se para abrir a aplicação';

  @override
  String get invalidAddress => 'Endereço inválido';

  @override
  String get transactionSent => 'Transação Enviada';

  @override
  String get transactionReceived => 'Transação Recebida';

  @override
  String get unconfirmed => 'Não confirmada';

  @override
  String get confirmed => 'Confirmada';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get burn => 'Queima';

  @override
  String get settings => 'Definições';

  @override
  String get swaps => 'Conversões';

  @override
  String get orderId => 'ID do Pedido';

  @override
  String get receivedAt => 'Recebido em';

  @override
  String get sendTransaction => 'Enviar Transação';

  @override
  String get status => 'Estado';

  @override
  String get confirmations => 'Confirmações';

  @override
  String get needed => 'Necessárias';

  @override
  String get processing => 'A processar';

  @override
  String get done => 'Concluído';

  @override
  String get error => 'Erro';

  @override
  String get details => 'Detalhes';

  @override
  String get days => 'Dias';

  @override
  String get weeks => 'Semanas';

  @override
  String get amountIsTooSmall => 'O montante é demasiado pequeno';

  @override
  String get deleted => 'Eliminado';

  @override
  String get delete => 'Eliminar';

  @override
  String get claimed => 'Resgatado';

  @override
  String get claim => 'Resgatar';

  @override
  String get currentBalance => 'Saldo atual';

  @override
  String get addressCopiedToClipboard =>
      'Endereço copiado para a área de transferência';

  @override
  String get refund => 'Reembolsar';

  @override
  String get custom => 'Personalizado';

  @override
  String get spending => 'Despesas';

  @override
  String get income => 'Receitas';

  @override
  String get words => 'palavras';

  @override
  String get word => 'Palavra';

  @override
  String get backupWallet => 'Cópia de segurança da carteira';

  @override
  String get verify => 'Verificar';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Seleções incorretas. Tente novamente.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' hoje';

  @override
  String get skip => 'Ignorar';

  @override
  String get send => 'Enviar';

  @override
  String get change => 'variação';

  @override
  String get services => 'Serviços';

  @override
  String get wallets => 'Carteiras';

  @override
  String get security => 'Segurança';

  @override
  String get logout => 'Terminar sessão';

  @override
  String get networkFee => 'Taxa de rede';

  @override
  String get failed => 'Falhou';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get createWallet => 'Criar carteira';

  @override
  String get dashboards => 'Painéis';

  @override
  String get charts => 'Gráficos';

  @override
  String get history => 'histórico';

  @override
  String get transactionDetails => 'Detalhes da transação';

  @override
  String get date => 'Data';

  @override
  String get pending => 'Pendente';

  @override
  String get origin => 'Origem';

  @override
  String get name => 'Nome';

  @override
  String get completed => 'Concluída';

  @override
  String get instant => 'Instantâneo';

  @override
  String get openSupportChat => 'Abrir chat de suporte';

  @override
  String get paymentId => 'ID de pagamento';

  @override
  String get welcome => 'Bem-vindo,';

  @override
  String get dailyLimit => 'Limite diário';

  @override
  String get recover => 'Recuperar';

  @override
  String get affiliate => 'Afiliado';

  @override
  String get share => 'Partilhar';

  @override
  String get copy => 'Copiar';

  @override
  String get silver => 'Prata';

  @override
  String get gold => 'Ouro';

  @override
  String get registered => 'Registado:';

  @override
  String get submit => 'Submeter';

  @override
  String get affiliateCode => 'Código de afiliado';

  @override
  String get close => 'Fechar';

  @override
  String get insufficientFunds => 'Fundos insuficientes';

  @override
  String get waiting => 'A aguardar';

  @override
  String get amounts => 'Montantes';

  @override
  String get fees => 'Taxas';

  @override
  String get awaitingPayment => 'A aguardar pagamento';

  @override
  String get about => 'Sobre ';

  @override
  String get paymentReceived => 'Pagamento recebido';

  @override
  String get totalFees => 'Taxas totais';

  @override
  String get confirmPin => 'Confirmar PIN';

  @override
  String get pinsDoNotMatch => 'Os PIN não coincidem';

  @override
  String get attemptsRemaining => 'tentativas restantes';

  @override
  String get support => 'Suporte';

  @override
  String get price => 'Preço: ';

  @override
  String get register => 'Registar';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nome de utilizador';

  @override
  String get payments => 'pagamentos';

  @override
  String get migrate => 'Migrar';

  @override
  String get invalidInput => 'Dados inválidos';

  @override
  String get warning => 'Aviso';

  @override
  String get information => 'Informação';

  @override
  String get fromAsset => 'Ativo de origem';

  @override
  String get toAsset => 'Ativo de destino';

  @override
  String get providerFee => 'Taxa do fornecedor';

  @override
  String get networkFee2 => 'Taxa de rede';

  @override
  String get minAmount => 'Montante mínimo';

  @override
  String get price2 => 'Preço';

  @override
  String get feeRate => 'Taxa de comissão';

  @override
  String get loading => 'A carregar...';

  @override
  String get buy => 'Comprar';

  @override
  String get sell => 'Vender';

  @override
  String get deposit => 'Depositar';

  @override
  String get serviceFee => 'Taxa de serviço';

  @override
  String get store => 'Loja';

  @override
  String get paymentStatus => 'Estado do pagamento';

  @override
  String get paid => 'Pago';

  @override
  String get asset => 'Ativo';

  @override
  String get recipient => 'Destinatário';

  @override
  String get confirmation => 'Confirmação';

  @override
  String get transactionId => 'ID da transação';

  @override
  String get copied => 'Copiado';

  @override
  String get blocks => 'blocos';

  @override
  String get purchase => 'Comprar';

  @override
  String get purchaseBitcoin => 'Comprar Bitcoin';

  @override
  String get next => 'Seguinte';

  @override
  String get accounts => 'Contas';

  @override
  String get searchAction => 'Buscar';

  @override
  String get all => 'TUDO';

  @override
  String get confirmTransaction => 'Confirmar transação';

  @override
  String get syncing => 'A sincronizar';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transações';

  @override
  String get optional => '(Opcional)';

  @override
  String get recipientAddress => 'Endereço do destinatário';

  @override
  String get variation => 'Variação';

  @override
  String get chatWithSupport => 'Falar com o suporte';

  @override
  String get id => 'ID';

  @override
  String get from => 'De';

  @override
  String get to => 'Para';

  @override
  String get paymentMethod => 'Método de pagamento';

  @override
  String get provider => 'Fornecedor';

  @override
  String get sync => 'Sincronizar';

  @override
  String get min => 'Mín';

  @override
  String get max => 'Máx';

  @override
  String get amountUseMaximum => 'Usar o máximo';

  @override
  String get serviceFee2 => 'Taxa de serviço';

  @override
  String get backupCompleted => 'Cópia de segurança concluída';

  @override
  String get waitingForDeposit => 'A aguardar depósito';

  @override
  String get refundInProgress => 'Reembolso em curso';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Expira em';

  @override
  String get coin => 'Moeda';

  @override
  String get network => 'Rede';

  @override
  String get address => 'Endereço';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Taxa de rede (USD)';

  @override
  String get save => 'Guardar';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get expired => 'Expirado';

  @override
  String get receiveAddress => 'Endereço de Receção';

  @override
  String get mandatory => '(Obrigatório)';

  @override
  String get refreshing => 'A atualizar';

  @override
  String get release => 'Solte';

  @override
  String get insufficientBalance => 'Saldo insuficiente';

  @override
  String get welcomeBack => 'Bem-vindo de volta';

  @override
  String get forgotPin2 => 'Esqueceu-se do PIN?';

  @override
  String get biometricUnlock => 'Desbloqueio biométrico';

  @override
  String get createAPin => 'Criar um PIN';

  @override
  String get confirmYourPin => 'Confirme o Seu PIN';

  @override
  String get depositAddress => 'Endereço de depósito';

  @override
  String get rate => 'Câmbio';

  @override
  String get marketData => 'Dados de Mercado';

  @override
  String get swapInitiated => 'Conversão Iniciada';

  @override
  String get reverse => 'Inverter';

  @override
  String get refunded => 'Reembolsada';

  @override
  String get comment => 'Comentário';

  @override
  String get pleaseEnterAValidAmount => 'Introduza um montante válido';

  @override
  String get usernameUpdatedSuccessfully =>
      'Nome de utilizador atualizado com sucesso!';

  @override
  String get editUsername => 'Editar nome de utilizador';

  @override
  String get editLightningAddress => 'Editar endereço Lightning';

  @override
  String get pleaseEnterAUsername => 'Introduza um nome de utilizador.';

  @override
  String get saveChanges => 'Guardar alterações';

  @override
  String get usernameAlreadyExists => 'O nome de utilizador já existe';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Ocorreu um erro. Tente novamente.';

  @override
  String get paymentPending => 'Pagamento pendente';

  @override
  String get expires => 'Expira';

  @override
  String get description => 'Descrição';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash do pagamento';

  @override
  String get sendTx => 'TX de envio';

  @override
  String get verifyBackup => 'Verificar cópia de segurança';

  @override
  String get slow => 'Lenta';

  @override
  String get fast => 'Rápida';

  @override
  String get edit => 'Editar';

  @override
  String get transactionIdCopied => 'ID da transação copiado';

  @override
  String get quoting => 'A cotar';

  @override
  String get valuation => 'Avaliação';

  @override
  String get allocation => 'Alocação';

  @override
  String get checking => 'A verificar...';

  @override
  String get comingSoon2 => 'Brevemente';

  @override
  String get sendTo => 'Enviar para';

  @override
  String get quoteExpired => 'Cotação expirada';

  @override
  String get account => 'Conta';

  @override
  String get actionRequired => 'Ação Necessária';

  @override
  String get activeWallet => 'Carteira ativa';

  @override
  String get activity => 'Atividade';

  @override
  String get addressCopied => 'Endereço copiado';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Endereço divergente! O endereço no seu Jade não corresponde.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Endereço divergente! O endereço no seu Ledger não corresponde.';

  @override
  String get addressVerifiedOnJade => 'Endereço verificado no Jade';

  @override
  String get addressVerifiedOnLedger => 'Endereço verificado no Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Depois de o seu dispositivo assinar a transação, digitalize o código QR assinado que ele apresenta.';

  @override
  String get appPin => 'PIN da app';

  @override
  String get appearance => 'Aspeto';

  @override
  String get available => 'Disponível';

  @override
  String get avg => 'Méd.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Voltar';

  @override
  String get bitcoinAddress => 'Endereço Bitcoin';

  @override
  String get bitcoinNetwork => 'Rede Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning e Spark';

  @override
  String get blockHeight => 'Altura do Bloco';

  @override
  String get buys => 'Compras';

  @override
  String get changeUnlockCode => 'Alterar código de desbloqueio';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Escolha as carteiras a incluir no relatório.';

  @override
  String get claimDeposit => 'Resgatar Depósito';

  @override
  String get clear => 'Limpar';

  @override
  String get confirmClaim => 'Confirmar Resgate';

  @override
  String get connectSign => 'Ligar e Assinar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get createdAt => 'Criado Em';

  @override
  String get creatingWallet => 'A criar carteira...';

  @override
  String get currentWallet => 'Carteira Atual';

  @override
  String get darkMode => 'Modo Escuro';

  @override
  String get deselectAll => 'Desmarcar Tudo';

  @override
  String get destinationNetwork => 'Rede de Destino';

  @override
  String get displayCurrency => 'Moeda de apresentação';

  @override
  String get electrumNode => 'Servidor Bitcoin';

  @override
  String get encrypted => 'Encriptado';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Certifique-se de que o nó está ativo. Nós incorretos podem mostrar saldos incorretos.';

  @override
  String get enterAmount => 'Introduza um montante.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Introduza um endereço $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Introduza o seu PIN no dispositivo Jade...';

  @override
  String get errorLoadingUtxos => 'Não foi possível carregar as moedas';

  @override
  String get errorLoadingData => 'Erro ao carregar dados';

  @override
  String get errorLoadingPriceData => 'Erro ao carregar dados de preço';

  @override
  String get export => 'Exportar';

  @override
  String get exportPeriod => 'Período';

  @override
  String get exportPeriodAllTime => 'Desde o início';

  @override
  String get exportPeriodThisYear => 'Este ano';

  @override
  String get exportPeriodLastYear => 'Ano passado';

  @override
  String get exportPeriodLast90Days => 'Últimos 90 dias';

  @override
  String get exportOrientationOnly =>
      'Este relatório serve apenas como orientação pessoal. Não é um documento fiscal e pode estar incompleto ou incorreto.';

  @override
  String get exportActivitySubtitle =>
      'Relatório PDF ou folha de cálculo CSV da atividade da carteira, de investir e de previsões';

  @override
  String get exportTransactionsSheetTitle => 'Exportar transações';

  @override
  String get exported => 'Exportado';

  @override
  String get failedToGetAddress => 'Falha ao obter o endereço';

  @override
  String get failedToLoadUtxos => 'Não foi possível carregar as moedas';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Mais rápido é mais caro; mais lento é mais barato, mas demora mais tempo.';

  @override
  String get feeRate2 => 'Taxa';

  @override
  String get hlMarketInvestCta => 'Investir';

  @override
  String get financials => 'Finanças';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get startTaglineLead => 'A mudança começa em ';

  @override
  String get startTaglineAccent => 'si.';

  @override
  String get goBack => 'Voltar';

  @override
  String get gotIt => 'Entendido';

  @override
  String get howItWorks2 => 'Como funciona';

  @override
  String get importSignedFile => 'Importar ficheiro assinado';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importe o ficheiro assinado de volta a partir do cartão SD.';

  @override
  String get incorrectPin => 'PIN incorreto';

  @override
  String get inputsOutputs => 'Entradas / Saídas';

  @override
  String get insufficientBalanceForFees => 'Saldo insuficiente para as taxas';

  @override
  String get invalidAddressOrAmount => 'Endereço ou montante inválido';

  @override
  String get liquidity => 'LIQUIDEZ';

  @override
  String get lastUpdated => 'Última atualização';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Última tentativa. A carteira será apagada.';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Carregue o ficheiro no seu dispositivo de assinatura e aprove a transação.';

  @override
  String get mustBe6Digits => 'Tem de ter 6 dígitos';

  @override
  String get netFlow => 'Fluxo líquido';

  @override
  String get networkSpeed => 'Velocidade da rede';

  @override
  String get feeEstimateUnavailable =>
      'Estimativa de taxa indisponível. Tente novamente ou defina uma taxa personalizada.';

  @override
  String get feeRatesStale =>
      'As taxas em tempo real não estão disponíveis neste momento. Estas são estimativas recentes.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avançado';

  @override
  String customFeeActive(String rate) {
    return 'Taxa personalizada: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moedas selecionadas',
      one: '1 moeda selecionada',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'A enviar';

  @override
  String get coinSelectionEstimatedFee => 'Taxa estimada';

  @override
  String get coinSelectionEnough =>
      'Suficiente para cobrir o pagamento e a taxa de rede.';

  @override
  String get coinSelectionNotEnough =>
      'Ainda não chega. Selecione mais moedas.';

  @override
  String get coinSelectionAutomaticHint =>
      'A seleção automática escolhe as moedas por si.';

  @override
  String get coinSelectionDrainHint =>
      'Todas as moedas selecionadas serão enviadas na totalidade.';

  @override
  String get noUtxosAvailable => 'Sem moedas disponíveis';

  @override
  String get noActiveWalletFound => 'Nenhuma carteira ativa encontrada.';

  @override
  String get noPriceDataForThisRange =>
      'Sem dados de preço para este intervalo';

  @override
  String get noResults => 'Sem resultados';

  @override
  String get noTransactionSelected => 'Nenhuma transação selecionada';

  @override
  String get noTransactionsToExport => 'Sem transações para exportar';

  @override
  String get noWalletSelected => 'Nenhuma carteira selecionada';

  @override
  String get nodeId => 'ID do nó';

  @override
  String get notAvailable => 'Não disponível';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Apenas são permitidas letras minúsculas, números e \"._-\".';

  @override
  String get out => 'Saída';

  @override
  String get overview => 'Visão geral';

  @override
  String get pasteSignedTransactionHere => 'Cole aqui a transação assinada...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Cole a transação assinada abaixo e submeta.';

  @override
  String get pleaseEnterAWalletName => 'Introduza um nome para a carteira';

  @override
  String get pleaseEnterAnAddress => 'Introduza um endereço.';

  @override
  String get pleaseSetUpYourPinFirst => 'Configure primeiro o seu PIN';

  @override
  String get popular => 'Popular';

  @override
  String get preferences => 'Preferências';

  @override
  String get preimage => 'Pré-imagem';

  @override
  String get private => 'Privado';

  @override
  String get receiveBitcoin => 'Receber Bitcoin';

  @override
  String get refunding => 'A reembolsar';

  @override
  String get refundingDeposit => 'A reembolsar depósito';

  @override
  String get rename => 'Mudar nome';

  @override
  String get renameWallet => 'Mudar nome da carteira';

  @override
  String get requirements => 'Requisitos:';

  @override
  String get scan => 'Digitalizar';

  @override
  String get scanSignedQr => 'Ler QR assinado';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get selectADateRange => 'Selecione um intervalo de datas.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Selecione a palavra correta para cada posição';

  @override
  String get sells => 'Vendas';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'A transação assinada não corresponde à original. Transmissão cancelada por segurança.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Mostre este código QR ao seu dispositivo de assinatura e deixe-o ler todos os frames.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Assine a transação com a sua ferramenta ou dispositivo externo.';

  @override
  String get sparkTransfer => 'Transferência Spark';

  @override
  String get split => 'Dividir';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Toque abaixo para ligar. Se necessário, ser-lhe-á pedido que abra a app Bitcoin.';

  @override
  String get technicalDetails => 'Detalhes técnicos';

  @override
  String get timestamp => 'Data e hora';

  @override
  String get total => 'Total';

  @override
  String get totalFee => 'Taxa total';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount disponível';
  }

  @override
  String get trackAddress => 'Acompanhar endereço';

  @override
  String get trading => 'Investir';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Ligue o seu Jade e ative o Bluetooth.';

  @override
  String get txId => 'ID da Tx';

  @override
  String get unclaimedDeposit => 'Depósito por resgatar';

  @override
  String get verifyYourBackup => 'Verifique a sua cópia de segurança';

  @override
  String get verifyOnJade => 'Verificar no Jade';

  @override
  String get verifyOnLedger => 'Verificar no Ledger';

  @override
  String get verifying => 'A verificar...';

  @override
  String get viewInMempool => 'Ver no Mempool';

  @override
  String get viewOnSparkScan => 'Ver no Spark Scan';

  @override
  String get volume => 'Volume';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Carteira criada';

  @override
  String get walletName => 'Nome da carteira';

  @override
  String get watchOnly => 'Apenas-consulta';

  @override
  String get withdraw => 'Levantar';

  @override
  String get youReceive => 'Recebe';

  @override
  String get youSend => 'Envia';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Previsões';

  @override
  String get enterPinToContinue => 'Introduza o PIN para continuar';

  @override
  String get verifyYourIdentity => 'Verifique a sua identidade';

  @override
  String get restoreSecretsTitle =>
      'Restaure as suas carteiras neste telemóvel';

  @override
  String get restoreSecretsBody =>
      'Para sua segurança, a chave da carteira fica no seu telemóvel antigo, por isso não foi transferida com os seus dados. Restaure cada carteira para continuar aqui.';

  @override
  String get restoreNeedsRecovery => 'Precisa de recuperação';

  @override
  String get restoreWalletRestored => 'Restaurada';

  @override
  String get restoreEnterPhrase => 'Introduzir frase de recuperação';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Estas palavras correspondem a $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Estas palavras pertencem a outra carteira. Verifique-as e tente novamente.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName não tem uma verificação guardada. Estas palavras têm $amount na rede Bitcoin. Quer usá-las nesta carteira?';
  }

  @override
  String get restoreBalanceUnknown => 'um valor desconhecido';

  @override
  String get restoreAddAsNewWallet => 'Adicionar como nova carteira';

  @override
  String get restoreUseLegacyCopy => 'Usar cópia de recuperação guardada';

  @override
  String restoreUsePasskey(String account) {
    return 'Usar a sua $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'A Kute não conseguiu restaurar esta carteira com a sua $account. Tente novamente.';
  }

  @override
  String get restoreUsePhraseInstead => 'Usar antes as suas 12 palavras';

  @override
  String get restoreStartFresh => 'Começar do zero';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Escreva $word para remover todas as carteiras deste telemóvel.';
  }

  @override
  String get restoreStartFreshWord => 'APAGAR';

  @override
  String get restoreWalletsAction => 'Restaurar carteiras';

  @override
  String get seedUnavailableBanner =>
      'Esta carteira tem de ser restaurada neste telemóvel.';

  @override
  String get seedUnavailableAction => 'Restaurar';

  @override
  String get storageUnavailableTitle =>
      'A Kute não consegue aceder ao armazenamento seguro do seu telemóvel neste momento.';

  @override
  String get storageUnavailableBody =>
      'As suas carteiras estão seguras. Tente novamente dentro de momentos.';

  @override
  String get storageUnavailableRetry => 'Tentar novamente';

  @override
  String get pinSheetLocked =>
      'Demasiados PIN errados. A Kute está bloqueada por agora.';

  @override
  String get changePinBlocked =>
      'A Kute não pode alterar o seu PIN enquanto uma carteira não puder ser lida. Tente novamente mais tarde.';

  @override
  String get backupDoneDeviceBound =>
      'As suas 12 palavras são a forma de restaurar esta carteira num novo telemóvel. As cópias de segurança e as transferências do telemóvel não levam a chave da sua carteira.';

  @override
  String get walletsShowQr => 'Mostrar código QR';

  @override
  String get seedHiddenWhileRecording =>
      'A sua frase de recuperação fica oculta enquanto o ecrã está a ser gravado.';

  @override
  String get seedScreenshotWarning =>
      'Fez uma captura de ecrã da sua frase de recuperação. Apague-a das suas fotografias para manter a sua carteira segura.';

  @override
  String lockedForTime(String time) {
    return 'Bloqueado durante $time';
  }

  @override
  String get customFee => 'Taxa personalizada';

  @override
  String get setLabel => 'Definir';

  @override
  String get standard => 'Normal';

  @override
  String get sendRouteDetails => 'Detalhes do percurso';

  @override
  String get sendRouteDetailsSubtitle => 'Quem move o dinheiro e para onde vai';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset na rede $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Em que rede está este endereço?';

  @override
  String get sendTapToChoose => 'Toque para escolher';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Esta carteira só pode enviar Bitcoin.';

  @override
  String get sendWhereTo => 'Para onde?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Taxa de rede $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Este código só pode ser pago a partir da sua carteira de gastos.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Este endereço está noutra rede. A seguir, escolha qual.';

  @override
  String get hwUnsignedTransactionCopied => 'Transação por assinar copiada';

  @override
  String get hwApproveOnLedger => 'Aprove no seu Ledger';

  @override
  String get hwApproveOnJade => 'Aprove no seu Jade';

  @override
  String get hwOtherWaysToSign => 'Outras formas de assinar';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Guarde o ficheiro da transação por assinar no seu cartão SD ou no armazenamento do dispositivo.';

  @override
  String get hwSaveUnsignedTransaction => 'Guardar transação por assinar';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copie a transação por assinar e cole-a na sua ferramenta de assinatura.';

  @override
  String get hwCopyUnsignedTransaction => 'Copiar transação por assinar';

  @override
  String get hwNerdFormat => 'Formato';

  @override
  String get hwNerdSize => 'Tamanho';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Impressão digital da carteira';

  @override
  String get hwNerdUnsignedTransaction => 'Transação por assinar';

  @override
  String get qrHavingTroubleScanning => 'Dificuldade em ler o código?';

  @override
  String get qrCouldNotBuild =>
      'Não foi possível criar o código QR para esta transação.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Esta transação é demasiado grande para um único código QR. Mude para Animado e o seu dispositivo de assinatura lê os $count quadros sozinho.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Esta transação é demasiado grande para um único código QR. Use o modo Animado.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'A seguir, aprova-a no seu dispositivo';

  @override
  String get sendPreparingTransaction => 'A preparar a transação…';

  @override
  String get sendDetectedLightningPayment => 'Pagamento Lightning';

  @override
  String get sendDetectedLightningAddress => 'Endereço Lightning';

  @override
  String get sendVerifiedByBranta => 'Verificado pela Branta';

  @override
  String get sendBrantaTampered =>
      'A Branta indica que este endereço foi trocado. Confirme-o com o destinatário antes de enviar.';

  @override
  String get sendDetectedBitcoinAddress => 'Endereço Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Endereço de carteira de gastos';

  @override
  String get sendDetectedEthereumStyleAddress => 'Endereço do tipo Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Endereço Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet já aparece junto das suas outras carteiras.';
  }

  @override
  String get sendCouldNotSend =>
      'Não foi possível enviar. Nada saiu da sua carteira.';

  @override
  String get sendCouldNotComplete =>
      'Não foi possível concluir este envio. Verifique a sua atividade antes de tentar novamente.';

  @override
  String get sendCouldNotEstimateFee =>
      'Não foi possível estimar a taxa. Tente novamente.';

  @override
  String get sendCouldNotPrepare =>
      'Não foi possível preparar este pagamento. Verifique o valor e o endereço e tente novamente.';

  @override
  String get scanCouldNotRead =>
      'Não foi possível ler esse código. Tente novamente.';

  @override
  String get scanSecretRefused =>
      'Este código parece uma frase de recuperação ou uma chave privada, não um endereço. Mantém-no privado.';

  @override
  String get walletImportCouldNotImport =>
      'Não foi possível importar esta carteira. Tente novamente.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Não foi possível resgatar este levantamento. Tente novamente.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Não foi possível ler esse ficheiro. Escolha o ficheiro da transação assinada e tente novamente.';

  @override
  String get hwCouldNotSignWithJade =>
      'Não foi possível assinar com o seu Jade. Verifique o dispositivo e tente novamente.';

  @override
  String get jadeErrorWrongDevice =>
      'Este Jade não é o que está emparelhado com esta carteira. Nada foi assinado. Use o Jade emparelhado ou volte a emparelhar este atualizando a impressão digital mestra da carteira.';

  @override
  String get medium => 'Média';

  @override
  String get claimFeeWarning => 'A taxa é mais de metade do valor do depósito';

  @override
  String get claimFeeExceedsDeposit => 'A taxa excede o valor do depósito';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Sobe';

  @override
  String get downLabel => 'Desce';

  @override
  String get backUpBannerTitle => 'Faça backup da carteira';

  @override
  String get backUpBannerSubtitle => 'Caso perca o telemóvel';

  @override
  String get backUpBannerAction => 'Fazer cópia';

  @override
  String get cancelOrder => 'Cancelar ordem';

  @override
  String get requestRefund => 'Pedir reembolso';

  @override
  String get unspent => 'NÃO GASTO';

  @override
  String get scanQrCode => 'Ler código QR';

  @override
  String get importFile => 'Importar ficheiro';

  @override
  String get confirmImport => 'Confirmar importação';

  @override
  String get openBitcoinApp => 'Abra a app Bitcoin';

  @override
  String get addWallet => 'Adicionar conta';

  @override
  String get recoveryPhrase => 'Frase de recuperação';

  @override
  String get qrError => 'Erro de QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Método';

  @override
  String get payout => 'Pagamento';

  @override
  String get maxSlippage => 'Slippage máximo';

  @override
  String get tapToRetry => 'Toque para tentar novamente';

  @override
  String get resolved => 'Resolvido';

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
    return 'Erro: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'O seu Ledger está ligado, mas a app Bitcoin ainda não está aberta.\\n\\nAbra a app Bitcoin no seu dispositivo Ledger e toque em Tentar novamente.';

  @override
  String get selectWalletType => 'Selecionar Tipo de Carteira';

  @override
  String get chooseDeviceForXpub => 'Escolha o dispositivo que gerou este xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Ligar ao $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Ler um código QR de endereço Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Encontre o endereço Bitcoin que quer acompanhar.';

  @override
  String get tapToScanQrCode => 'Toque abaixo para ler o código QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Colar um endereço Bitcoin da área de transferência';

  @override
  String get searchPredictions => 'Pesquisar previsões...';

  @override
  String get labelOptional => 'Etiqueta (opcional)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Ligar Jade';

  @override
  String get connectLedger => 'Ligar Ledger';

  @override
  String get target => 'Alvo';

  @override
  String get attention => 'Atenção';

  @override
  String get sdCard => 'Cartão SD';

  @override
  String get utxoDust => 'Poeira';

  @override
  String get coinMapAgeTitle => 'Idade';

  @override
  String get coinMapAgeDay => 'Menos de um dia';

  @override
  String get coinMapAgeMonth => 'Menos de um mês';

  @override
  String get coinMapAgeYear => 'Menos de um ano';

  @override
  String get coinMapAgeOlder => 'Mais de um ano';

  @override
  String coinMapDustLegend(String sats) {
    return 'Poeira abaixo de $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Moedas de poeira';

  @override
  String get coinMapSmallCoins => 'Moedas mais pequenas';

  @override
  String coinMapAgeShortHours(int count) {
    return '${count}h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '${count}d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '${count}m';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '${count}a';
  }

  @override
  String get pinsDoNotMatchRetry => 'Não coincidiu. Introduza novamente.';

  @override
  String get referrerFriendInvitedYou => 'Um amigo convidou-o';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Convide mais $count amigos para ganhar $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Volte a ligar o seu dispositivo';

  @override
  String get restoreAddAddressAgainRow => 'Volte a adicionar o endereço';

  @override
  String get restoreImportWalletAgainRow => 'Volte a importar a carteira';

  @override
  String removeWalletTitle(String name) {
    return 'Remover $name deste telemóvel?';
  }

  @override
  String get removeWalletHardwareBody =>
      'O seu bitcoin fica no seu dispositivo. Pode voltar a adicioná-lo quando quiser.';

  @override
  String get removeWalletViewOnlyBody =>
      'O Kute deixa de mostrar esta carteira. Nada é gasto nem movido.';

  @override
  String get removeWalletTrackedBody =>
      'O Kute deixa de acompanhar este endereço. Nada é gasto nem movido.';

  @override
  String get removeWalletHotBody =>
      'Só a pode recuperar com a sua frase de recuperação. Certifique-se de que a tem anotada.';

  @override
  String get removeWalletPasskeyBody =>
      'Pode voltar a adicioná-la mais tarde com a conta com que a criou.';

  @override
  String get removeWalletAction => 'Remover';

  @override
  String get forgotPinTitle => 'Esqueceu-se do PIN?';

  @override
  String get forgotPinBody =>
      'Volte a adicioná-la com a sua chave de acesso ou as 12 palavras.';

  @override
  String get forgotPinAction => 'Remover e recomeçar';

  @override
  String get walletTypeHardware => 'Carteira física';

  @override
  String get walletTypeViewOnly => 'Apenas consulta';

  @override
  String get walletTypeTracked => 'Endereço acompanhado';

  @override
  String get walletTypeBitcoin => 'Carteira Bitcoin';

  @override
  String get walletTypeKute => 'Carteira Kute';

  @override
  String get walletPublicKey => 'Chave pública da carteira';

  @override
  String get walletPublicKeyShowFull => 'Mostrar a chave completa';

  @override
  String get sparkRecoveryNote =>
      'A Spark é uma camada rápida por cima da Bitcoin onde a Kute guarda o seu saldo. Só você a controla. Uma carteira Bitcoin normal não mostra este saldo com estas palavras. Para o recuperar, restaure-as numa carteira que suporte Spark, como a Kute, a Wallet of Satoshi ou a Glow da Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nunca partilhe estas palavras. Quem as tiver pode levar tudo o que está nesta carteira.';

  @override
  String get viewOnlyWalletTitle => 'Carteira apenas de consulta';

  @override
  String get seedWordsViewOnlyNote =>
      'Esta carteira é apenas de consulta. As chaves não estão neste telemóvel, por isso não há frase de recuperação para mostrar.';

  @override
  String get exportCollectingActivity => 'A recolher a sua atividade';

  @override
  String get exportBuildingReport => 'A criar o seu relatório';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Informação para o suporte e opções técnicas';

  @override
  String get settingsServerDefault => 'Predefinido';

  @override
  String get settingsServerCustom => 'Personalizado';

  @override
  String get settingsServerCustomSubtitle => 'O seu próprio servidor';

  @override
  String get settingsMoreServers => 'Mais servidores';

  @override
  String get settingsServerAddress => 'Endereço do servidor';

  @override
  String get settingsServerAddressExample =>
      'Por exemplo electrum.exemplo.com:50002';

  @override
  String get settingsServerFormatError =>
      'Introduza um endereço de servidor como electrum.exemplo.com:50002 ou um endereço https.';

  @override
  String get importScanQrDescription =>
      'Leia o código QR mostrado no seu dispositivo';

  @override
  String get importFileDescription =>
      'Carregue o ficheiro exportado pelo seu dispositivo';

  @override
  String get importPasteDescription => 'Cole a chave aqui';

  @override
  String get importPasteHint => 'Cole a chave pública do seu dispositivo';

  @override
  String get importKeyLooksGood => 'Parece bem';

  @override
  String get importCustomPath => 'Personalizado';

  @override
  String get importWhereIsQr => 'Onde encontro o código QR?';

  @override
  String get scannerKeepInFrame => 'Mantenha o código dentro da moldura';

  @override
  String get trackAddressPasteHint => 'Cole um endereço Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Pode acompanhar este endereço, mas não pode enviar a partir dele.';

  @override
  String get trackAddressHeroTitle => 'Acompanhar um endereço Bitcoin';

  @override
  String get trackAddressHeroSubtitle => 'Veja o saldo e a atividade no Kute.';

  @override
  String get settingsBackupAndRecovery => 'Cópia de segurança e recuperação';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Ver a sua frase de recuperação';

  @override
  String get recoveryPhraseCopied =>
      'Frase de recuperação copiada. A área de transferência é limpa em 60 segundos.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Não foi possível mostrar a frase de recuperação de $walletName. Tente novamente.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Não foi possível carregar a sua frase de recuperação. Tente novamente.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Introduza o PIN para ver a frase de recuperação';

  @override
  String get recoveryPhraseInvalid =>
      'Estas palavras não formam uma frase de recuperação válida. Verifique cada palavra e tente novamente.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Introduza a sua frase de recuperação para recuperar a sua carteira.';

  @override
  String get recoveryPhraseSectionLabel => 'Frase de recuperação';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Não foi possível encontrar a sua carteira. Tente novamente ou inicie sessão com as suas 12 palavras.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Não foi possível abrir essa carteira. Tente novamente ou inicie sessão com as suas 12 palavras.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Não foi encontrada nenhuma carteira. Inicie sessão com as suas 12 palavras.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Desbloquear com $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Configure a sua carteira';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'O Kute usa $method para proteger a sua carteira. Não há nada para anotar.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Usar $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'O seu acesso fica guardado na sua $account. Mantenha essa conta e poderá voltar a entrar num telemóvel novo.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'conta Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'conta Google';

  @override
  String get passkeyChoiceCancelled =>
      'Configuração cancelada. Nada foi criado.';

  @override
  String get passkeyBackupSyncing => 'A sincronizar a sua cópia de segurança…';

  @override
  String get passkeyFinishBackupTitle => 'Termine de guardar esta carteira';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Guarda o nome, nunca as suas chaves';

  @override
  String get passkeyFinishBackupBody =>
      'Confirme com a sua passkey para guardar o nome desta carteira, para que um novo telemóvel a encontre. As suas chaves nunca são partilhadas.';

  @override
  String get passkeyFinishBackupFailed =>
      'Não foi possível guardar o nome desta carteira. Verifique a ligação e tente novamente.';

  @override
  String get passkeyCreateNewTitle => 'Nenhuma passkey encontrada';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nada foi criado. Criar uma nova passkey para esta carteira com $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Criar uma nova passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Não foi possível configurar $method. A sua carteira foi criada com palavras de recuperação.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'impressão digital';

  @override
  String get biometricFaceUnlock => 'desbloqueio facial';

  @override
  String get confirmationAddressTracked => 'Endereço adicionado';

  @override
  String get errorCopyCreateWallet =>
      'Não foi possível criar a sua carteira. Tente novamente.';

  @override
  String get errorCopySetPin =>
      'Não foi possível guardar o seu PIN. Tente novamente.';

  @override
  String get errorCopyUnlock =>
      'Não foi possível desbloquear o Kute. Tente novamente.';

  @override
  String get errorCopyRecoverWallet =>
      'Não foi possível recuperar esta carteira. Verifique as palavras e tente novamente.';

  @override
  String get errorCopyImportWallet =>
      'Não foi possível adicionar esta carteira. Tente novamente.';

  @override
  String get errorCopyTrackAddress =>
      'Não foi possível adicionar este endereço. Tente novamente.';

  @override
  String get errorCopyReadFile =>
      'Não foi possível ler esse ficheiro. Tente novamente.';

  @override
  String get errorCopyExport =>
      'Não foi possível criar o seu relatório. Tente novamente.';

  @override
  String get errorCopyChangePin =>
      'Não foi possível atualizar o seu PIN. Tente novamente.';

  @override
  String get restoreWriteFailedPlain =>
      'O Kute não conseguiu guardar esta carteira neste telemóvel. Nada foi apagado. Tente novamente.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Esta rota está temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get pleaseSetUpPINFirst => 'Configure primeiro o seu PIN';

  @override
  String connectingToDevice(String device) {
    return 'A ligar a $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Falha ao obter os dados da carteira.';

  @override
  String get enterPINOnJadeDevice => 'Introduza o PIN no dispositivo Jade...';

  @override
  String get orderCancelled => 'Ordem cancelada';

  @override
  String get cannotSellTokenUnavailable =>
      'Não é possível vender: ID do token indisponível';

  @override
  String soldShares(String shares, String outcome) {
    return 'Vendeu $shares unidades de $outcome';
  }

  @override
  String get loadingAccount => 'A carregar a sua conta...';

  @override
  String get outcomeNotAvailable =>
      'Este resultado ainda não está disponível para trading.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Ordem colocada: $shares unidades de $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'O trading está restrito na região em que a sua ligação à internet parece estar. Se não é aí que está, verifique as definições de VPN.';

  @override
  String get ohlcOpen => 'Abertura: ';

  @override
  String get ohlcHigh => 'Máximo: ';

  @override
  String get ohlcLow => 'Mínimo: ';

  @override
  String get ohlcClose => 'Fecho: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Fale-nos um pouco de si';

  @override
  String get betaSurveySubtitle =>
      'Isto ajuda-nos a adaptar a Kute a pessoas como você. Totalmente opcional.';

  @override
  String get betaSurveyGender => 'GÉNERO';

  @override
  String get betaSurveyMale => 'Masculino';

  @override
  String get betaSurveyFemale => 'Feminino';

  @override
  String get betaSurveyAge => 'FAIXA ETÁRIA';

  @override
  String get betaSurveyContinue => 'Continuar';

  @override
  String get betaSurveySkip => 'Saltar este passo';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'O mínimo é $amount por ordem.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'O máximo é $amount por ordem.';
  }

  @override
  String get cashAppWaitingPayment => 'A aguardar o seu pagamento';

  @override
  String get cashAppScanInvoice =>
      'Ou leia a fatura com qualquer carteira Lightning.';

  @override
  String get cashAppCopyInvoice => 'Copiar fatura';

  @override
  String get cashAppInvoiceCopied => 'Fatura copiada';

  @override
  String get cashAppWaitingForApp => 'A aguardar o Cash App';

  @override
  String get cashAppOpenAgain => 'Abrir o Cash App novamente';

  @override
  String get cashAppRefundNote => 'Se já pagou, o valor será reembolsado.';

  @override
  String get cashAppPaymentWindowEnded => 'Prazo de pagamento terminado';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'O prazo de pagamento terminou. A verificar o estado final.';

  @override
  String get cashAppCheckStatus => 'Verificar estado';

  @override
  String get cashAppCreateNewPurchase => 'Criar nova compra';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'A compra anterior continua na Atividade. Qualquer pagamento já enviado continuará a ser acompanhado.';

  @override
  String get cashAppCancelPurchase => 'Cancelar compra';

  @override
  String get cashAppCancelPurchaseTitle => 'Cancelar esta compra?';

  @override
  String get cashAppCancelPurchaseBody =>
      'A fatura é removida da Atividade e nada mais é esperado dela. Cancele apenas se ainda não enviou o pagamento na Cash App. Um pagamento já enviado continua a chegar.';

  @override
  String get cashAppKeepPurchase => 'Manter';

  @override
  String get cashAppPurchaseCancelled => 'Compra cancelada';

  @override
  String get cashAppInvoice => 'Fatura do Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin comprado';

  @override
  String get cashAppDollarsPurchased => 'Dólares comprados';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Não foi possível obter um endereço de receção para $name. Tente novamente.';
  }

  @override
  String get openCashApp => 'Abrir Cash App';

  @override
  String get purchaseProcessing => 'A processar a sua compra...';

  @override
  String get purchaseFailed => 'A compra falhou';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get shareLink => 'Partilhar';

  @override
  String get deletePayLink => 'Eliminar';

  @override
  String get receiveInto => 'Receber em';

  @override
  String get receiveScanOrShareSubtitle =>
      'Leia ou partilhe este código para receber pagamentos.';

  @override
  String get receiveSyncingWalletCaption =>
      'A sincronizar a sua carteira. O endereço vai aparecer dentro de momentos.';

  @override
  String get receiveBeneficiary => 'Beneficiário';

  @override
  String get receiveFailedToGetRate => 'Não foi possível obter a cotação';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Erro de rede. Toque para tentar novamente.';

  @override
  String get receiveUsdcWalletNotReady =>
      'A tua conta de Previsões ainda está a ser configurada. Tenta novamente dentro de momentos.';

  @override
  String get receiveConnectionFailed => 'A ligação falhou.';

  @override
  String get receiveAuthenticationFailed => 'A autenticação falhou.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Não foi possível verificar o endereço no Jade.';

  @override
  String get receivePickANewHandle =>
      'Escolha um novo identificador que as pessoas vão usar para lhe pagar.';

  @override
  String get receiveQrFormatUnified => 'Unificado';

  @override
  String get receiveQrFormatBitcoinOnly => 'Apenas Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Apenas Lightning';

  @override
  String get receiveQrCodeLabel => 'Código QR';

  @override
  String get receiveCopyAndPaste => 'Copiar e colar';

  @override
  String get receiveSigningCancelledOrFailed =>
      'A assinatura foi cancelada ou falhou.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Verifique se estes dados correspondem ao que o seu dispositivo apresenta.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'A enviar $amount $unit de Bitcoin para $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Usa PIN por QR? Desbloqueie primeiro o seu Jade aqui';

  @override
  String get receiveConnecting => 'A ligar...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Verifique o endereço e o montante no ecrã do seu Jade antes de confirmar.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Verifique o endereço e o montante no ecrã do seu Ledger antes de confirmar.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Este pedido de levantamento não tem saldo disponível.';

  @override
  String get receiveLightningWithdrawal => 'Levantamento Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Este link de levantamento já foi utilizado.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Este link de levantamento expirou.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Não foi possível contactar o serviço de levantamentos. Verifique a sua ligação e tente novamente.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Não foi encontrado nenhum código QR nessa imagem.';

  @override
  String get receiveCameraUnavailable => 'Câmara indisponível';

  @override
  String get receiveProcessing => 'A processar...';

  @override
  String get receiveGallery => 'Galeria';

  @override
  String get walletsSpendingAccountSection => 'Conta de gastos';

  @override
  String get walletsHardwareWalletsSection => 'Carteiras físicas';

  @override
  String get walletsWatchAnAddressSection => 'Acompanhar um endereço';

  @override
  String get walletsBank => 'Banco';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Ligações bancárias. Brevemente.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon =>
      'Importação de exchange. Brevemente.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Brevemente.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Brevemente.';

  @override
  String get walletsSoon => 'Brevemente';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Não foi possível ligar ao seu $device.';
  }

  @override
  String get walletsConnectionFailed => 'Falha na ligação';

  @override
  String get walletsAuthenticationFailed => 'Falha na autenticação';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Desbloqueie o seu Jade e navegue até Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Está a usar o PIN por QR? Desbloqueie primeiro o seu Jade aqui';

  @override
  String get walletsJadeQrAppearScan =>
      'Um código QR aparecerá no ecrã do Jade. Toque abaixo para o ler.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'No seu $device, navegue até Export Xpub e apresente o código QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Toque abaixo para ler o código QR do seu dispositivo.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Ligue o seu Jade e certifique-se de que o Bluetooth está ativado.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Toque abaixo para ligar. Introduza o seu PIN quando solicitado no Jade.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Feche completamente o Ledger Live no seu computador e telemóvel.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Ligue e desbloqueie o seu dispositivo Ledger.';

  @override
  String get walletsAdvanced => 'Avançado';

  @override
  String get walletsAddressType => 'Tipo de endereço';

  @override
  String get walletsAddressTypeHelper =>
      'A maioria das carteiras modernas usa Native SegWit. Só altere isto se o seu dispositivo o indicar.';

  @override
  String get walletsDerivationPath => 'Caminho de derivação';

  @override
  String get walletsUsingCustomPathWarning =>
      'A usar um caminho personalizado. Certifique-se de que corresponde à sua carteira física.';

  @override
  String get walletsConnect => 'Ligar';

  @override
  String get walletsImportXpubExplainer =>
      'Liga o teu dispositivo para importar a chave pública. A Kute mostra saldos e recebe fundos enquanto as tuas chaves ficam no dispositivo.';

  @override
  String get walletsInvalidKeyHint =>
      'Isto ainda não parece uma chave pública válida';

  @override
  String get walletsInvalidAddressHint =>
      'Isto ainda não parece um endereço Bitcoin válido';

  @override
  String get walletsOtherWaysToImport => 'Outras formas de importar';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Ligue o seu Jade e desbloqueie-o com o seu PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Certifique-se de que o Bluetooth está ligado em ambos os dispositivos.';

  @override
  String get walletsFixKeepJadeClose =>
      'Mantenha o Jade perto do seu telemóvel.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Feche o Ledger Live no seu computador e telemóvel.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Desbloqueie o seu Ledger e abra a aplicação Bitcoin.';

  @override
  String get walletsTryAgain => 'Tentar novamente';

  @override
  String get walletsSupportedModels => 'Modelos suportados';

  @override
  String walletsExportWalletToFile(String device) {
    return 'No seu $device, exporte a sua carteira para um ficheiro (cartão SD ou armazenamento).';
  }

  @override
  String get walletsTapToImportFile => 'Toque abaixo para importar o ficheiro.';

  @override
  String get walletsTrackedAddress => 'Endereço acompanhado';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Nenhuma frase de recuperação guardada para esta carteira.';

  @override
  String get walletsNoAddressStored =>
      'Nenhum endereço guardado para esta carteira.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Seguro de partilhar. Qualquer pessoa com isto pode ver o saldo e o histórico desta carteira, mas não pode gastar.';

  @override
  String get walletsNoXpubStored => 'Nenhum xpub guardado para esta carteira.';

  @override
  String get walletsXpubSafeToShare =>
      'Seguro de partilhar para aplicações apenas-consulta. Não concede acesso para gastar.';

  @override
  String get accountName => 'Nome da conta';

  @override
  String get walletsCheckingYourDevice => 'A verificar o seu dispositivo…';

  @override
  String get walletsNotAvailableOnDevice => 'Não disponível neste dispositivo.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Sem frase de recuperação para gerir.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Em alternativa, anotará uma frase de recuperação de 12 palavras.';

  @override
  String get walletsShown12WordsWarning =>
      'Ser-lhe-á mostrada uma frase de recuperação de 12 palavras. Qualquer pessoa que a tenha pode aceder à sua carteira. Anote-a num local seguro.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Partilhe o seu código e ganhe até $rate do que a Kute gera com os amigos que convidar.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Partilhe o seu código e ganhe uma parte do que a Kute gera com os amigos que convidar.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Estou a usar a Kute. Adere com o meu link e obtém $discount de desconto nas taxas Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Estou a usar a Kute. Adere com o meu link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Estou a usar a Kute. Adere com o meu código $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Estou a usar a Kute. Adere com o meu código $code e obtém $discount de desconto nas taxas Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Confirme o convite do seu amigo para obter $discount de desconto nas taxas Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Confirme o convite do seu amigo.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Se um amigo o convidou, introduza o código dele para obter $discount de desconto nas taxas Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Se um amigo o convidou, introduza o código dele.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Convide amigos e receba uma parte do que a Kute ganha com eles.';

  @override
  String get accountCouldntLoadEarnData =>
      'Não foi possível carregar os seus dados de Rendimento';

  @override
  String get accountTryAgain => 'Tentar novamente';

  @override
  String get accountCopyLink => 'Copiar link';

  @override
  String get accountLinkCopied => 'Link copiado';

  @override
  String get accountCodeCopied => 'Código copiado';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Estou a usar a Kute. Junta-te com o meu link e ganha $discount de desconto nas taxas Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Estou a usar a Kute. Junta-te com o meu código $code e ganha $discount de desconto nas taxas Kute.';
  }

  @override
  String get accountPendingPayout => 'Pagamento pendente';

  @override
  String get accountPaidToDate => 'Pago até à data';

  @override
  String get accountEarnings => 'Ganhos';

  @override
  String get accountNotEnoughDataYet => 'Ainda não há dados suficientes';

  @override
  String accountDaysAbbrev(int days) {
    return '${days}d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate com $count amigos';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Os amigos têm $discount de desconto nas taxas Kute enquanto estiverem consigo.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Ganhe $rate das taxas dos seus amigos';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Eles têm $discount de desconto nas taxas Kute';
  }

  @override
  String get referralShareInvite => 'Partilhar convite';

  @override
  String get referralFriendsJoined => 'Amigos registados';

  @override
  String get referralYourRate => 'A sua percentagem';

  @override
  String get referralTopRate => 'Está na percentagem máxima';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count amigos',
      one: '1 amigo',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Partilhe o seu link';

  @override
  String get referralStepShareLine => 'Envie o seu link ou código aos amigos.';

  @override
  String get referralStepJoin => 'Registam-se e negoceiam';

  @override
  String referralStepEarn(String rate) {
    return 'Ganha $rate das taxas deles';
  }

  @override
  String get accountPayments => 'Pagamentos';

  @override
  String get accountYourFriends => 'Os seus amigos';

  @override
  String accountUserNumber(int number) {
    return 'Utilizador #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Tem o código de um amigo?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Introduza-o para dar crédito ao seu amigo e receber $discount de desconto nas taxas Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Introduza-o para dar crédito ao seu amigo.';

  @override
  String get accountCodeHint => 'CÓDIGO';

  @override
  String get accountApplyCode => 'Aplicar código';

  @override
  String accountCodeApplied(String discount) {
    return 'Código aplicado. Agora tem $discount de desconto nas taxas Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Código aplicado.';

  @override
  String get accountCodeDoesntExist => 'Esse código não existe.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Já tem um código de amigo definido.';

  @override
  String get accountCodeEntryClosed =>
      'A introdução de códigos fecha após 7 dias.';

  @override
  String get accountCantUseOwnCode => 'Não pode usar o seu próprio código.';

  @override
  String get accountSomethingWentWrong => 'Algo correu mal. Tente novamente.';

  @override
  String get accountFollowSystemTheme => 'Seguir o tema do sistema';

  @override
  String get accountThemeMatchesDevice => 'O tema acompanha o seu dispositivo';

  @override
  String get accountPreparingExport => 'A preparar a exportação...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'A carregar $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Carteira $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Não foi possível contactar $input. Verifique o host e a porta, ou escolha um servidor predefinido.';
  }

  @override
  String get accountWallet => 'Carteira';

  @override
  String get accountHardwareWallets => 'Carteiras físicas';

  @override
  String get accountWatchOnly => 'Apenas-consulta';

  @override
  String get accountOpenPositions => 'Posições abertas';

  @override
  String get accountSpendableBalance => 'Saldo disponível';

  @override
  String get betCouldNotLoadTopic =>
      'Não foi possível carregar este tema. Puxe para tentar novamente.';

  @override
  String get betNoOpenMarketsInTopic =>
      'De momento, não há mercados abertos neste tema.';

  @override
  String betMinimumBetIs(String amount) {
    return 'O mínimo é $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limite';

  @override
  String get betLimitPrice => 'Preço limite';

  @override
  String betMarketPrice(String price) {
    return 'Mercado $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Pode executar imediatamente ao seu preço ou melhor. As unidades não executadas ficam em Ordens abertas até serem executadas ou canceladas.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Colocar $amount com limite a $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Colocar $amount em $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Colocar $amount';
  }

  @override
  String get betPredictionPlaced => 'Previsão registada';

  @override
  String get betCouldNotPlacePrediction =>
      'Não foi possível registar a previsão';

  @override
  String get betFundsSafeRetryOrClose =>
      'Os seus fundos estão seguros. Tente novamente ou feche. Nada ficou preso.';

  @override
  String get betPlacingOrder => 'A colocar a ordem';

  @override
  String get betSendingBitcoin => 'A enviar bitcoin';

  @override
  String get betContactingPolymarket => 'A contactar a Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Mude para a sua carteira de gastos';

  @override
  String get betAddSpendingWallet => 'Adicionar uma carteira de gastos';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'As previsões são feitas a partir da sua carteira de gastos. A sua conta atual é apenas de assinatura e não pode colocar ordens.';

  @override
  String get betNeedSpendingWallet =>
      'Precisa de uma carteira de gastos para fazer previsões. Contas de hardware, apenas de visualização e monitorizadas não podem assinar ordens.';

  @override
  String get betSwitchWallet => 'Mudar de carteira';

  @override
  String get betCreateSpendingWallet => 'Criar carteira de gastos';

  @override
  String betYesPrice(String price) {
    return 'Sim $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Não $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'A colocar a ordem...';

  @override
  String get betCurrentValue => 'Valor atual';

  @override
  String betPercentChance(String percent) {
    return '$percent% de probabilidade';
  }

  @override
  String get betShares => 'Unidades';

  @override
  String get betInvested => 'Investido';

  @override
  String betEndsDate(String date) {
    return 'Termina a $date';
  }

  @override
  String get betNoHistoryYet => 'Ainda sem histórico';

  @override
  String get betClosingConditions => 'Condições de fecho';

  @override
  String get betMarketCategory => 'Mercado';

  @override
  String get betLiveUpper => 'EM DIRETO';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Termina em';

  @override
  String get betYesChance => 'Probabilidade de Sim';

  @override
  String get betAwaitingLiquidity => 'Ainda não está aberto';

  @override
  String get betNoPricesYet => 'Ainda sem preços';

  @override
  String get betTapMarketToPredict => 'Toque num mercado para prever';

  @override
  String get betMarketsSuffix => 'mercados';

  @override
  String get betNo => 'Não';

  @override
  String get betDraw => 'Empate';

  @override
  String get bet24hVolume => 'Volume 24h';

  @override
  String get betTotalVolume => 'Volume total';

  @override
  String get betLiquidity => 'Liquidez';

  @override
  String get betMarketInfo => 'Informações do mercado';

  @override
  String get betLivestream => 'Transmissão em direto';

  @override
  String get betAbout => 'Sobre';

  @override
  String get betResolution => 'Resolução';

  @override
  String get betMarketCreated => 'Mercado criado';

  @override
  String get betTradingIsOpen => 'Negociação aberta';

  @override
  String get betTradingActive => 'Negociação ativa';

  @override
  String get betBuyAndSellShares => 'Compre e venda unidades';

  @override
  String get betMarketCloses => 'Fecho do mercado';

  @override
  String get betDateTbd => 'Data por definir';

  @override
  String get betWinnersPaid => 'Os vencedores recebem \$1,00 por unidade';

  @override
  String get betGroupMoneyline => 'Vencedor';

  @override
  String get betGroupSpread => 'Desvantagem';

  @override
  String get betGroupTotals => 'Acima-Abaixo';

  @override
  String get betGroupProps => 'Outras previsões';

  @override
  String get betGroupOther => 'Outros';

  @override
  String betLimitSellPlaced(String price) {
    return 'Venda limitada enviada a $price. Acompanhe as unidades não executadas em Ordens abertas.';
  }

  @override
  String get betPositionSold => 'Posição vendida';

  @override
  String get betCouldNotSell => 'Não foi possível vender';

  @override
  String get betSharesSafeRetryOrClose =>
      'As suas unidades estão seguras. Tente novamente ou feche. Nada ficou preso.';

  @override
  String get betSellAt => 'Vender a';

  @override
  String betSharesCount(String count) {
    return '$count unidades';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Méd. $avg  ·  Agora $now';
  }

  @override
  String get betSellingEllipsis => 'A vender...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Vender a $price · limite';
  }

  @override
  String get betPlaceLimit => 'Definir preço limite';

  @override
  String get sellNow => 'Vender agora';

  @override
  String get betPositionCleared => 'Posição encerrada';

  @override
  String get predictDustSellError =>
      'Já ninguém está a comprar este resultado. Está a valer praticamente \$0, por isso estas unidades não podem ser vendidas. Quando o mercado fechar, pode encerrar a posição.';

  @override
  String get betAlreadyClaimedRefreshing => 'Já resgatado. A atualizar…';

  @override
  String get betClaimNothingHeld =>
      'Já vendida ou resgatada. Não há mais nada a resgatar nesta previsão.';

  @override
  String betClaimResultRecording(String amount) {
    return 'A Polymarket ainda está a registar este resultado. Os teus $amount ficam prontos a resgatar dentro de minutos.';
  }

  @override
  String get betNoPayout => 'Sem pagamento';

  @override
  String betClaimAmount(String amount) {
    return 'Resgatar $amount';
  }

  @override
  String get betClearPosition => 'Encerrar posição';

  @override
  String get betOpenOrders => 'Ordens abertas';

  @override
  String get betLoadingEllipsis => 'A carregar…';

  @override
  String get betNoRestingOrders =>
      'Sem ordens em espera.\nAs ordens limitadas que colocar aparecem aqui.';

  @override
  String get betCouldNotCancel => 'Não foi possível cancelar. Tente novamente.';

  @override
  String get betBuyUpper => 'COMPRAR';

  @override
  String get betSellUpper => 'VENDER';

  @override
  String get betOrder => 'Ordem';

  @override
  String get betLimitPending => 'Limite · pendente';

  @override
  String betExecutesAt(String price) {
    return 'Executa a $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Compra quando o preço descer até $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Compra quando o preço atingir $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Vende quando o preço subir até $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Vende quando o preço atingir $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Comprar $count unidades · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Vender $count unidades · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% executado, correspondência parcial';
  }

  @override
  String get betRestingBuyNote =>
      'Em espera no livro de ordens. Só aparece nas suas posições quando for executada.';

  @override
  String get betRestingSellNote =>
      'Em espera no livro de ordens. As suas unidades ficam retidas até ser executada.';

  @override
  String get betRoutingToBitcoinWallet =>
      'A encaminhar para a sua carteira Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'TERMINA $time';
  }

  @override
  String get depositToPickerTitle => 'Depositar em';

  @override
  String get depositPickHowYouWantToPay => 'Escolha como quer pagar.';

  @override
  String get homeNavConversionStarted => 'Conversão iniciada';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Endereço Bitcoin, Lightning ou Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Do seu Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Endereço não identificado';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Escolha uma rede na folha para continuar';

  @override
  String get sendOtherCrypto => 'Outra cripto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Onde deve chegar o dinheiro?';

  @override
  String get sendWalletChangedMidPrepare =>
      'A carteira mudou durante a preparação. Toque em Tentar novamente para reconstruir com a carteira atual.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Este montante está abaixo do mínimo da rede para uma transação on-chain. Tente um montante maior ou escolha uma taxa mais baixa.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldo insuficiente para cobrir o montante mais a taxa de rede. Reduza o montante ou toque em 100% para enviar tudo.';

  @override
  String get sendFeeChangedTryAgain =>
      'A taxa de rede mudou desde a revisão. Nada saiu da sua carteira. Tente novamente para ver o novo montante.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'O endereço de destino é inválido.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Esta carteira envia Bitcoin on-chain. Mude para a carteira de gastos para pagar por Lightning.';

  @override
  String get sendFromPickerTitle => 'Enviar de';

  @override
  String get sendHowMuchBitcoin => 'Quanto Bitcoin?';

  @override
  String get sendHowMuch => 'Quanto?';

  @override
  String get sendWhereShouldItLand => 'Onde deve chegar?';

  @override
  String get sendReview => 'Rever';

  @override
  String get sendConfirmTheDetails => 'Confirme os detalhes.';

  @override
  String get sendSign => 'Assinar';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Assine a transação no seu dispositivo.';

  @override
  String get sendCalculatingEllipsis => 'A calcular…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Cotação em tempo real · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Cotação em tempo real · $provider · taxa de $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Disponível · $balance';
  }

  @override
  String get sendEstimatedTime => 'Tempo estimado';

  @override
  String get sendNetworkSpeed => 'Velocidade da rede';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Necessário ₿$needed · disponível ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Montante demasiado pequeno para um envio on-chain. Aumente o montante.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'O montante está abaixo do mínimo da rede. Aumente o montante.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'O endereço de destino é inválido.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Taxa de encaminhamento';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Este pedido de pagamento só suporta Lightning. Mude para uma carteira com suporte Lightning para pagar.';

  @override
  String get sendPasteBitcoinAddress => 'Cole um endereço Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Cole um endereço ou @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Esta carteira envia Bitcoin on-chain. Mude para a carteira de gastos para pagar por Lightning.';

  @override
  String get sendSendingEllipsis => 'A enviar…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Os fundos saem da sua carteira imediatamente';

  @override
  String get sendBuildingUnsignedTransaction =>
      'A construir transação não assinada…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Não foi possível preparar a transação';

  @override
  String get sendUnknownError => 'Erro desconhecido';

  @override
  String get sendSendFailed => 'Falha no envio';

  @override
  String get sendReadyToSend => 'Pronto a enviar';

  @override
  String get sendSteps => 'Passos';

  @override
  String get sendProgress => 'Progresso';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Não feche a aplicação enquanto isto termina.';

  @override
  String get activityTracked => 'Monitorizadas';

  @override
  String get activitySignerDevices => 'Dispositivos de assinatura';

  @override
  String get activityNoAccountsMatchAction =>
      'Nenhuma conta corresponde a esta ação.';

  @override
  String get activityUtxos => 'Moedas';

  @override
  String get activityBitcoinWaiting => 'Bitcoin à espera';

  @override
  String get activityTapToAddToWallet => 'Toque para adicionar à carteira';

  @override
  String get activityDepositWaiting => 'Depósito à espera';

  @override
  String get activityTapToAddToBalance => 'Toque para o adicionar ao seu saldo';

  @override
  String get activityAddingToBalance => 'A adicionar ao seu saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'A confirmar · $current de 3';
  }

  @override
  String get depositStatusWaitingFee => 'À espera de uma taxa mais baixa';

  @override
  String get depositStatusFailed => 'Ainda não foi possível adicionar';

  @override
  String get depositAutoAfterConfirmations =>
      'É adicionado automaticamente, muitas vezes em minutos e no máximo após 3 confirmações. A partir da primeira confirmação, poderá resgatá-lo mais cedo, mediante uma taxa.';

  @override
  String get activityClaimNowAvailable => 'Já pode resgatar';

  @override
  String get depositReasonFeeHigh =>
      'A taxa para o adicionar agora está invulgarmente alta. É adicionado automaticamente quando a taxa baixar, ou pode resgatá-lo agora.';

  @override
  String get depositReasonFailed =>
      'Ainda não foi possível adicioná-lo. Tente novamente.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Resgatar agora · taxa de $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Taxa para resgatar agora';

  @override
  String get depositWaitForLowerFee => 'Esperar por uma taxa mais baixa';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount está à espera de ser adicionado ao seu saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Confirmar uma taxa até $fee';
  }

  @override
  String get depositClaimFailedTitle =>
      'Não foi possível adicionar a sua bitcoin';

  @override
  String get activityAddToWallet => 'Adicionar à carteira';

  @override
  String get activityArriving => 'A chegar';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current de 3 confirmações';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current de 3 confirmações. O seu bitcoin fica pronto a usar até à terceira, muitas vezes antes.';
  }

  @override
  String get activityFeeLimit => 'Limite de taxa';

  @override
  String activityUpToAmount(String amount) {
    return 'Até $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Calculada quando adicionar';

  @override
  String get activityBitcoinAdded => 'Bitcoin adicionado à sua carteira';

  @override
  String get activityBitcoinAddedPending =>
      'Pode demorar alguns minutos a aparecer no seu saldo.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Adicionar este bitcoin precisa de uma taxa de rede de $amount, acima do seu limite. Aumente o limite em Avançado e tente novamente.';
  }

  @override
  String get receiveMoreOptions => 'Mais opções';

  @override
  String get investingTrailingStop => 'Stop móvel';

  @override
  String get receiveCreateRequest => 'Criar pedido';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Envie USDC na Polygon. É convertido em bitcoin assim que chegar.';

  @override
  String get receiveSendUsdcOnPolygon => 'Envie USDC na Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'USDC em ponte (USDC.e) também é aceite.';

  @override
  String get activityChangeOutput => 'Troco';

  @override
  String get activityNetworkFee => 'Taxa de rede';

  @override
  String get activityOtherOutputs => 'Outros';

  @override
  String get activityNeedsAttention => 'Precisa de atenção';

  @override
  String get activityStatusCode => 'Código de estado';

  @override
  String get activityNoLongerTracked => 'Já não acompanhado';

  @override
  String get activityLegacyOrderNote =>
      'O Kute já não suporta este fornecedor, por isso este pedido não é atualizado. Os detalhes mostram o último estado que o Kute viu.';

  @override
  String get activityTrackExchange => 'Acompanhar esta conversão';

  @override
  String get activityViewOnBlockchain => 'Ver na blockchain';

  @override
  String get searchIdlePrompt => 'Pesquisar transações, Previsões e Investir';

  @override
  String get searchInvestingMarket => 'Mercado de Investir';

  @override
  String get searchCryptoMarkets => 'Mercados cripto';

  @override
  String get activitySender => 'Remetente';

  @override
  String get depositAddFailed =>
      'Não foi possível adicionar este bitcoin à sua carteira. Tente novamente.';

  @override
  String get receiveRequestFailed =>
      'Não foi possível criar o pedido de pagamento. Tente novamente.';

  @override
  String get receiveDepositAddressFailed =>
      'Não foi possível criar um endereço de depósito. Tente novamente.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Outras moedas só podem chegar à sua carteira de gastos. Mude para ela e tente novamente.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Esta moeda e esta rede ainda não estão disponíveis para depósitos. Escolha outra.';

  @override
  String get activityStables => 'Estáveis';

  @override
  String get activityBitcoinWallet => 'Carteira Bitcoin';

  @override
  String get activityNoBalancesYet => 'Ainda sem saldos';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moedas',
      one: '1 moeda',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'linha ao vivo';

  @override
  String get activityToday => 'Hoje';

  @override
  String get activityYesterday => 'Ontem';

  @override
  String activityRowBought(String name) {
    return 'Comprou · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Vendeu · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Ganhou · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Perdeu · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Previsão · $name';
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
    return 'Reduziu $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidado $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'para $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'de $name';
  }

  @override
  String get activityRowDeposit => 'Depósito';

  @override
  String get activityRowWithdraw => 'Levantamento';

  @override
  String get activityNoTransactionsYet => 'Ainda sem transações';

  @override
  String get activityDollar => 'Dólar';

  @override
  String get activityBlock => 'Bloco';

  @override
  String get activityTxHash => 'Hash da transação';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'A aguardar depósito';

  @override
  String get activityDepositReceived => 'Depósito recebido';

  @override
  String get activityApproved => 'Aprovado';

  @override
  String get activityProcessingEllipsis => 'A processar…';

  @override
  String get usdAccountTab => 'Dólares';

  @override
  String activityFromAmount(String amount) {
    return 'de $amount';
  }

  @override
  String get activityUnclaimed => 'Por resgatar';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'A sua carteira';

  @override
  String get activityReference => 'Referência';

  @override
  String get activityDepositNetwork => 'Rede de depósito';

  @override
  String get activityReceiveNetwork => 'Rede de receção';

  @override
  String get activityWithdrawalAddress => 'Endereço de levantamento';

  @override
  String get activityExchangeId => 'ID da conversão';

  @override
  String get activityInvoicePaidByCashApp => 'Fatura paga pelo Cash App';

  @override
  String get activityDeliveredTo => 'Entregue em';

  @override
  String get activityRefundAddress => 'Endereço de reembolso';

  @override
  String get predictionsCryptoMarkets => 'Mercados cripto';

  @override
  String get activitySettling => 'A liquidar';

  @override
  String get activitySettled => 'Liquidado';

  @override
  String activityAmountProfit(String amount) {
    return '$amount de lucro';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount de perda';
  }

  @override
  String get activitySharesLowercase => 'unidades';

  @override
  String get activityTrade => 'Negociação';

  @override
  String get activityOutcome => 'Resultado';

  @override
  String get activityBacked => 'Previsto';

  @override
  String get activityProfit => 'Lucro';

  @override
  String get activityLoss => 'Perda';

  @override
  String get activityValueThen => 'Valor na altura';

  @override
  String get activityChangeSince => 'Variação desde então';

  @override
  String get activityNerdData => 'Dados técnicos';

  @override
  String activityInputIndex(String index) {
    return 'Entrada #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Saída #$index';
  }

  @override
  String get activityOnChainDeposit => 'Depósito on-chain';

  @override
  String get predictOrderBookUnavailable => 'Livro de ordens indisponível';

  @override
  String predictTradeYes(String price) {
    return 'Negociar Sim $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Negociar Não $price';
  }

  @override
  String get predictInfoTab => 'Informações';

  @override
  String get predictNewsTab => 'Notícias';

  @override
  String get predictEndDate => 'Data de fim';

  @override
  String get predictTbd => 'Por definir';

  @override
  String get predictPayoutPerShare => '\$1.00 / unidade';

  @override
  String get predictJustNow => 'agora mesmo';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'há ${minutes}m';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'há ${hours}h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'há ${days}d';
  }

  @override
  String get predictNoCommentsYet => 'Ainda sem comentários';

  @override
  String get predictAnonymousUser => 'Anónimo';

  @override
  String get betPlacedJustNow => 'colocada agora mesmo';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'colocada há $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'colocada há $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'colocada há $days d';
  }

  @override
  String get polyChartBought => 'Comprado';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change em $span';
  }

  @override
  String get betTbd => 'A definir';

  @override
  String get betClosed => 'Fechado';

  @override
  String get betNow => 'Agora';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'A carteira de Previsões ainda não está pronta. Tente novamente dentro de momentos.';

  @override
  String get homeNavPredictionsBalance => 'Saldo de Previsões';

  @override
  String get homeNavMasterFingerprint => 'Impressão digital mestra';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Cole a impressão digital de 8 caracteres da sua carteira física. Pode encontrá-la nas definições ou no menu de identidade do dispositivo.';

  @override
  String get homeNavDerivationPath => 'Caminho de derivação';

  @override
  String get homeNavEnter8HexCharacters =>
      'Introduza 8 caracteres hexadecimais';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Devem ser exatamente 8 caracteres hexadecimais (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Conta bancária';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Previsões indisponíveis aqui';

  @override
  String get hwScanningForDevices => 'A procurar dispositivos...';

  @override
  String get hwNoDevicesFound => 'Nenhum dispositivo encontrado';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dispositivos encontrados',
      one: '1 dispositivo encontrado',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'A procurar dispositivos $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nenhum dispositivo $brand encontrado';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Certifique-se de que o seu Jade está ligado com o Bluetooth ativado.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Certifique-se de que o seu Ledger está desbloqueado com o Bluetooth ativado.';

  @override
  String get hwJadeDevice => 'Dispositivo Jade';

  @override
  String get hwLedgerDevice => 'Dispositivo Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animado';

  @override
  String get qrModeStatic => 'Estático';

  @override
  String get qrSingleCode => 'Código QR único';

  @override
  String qrDensityBytes(int bytes) {
    return 'Densidade: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count códigos QR';
  }

  @override
  String get milestones => 'Marcos';

  @override
  String get milestoneFirstSatTitle => 'O seu primeiro sat';

  @override
  String get milestoneFirstSatSubtitle => 'Recebeu o seu primeiro bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'O seu saldo passou os 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'O seu saldo passou 1.000.000 de sats.';

  @override
  String get milestoneFirstLightningTitle => 'Primeiro pagamento Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Pagou pela Lightning pela primeira vez.';

  @override
  String get milestoneFirstSavingsDepositTitle =>
      'Primeiro depósito em poupança';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Fez o seu primeiro depósito em poupança.';

  @override
  String get milestoneFirstPredictionTitle => 'Primeira previsão';

  @override
  String get milestoneFirstPredictionSubtitle => 'Fez a sua primeira previsão.';

  @override
  String get milestoneFirstWinTitle => 'Primeira previsão ganha';

  @override
  String get milestoneFirstWinSubtitle => 'A sua primeira previsão deu lucro.';

  @override
  String get accountYourCode => 'O seu código';

  @override
  String get revealYourRecoveryPhrase => 'Revelar a sua frase de recuperação';

  @override
  String get recoveryPhraseTitle => 'Frase de recuperação';

  @override
  String get writeTheseDown => 'Anote estas palavras';

  @override
  String wordsInOrderWarning(int count) {
    return '$count palavras por ordem. Quem as tiver controla a sua carteira.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Já anotei a minha frase de recuperação.';

  @override
  String get selectWallet => 'Selecionar carteira';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Não foi possível carregar a sua frase de recuperação.';

  @override
  String get settingsSupportAndFeedback => 'Suporte e feedback';

  @override
  String get settingsRateTheApp => 'Avaliar a aplicação';

  @override
  String get settingsLeaveAReview => 'Deixe uma avaliação';

  @override
  String get getHelpFromKuteTeam => 'Obtenha ajuda da equipa Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Desbloquear com Face ID ou Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Partilhar dados de utilização';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Ajude a melhorar a Kute com dados sobre como usa a app';

  @override
  String get settingsPickLightOrDarkBelow => 'Escolha claro ou escuro abaixo';

  @override
  String get settingsReferralProgram => 'Programa de referências';

  @override
  String get hubReferrals => 'Referências';

  @override
  String get hubReferralsSubtitle => 'Convide amigos';

  @override
  String get hubSupportSubtitle => 'Obtenha ajuda';

  @override
  String get hubSettingsSubtitle => 'Segurança e mais';

  @override
  String get settingsEarnAShareOfFees =>
      'Ganhe uma parte do que a Kute ganha com os seus amigos';

  @override
  String get settingsExportTransactions => 'Exportar transações';

  @override
  String get settingsGeneratingReport => 'A gerar relatório';

  @override
  String get settingsDone => 'Concluído';

  @override
  String get autoLock => 'Bloqueio automático';

  @override
  String get autoLockImmediately => 'Imediatamente';

  @override
  String get autoLockAfterOneMinute => 'Após 1 minuto';

  @override
  String get autoLockAfterFiveMinutes => 'Após 5 minutos';

  @override
  String get changePinEnterCurrent => 'Introduza o PIN atual';

  @override
  String get changePinCreateNew => 'Crie um PIN de 6 dígitos';

  @override
  String get changePinConfirmNew => 'Confirme o PIN de 6 dígitos';

  @override
  String get settingsCustomElectrumNode => 'Servidor Bitcoin personalizado';

  @override
  String get maximumClaimFee => 'Taxa máxima de resgate';

  @override
  String get maximumClaimFeeExplanation =>
      'Defina o custo máximo deste resgate, em sats. É um limite de taxa, não uma velocidade de confirmação. Se a taxa necessária for superior, o resgate será interrompido.';

  @override
  String get depositActionWalletChanged =>
      'A carteira mudou. Abra o depósito novamente para continuar.';

  @override
  String get depositActionBusy => 'Este depósito já tem uma ação em curso.';

  @override
  String get depositActionWalletUnavailable =>
      'A carteira ainda não está pronta. Desbloqueie a app, aguarde um momento e tente novamente.';

  @override
  String get depositActionInvalidDeposit =>
      'Não foi possível ler este depósito. Atualize e tente novamente.';

  @override
  String get depositActionImmature =>
      'Este depósito ainda aguarda confirmações.';

  @override
  String get depositActionRefundInProgress =>
      'Este depósito já tem um reembolso em curso.';

  @override
  String get depositActionInvalidFee =>
      'A taxa máxima de resgate tem de ser superior a zero e inferior ao depósito.';

  @override
  String get depositAlreadyReceived =>
      'Este depósito já foi recebido. A atualizar o saldo.';

  @override
  String get depositNoLongerPending =>
      'Este depósito já não está pendente. A atualizar o estado.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Sugestão com base na última cotação de $sats sats, com alguma margem.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'A última cotação de resgate foi de $sats sats, o que consumiria este depósito. Pode aguardar por taxas mais baixas ou reembolsá-lo.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'O pedido de resgate pode ter sido enviado. A verificar o estado do depósito.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin enviado';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Para $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Cópia de segurança concluída';

  @override
  String get confirmationPinUpdated => 'PIN atualizado';

  @override
  String get confirmationWalletRecovered => 'Carteira recuperada';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Enviado para $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Movido para $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Trocado para $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Ordem executada';

  @override
  String get confirmationWinningsClaimed => 'Ganhos resgatados';

  @override
  String get guardQuoteRejected =>
      'Não foi possível verificar esta transferência, por isso nada foi enviado. Tente novamente.';

  @override
  String get guardAmountTooSmall =>
      'Esta transferência perderia demasiado em taxas, por isso nada foi enviado. Experimente um valor maior.';

  @override
  String get guardQuoteExpired =>
      'Este preço expirou. Verifique o valor atualizado e confirme novamente.';

  @override
  String get guardDepositTermsRejected =>
      'Os depósitos em Investir estão indisponíveis de momento. Nada foi enviado.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Não foi possível verificar este endereço de levantamento, por isso nada foi levantado.';

  @override
  String get investingAccountNotReady =>
      'A sua conta de Investir ainda não está pronta. Abra Investir uma vez e tente novamente.';

  @override
  String get invalidRecipientNothingSent =>
      'Endereço de destinatário inválido. Nada foi enviado.';

  @override
  String get walletSessionUnavailable =>
      'Não foi possível verificar a sua carteira de momento, por isso nada foi enviado. Tente novamente dentro de instantes.';

  @override
  String get ledgerErrorLocked =>
      'O seu Ledger está bloqueado. Desbloqueie-o e tente novamente.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Abra a app $app no seu Ledger e tente novamente.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Instale a app $app no seu Ledger com o Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Atualize a app $app no seu Ledger com o Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Recusou o pedido no seu Ledger. Nada foi enviado.';

  @override
  String get ledgerErrorDataRejected =>
      'O seu Ledger recusou estes dados. Verifique o tipo de endereço da carteira ou as definições da app no seu Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Este pedido é demasiado grande para o seu Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'O seu Ledger desligou-se antes de aprovar. Nada foi enviado.';

  @override
  String get ledgerErrorWrongDevice =>
      'Este Ledger não corresponde a esta conta.';

  @override
  String get ledgerErrorWrongSigner =>
      'A assinatura do seu Ledger não corresponde a esta conta. Nada foi enviado.';

  @override
  String get ledgerErrorTimeout =>
      'O seu Ledger não respondeu a tempo. Tente novamente.';

  @override
  String get ledgerErrorBusy =>
      'O seu Ledger ainda está a tratar de outro pedido. Termine-o primeiro.';

  @override
  String get ledgerErrorPermission =>
      'Permita o acesso Bluetooth ao Kute nas Definições para ligar o seu Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Ocorreu um problema com o seu Ledger. Tente novamente.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Ocorreu um problema com o seu Ledger (código $code). Tente novamente.';
  }

  @override
  String get ledgerTransportLabel => 'Ligar por';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Certifique-se de que o seu Ledger está desbloqueado e ligado por cabo USB.';

  @override
  String get ledgerVenueIconsLabel => 'Funciona com Hyperliquid e Polymarket';

  @override
  String get ledgerConnectTitle => 'Ligar Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investir';

  @override
  String get ledgerTabInvestingSemantics => 'Investir, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Previsões';

  @override
  String get ledgerTabPredictionsSemantics => 'Previsões, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Usar este Ledger para investir';

  @override
  String get ledgerPartialLoad => 'Alguns saldos não carregaram';

  @override
  String get ledgerRetry => 'Tentar novamente';

  @override
  String get ledgerBalanceUnavailable => 'Indisponível';

  @override
  String get ledgerInvestCta => 'Ligue o Ledger para investir';

  @override
  String get ledgerSetupTurnOnCta => 'Ativar investimentos';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investimentos ativados';

  @override
  String get ledgerSetupBodyPlain =>
      'O seu Ledger também pode guardar as suas contas de Investimentos e Previsões. Confirme uma vez no dispositivo. Depois disso, cada investimento e previsão precisa da sua aprovação lá.';

  @override
  String get ledgerSetupStepCheck => 'Verificar este Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Confirmar no Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Confirme uma vez no seu Ledger para ver Investimentos e Previsões aqui. Cada ação continua a precisar da sua aprovação no dispositivo.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Ative primeiro os investimentos neste Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Mova fundos entre o dinheiro e o seu saldo de investimento.';

  @override
  String get ledgerTransferToInvesting => 'Para o saldo de investimento';

  @override
  String get ledgerTransferToCash => 'Para dinheiro';

  @override
  String get ledgerHlCash => 'Dinheiro';

  @override
  String get ledgerHlInvestingBalance => 'Saldo de investimento';

  @override
  String get ledgerActivityMergedShares => 'Unidades fundidas';

  @override
  String get ledgerActivitySplitShares => 'Unidades divididas';

  @override
  String get ledgerFeeFree => 'Grátis';

  @override
  String get ledgerFeeRelayerNote =>
      'O relayer da Kute paga a taxa de rede da Polygon. Nada é retirado deste valor.';

  @override
  String get ledgerHowThisWorks => 'Como funciona';

  @override
  String get ledgerFundIntroLine =>
      'Aprova duas vezes no seu Ledger. Os fundos ficam prontos depois de a rede confirmar, normalmente dentro de uma hora.';

  @override
  String get ledgerPmFundIntroLine =>
      'Aprova duas vezes no seu Ledger agora e mais uma vez quando o bitcoin chegar.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Confirma o endereço de receção e o levantamento no seu Ledger. O bitcoin chega depois de a rede confirmar.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Confirme o seu endereço Bitcoin de receção e o levantamento no seu Ledger. Mover dinheiro do seu saldo de investimento pode pedir mais uma confirmação.';

  @override
  String get ledgerFundArrivalPlain =>
      'O bitcoin chega ao seu Ledger depois de a rede confirmar.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'O dinheiro chega como dinheiro na sua conta de Investimentos. Movê-lo para o seu saldo de investimento é um passo à parte.';

  @override
  String get ledgerArrivesAfterNetwork => 'Chega depois de a rede confirmar.';

  @override
  String get ledgerSubmitPendingPlain => 'Enviado. Ainda estamos a confirmar.';

  @override
  String get ledgerFundReviewProvider => 'Fornecedor';

  @override
  String get ledgerPmFundGasTitlePlain => 'As taxas de rede estão cobertas';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'A Kute paga a taxa de rede deste passo. A taxa de conversão aparece na cotação antes de aprovar.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'A Kute paga a taxa de rede deste passo.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'O bitcoin chega depois de a rede confirmar. Pode demorar até uma hora.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Enviado. Chega depois de a rede confirmar.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Código do Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avançado';

  @override
  String get ledgerActivityEmpty => 'Ainda sem atividade';

  @override
  String get ledgerSetupStepSave => 'Guardar a conta';

  @override
  String get ledgerSetupCompareAddress =>
      'Compare este endereço com o que aparece no ecrã do seu Ledger. Aprove no dispositivo apenas se forem iguais.';

  @override
  String get ledgerSetupWhyBothApps =>
      'As verificações Bitcoin antes e depois confirmam que o mesmo Ledger e a mesma passphrase guardam as duas contas.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Posições';

  @override
  String get ledgerInvestingEmpty => 'Ainda sem investimentos';

  @override
  String get ledgerSideBuy => 'Compra';

  @override
  String get ledgerSideSell => 'Venda';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size a $price';
  }

  @override
  String get ledgerClaimCta => 'Ligue o Ledger para resgatar';

  @override
  String get ledgerSellCta => 'Ligue o Ledger para vender';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Esta conta de Previsões ainda não é suportada na Kute. Pode vê-la aqui, mas não agir sobre ela.';

  @override
  String get ledgerPmClaimable => 'Pronto a resgatar';

  @override
  String get polyAwaitingResult => 'Terminou · Resultado dentro de minutos';

  @override
  String get polyAwaitingWon => 'Ganhou';

  @override
  String get polyAwaitingLost => 'Terminou · Perdeu';

  @override
  String get polyAwaitingResultSoon => 'Terminou · A aguardar o resultado';

  @override
  String get polyAwaitingWonSoon => 'Ganhou';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Terminou · Resultado em cerca de $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Terminou · Resultado em cerca de $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Terminou · Resultado em menos de um minuto';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Ganhou · Pronto a resgatar em cerca de $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Ganhou · Pronto a resgatar em cerca de $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Ganhou · Pronto a resgatar em menos de um minuto';

  @override
  String get ledgerSetupTitle => 'Invista com o seu Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Tentar novamente';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Manter só Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'A ligar ao seu Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Abra a app Bitcoin no seu Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'A verificar a conta';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Abra a app Ethereum no seu Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Confira o endereço no seu Ledger e aprove';

  @override
  String get ledgerSetupStepSaving => 'A guardar';

  @override
  String get ledgerAppAuthReason =>
      'Confirme que é você para aprovar com o seu Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Ligue o seu Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Escolha como o seu Ledger se liga a este telemóvel.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Cabo USB';

  @override
  String get ledgerApprovalScanningTitle => 'A procurar o seu Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Ligue o seu Ledger, desbloqueie-o e mantenha-o perto do telemóvel.';

  @override
  String get ledgerApprovalNoDevices =>
      'Ainda não foi encontrado nenhum Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Procurar de novo';

  @override
  String get ledgerApprovalConnectingTitle => 'A ligar';

  @override
  String get ledgerApprovalConnectingBody =>
      'Mantenha o seu Ledger desbloqueado e por perto.';

  @override
  String get ledgerUnlockStep => 'Desbloqueie o seu Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Introduza o PIN no Ledger e toque em Tentar novamente.';

  @override
  String get ledgerOpenAppStep => 'Abra a app Ethereum no seu Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Confirme no seu Ledger se pedir para abrir a app.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Abra a app Ethereum no seu Ledger e toque em Tentar novamente.';

  @override
  String get ledgerInstallAppStep =>
      'Instale a app Ethereum no seu Ledger com o Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Atualize a app Ethereum no seu Ledger com o Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Quando terminar, toque em Tentar novamente.';

  @override
  String get ledgerCheckingAccountStep => 'A verificar a conta';

  @override
  String get ledgerCheckingAccountBody =>
      'A confirmar que este Ledger corresponde a esta conta.';

  @override
  String get ledgerReviewTitle => 'Rever';

  @override
  String get ledgerReviewBody =>
      'Confira os detalhes. Nada acontece até aprovar no seu Ledger.';

  @override
  String get ledgerReadableNote =>
      'O seu Ledger mostra estes detalhes. Confirme que coincidem antes de aprovar.';

  @override
  String get ledgerOpaqueNote =>
      'O seu Ledger mostra um código, não os detalhes. Confira os detalhes aqui antes de aprovar.';

  @override
  String get ledgerApproveStep => 'Aprove no Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Confira o pedido no seu Ledger e aprove-o lá.';

  @override
  String get ledgerSubmittingStep => 'A enviar';

  @override
  String get ledgerSubmittingBody => 'O seu Ledger aprovou. A enviar o pedido.';

  @override
  String get ledgerPendingStatus => 'Enviado. A aguardar confirmação.';

  @override
  String get ledgerPendingBody =>
      'Pode fechar. Continuamos a verificar e nunca enviamos duas vezes.';

  @override
  String get ledgerCheckStatus => 'Verificar estado';

  @override
  String get ledgerApprovalFailedTitle => 'Não concluído';

  @override
  String get ledgerApproveAgain => 'Aprovar de novo';

  @override
  String get ledgerApprovalClose => 'Fechar';

  @override
  String get ledgerRejectedAfterSignature =>
      'Recusou um pedido no seu Ledger. Confira a sua atividade antes de tentar de novo.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'O seu Ledger desligou-se depois de aprovar. Confira a sua atividade antes de tentar de novo.';

  @override
  String get ledgerErrorCheckActivity =>
      'Algo correu mal depois de o seu Ledger aprovar. Confira a sua atividade antes de tentar de novo.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Confirme que é você para continuar.';

  @override
  String get ledgerErrorActionBlocked =>
      'Esta ação ainda não está disponível para contas Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investir está restrito na região em que a sua ligação à internet parece estar. Se não é aí que está, verifique as definições de VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investir está temporariamente indisponível. Tente mais tarde.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Esta conta de previsões ainda não é suportada na Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Os detalhes mudaram. Reveja de novo antes de aprovar.';

  @override
  String get ledgerErrorNonceRejected =>
      'O pedido expirou antes de ser aceite. Aprove de novo para tentar outra vez.';

  @override
  String get ledgerErrorVenueRejected =>
      'O pedido não foi aceite. Nada mudou na sua conta.';

  @override
  String get ledgerPriceUnavailable => 'Preço indisponível';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Disponível: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Ação';

  @override
  String get ledgerSummaryAmount => 'Montante';

  @override
  String get ledgerSummaryMarket => 'Mercado';

  @override
  String get ledgerSummaryOutcome => 'Resultado';

  @override
  String get ledgerSummaryShares => 'Unidades';

  @override
  String get ledgerSummaryMinProceeds => 'Recebe pelo menos';

  @override
  String get ledgerSummaryDestination => 'Destino';

  @override
  String get ledgerSummaryFrom => 'De';

  @override
  String get ledgerSummaryTo => 'Para';

  @override
  String get ledgerSummarySide => 'Lado';

  @override
  String get ledgerSummarySize => 'Tamanho';

  @override
  String get ledgerSummaryLeverage => 'Alavancagem';

  @override
  String get ledgerSummaryPriceType => 'Preço';

  @override
  String get ledgerSummaryLimitPrice => 'Pior preço';

  @override
  String get ledgerSummaryFeeRate => 'Taxa';

  @override
  String get ledgerSummaryBuilder => 'Destinatário da taxa';

  @override
  String get ledgerSellSlippageNote =>
      'Vende agora ao melhor preço disponível, no máximo 5% abaixo da oferta atual.';

  @override
  String get ledgerSellTooSmall =>
      'Este montante é demasiado pequeno para vender.';

  @override
  String get ledgerSold => 'Vendido';

  @override
  String get ledgerClaimTitle => 'Resgatar ganhos';

  @override
  String get ledgerClaimSubtitle => 'Cada resgate é aprovado no seu Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Os resgates são aprovados um mercado de cada vez.';

  @override
  String get ledgerClaimNotReady =>
      'Este resultado ainda não é final. Tente mais tarde.';

  @override
  String get ledgerClaimRowSubmitted => 'Enviado';

  @override
  String get ledgerClaimRowPending => 'A aguardar';

  @override
  String get ledgerClaimSubmitted =>
      'Resgate enviado. Os fundos chegam depois de a rede confirmar.';

  @override
  String get ledgerWithdrawTitle => 'Levantar para Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Envia o saldo de previsões para a conta Bitcoin do seu Ledger.';

  @override
  String get ledgerWithdrawDestination => 'A conta Bitcoin do seu Ledger';

  @override
  String get ledgerWithdrawCta => 'Ligue o Ledger para levantar';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Primeiro torne estes fundos disponíveis para levantar. É uma aprovação separada no seu Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Tornar fundos disponíveis';

  @override
  String get ledgerWithdrawNotEnough =>
      'Não há saldo suficiente nesta conta para este montante.';

  @override
  String get ledgerUnwrapSummary => 'Tornar fundos disponíveis';

  @override
  String get ledgerUnwrapDone => 'Os fundos estão prontos para levantar';

  @override
  String get ledgerTransferTitle => 'Mover fundos';

  @override
  String get ledgerMoveCta => 'Ligue o Ledger para mover';

  @override
  String get ledgerTransferDone => 'Fundos movidos';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investir com um Ledger ainda não está disponível. O seu Ledger mostraria um código em vez dos detalhes, por isso mantemos isto desligado por agora.';

  @override
  String get depositToTrade => 'Depositar para investir';

  @override
  String get depositToPredict => 'Depositar para prever';

  @override
  String slipDepositIncoming(String amount) {
    return 'Depósito a caminho · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'O seu dinheiro está a caminho. Este botão fica disponível quando chegar.';

  @override
  String get slipOtherOrderPlacingNote =>
      'A sua outra ordem ainda está a ser colocada. Pode colocar esta quando terminar.';

  @override
  String get betOtherPredictionPlacingNote =>
      'A sua outra previsão ainda está a ser feita. Pode fazer esta quando terminar.';

  @override
  String get slipDepositAddMore => 'Adicionar mais';

  @override
  String get slipDepositFailedNote =>
      'O seu depósito não foi concluído. Pode depositar novamente.';

  @override
  String get ledgerOrderStepsNote =>
      'O seu Ledger pode pedir até três aprovações: a aprovação única da taxa, a alavancagem e a ordem.';

  @override
  String get ledgerOrderMarketPrice => 'Mercado';

  @override
  String get ledgerOrderTooSmall =>
      'Este montante está abaixo do tamanho mínimo da ordem.';

  @override
  String get ledgerOrderFilled => 'Executada';

  @override
  String get ledgerOrderPlaced => 'Ordem colocada';

  @override
  String get ledgerOrderCancelled => 'Ordem cancelada';

  @override
  String get ledgerCancelOrderSummary => 'Cancelar ordem';

  @override
  String get ledgerCancelOrderCta => 'Ligue o Ledger para cancelar';

  @override
  String get ledgerVerifyAddressTitle => 'Confirme o endereço no seu Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'A sua bitcoin vai para este endereço em $name. Aprove no seu Ledger apenas se mostrar o mesmo endereço.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Endereço de entrega';

  @override
  String get ledgerVerifyAddressButton => 'Verificar no Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Veja o seu Ledger. Aprove apenas se o endereço coincidir.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'O endereço no seu Ledger não coincide. Nada foi comprado.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Esta conta Ledger não consegue mostrar o endereço. Nada foi comprado.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Confirme o endereço no seu Ledger para comprar com o Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Esta transferência não está disponível de momento. Nada foi enviado.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'O mínimo para esta transferência é $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'O máximo para esta transferência é $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Este valor é inferior ao mínimo para esta transferência.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Este valor é superior ao máximo para esta transferência.';

  @override
  String get routeAmountLiquidity =>
      'Este valor é superior ao que a rota aceita de momento. Experimente um valor mais baixo.';

  @override
  String get settlementExpiredNothingSent =>
      'Este preço expirou antes de qualquer envio. Nada saiu da sua conta.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'O preço expirou enquanto aprovava no Ledger. Nada foi enviado. Reveja o novo preço e aprove novamente.';

  @override
  String get settlementRegistering =>
      'Enviado. A registar a sua transferência.';

  @override
  String get settlementFundingUnknownBody =>
      'Não conseguimos confirmar se a sua transferência saiu. Estamos a verificar e não a vamos enviar novamente.';

  @override
  String get withdrawalStillSettlingBody =>
      'O seu levantamento foi enviado e ainda está a ser liquidado. Estamos a acompanhá-lo e não o vamos enviar outra vez.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Um levantamento anterior ainda está a ser liquidado, por isso nada de novo foi enviado. Tente de novo quando terminar.';

  @override
  String get settlementBlockedPending =>
      'Uma transferência anterior nesta rota ainda está a ser verificada. Tente novamente quando estiver resolvida.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'O preço mudou antes de qualquer envio. Nada saiu da sua conta. Confirme novamente para continuar.';

  @override
  String get ledgerFundInvestingTitle => 'Adicionar Bitcoin a Investir';

  @override
  String get ledgerFundInvestingSubtitle => 'A partir do seu Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'O seu Ledger vai pedir $count confirmações: primeiro o endereço de reembolso, depois a transação Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Os fundos só podem ser usados depois de a rede Bitcoin confirmar a transação. Pode demorar uma hora ou mais.';

  @override
  String get ledgerFundAmountLabel => 'Montante a enviar';

  @override
  String get ledgerFundConnectCta => 'Ligue o Ledger para investir';

  @override
  String get ledgerFundApproveCta => 'Aprove no Ledger';

  @override
  String get ledgerFundStepConnect => 'Ligue o seu Ledger e abra a app Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Confira o endereço de reembolso no seu Ledger e aprove';

  @override
  String get ledgerFundStepQuote => 'A obter um preço';

  @override
  String get ledgerFundStepPrepare => 'A preparar a transação';

  @override
  String get ledgerFundStepSign =>
      'Confira o montante e o endereço no seu Ledger e aprove';

  @override
  String get ledgerFundStepBroadcast => 'A enviar para a rede Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Endereço de reembolso';

  @override
  String get ledgerFundReviewExpires => 'Preço válido durante';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Confirme que o endereço e o montante no seu Ledger coincidem com este ecrã antes de aprovar.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin enviada';

  @override
  String get ledgerFundSentDetail => 'A aguardar confirmações.';

  @override
  String get ledgerFundInvalidAmount => 'Introduza um montante válido.';

  @override
  String get ledgerFundGenericError =>
      'Algo correu mal. Nada foi enviado. Tente novamente.';

  @override
  String get ledgerFundQuoteFailed =>
      'Não foi possível obter um preço. Nada foi enviado. Tente novamente.';

  @override
  String get ledgerFundBuildFailed =>
      'Não foi possível preparar esta transação. Nada foi enviado.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'A transação assinada não corresponde ao que reviu. Nada foi enviado.';

  @override
  String get ledgerFundAddressMismatch =>
      'O endereço no seu Ledger não corresponde a esta conta. Nada foi enviado.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importe este Ledger novamente antes de movimentar fundos com ele.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Esta transferência não está disponível de momento. Nada foi enviado.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Não foi possível confirmar se isto foi enviado. Verifique a sua conta Ledger antes de tentar novamente.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Levantar para Bitcoin no Ledger';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Os levantamentos para o seu Ledger ainda não estão disponíveis.';

  @override
  String get ledgerWithdrawAmountLabel => 'Montante a levantar';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Não foi possível carregar o seu saldo.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Isto é mais do que tem disponível.';

  @override
  String get ledgerWithdrawConnectCta => 'Ligue o Ledger para levantar';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Confira o endereço de receção no seu Ledger e aprove';

  @override
  String get ledgerWithdrawStepSend => 'Aprove a transferência no seu Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Levanta';

  @override
  String get ledgerWithdrawReviewReceive => 'Recebe cerca de';

  @override
  String get ledgerWithdrawReviewTo => 'Para o seu Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Levantamento enviado';

  @override
  String get ledgerPmFundExplainerTitle => 'Adicionar bitcoin às Previsões';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Antes de começar, veja como isto funciona com o seu Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprovações no seu Ledger',
      one: '1 aprovação no seu Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Primeiro aprova a transação de bitcoin. Quando chegar, aprova mais uma vez para disponibilizar os fundos.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'A bitcoin precisa de confirmações';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'A sua bitcoin chega depois de a rede a confirmar. Normalmente demora entre 10 e 60 minutos.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Os fundos não ficam logo disponíveis';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Até os disponibilizar no seu Ledger, os fundos não podem ser usados em previsões.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Criar a minha conta de previsões';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Este Ledger ainda não tem conta de previsões. A Kute cria uma ligada ao seu Ledger. Não é preciso aprovação nem taxa.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Marque a caixa acima para continuar.';

  @override
  String get ledgerPmExplainerContinue => 'Continuar';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Levantar para o seu Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'O seu saldo disponível é convertido em bitcoin e enviado para um endereço do Ledger que confirma no dispositivo.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Os levantamentos para o seu Ledger ainda não estão disponíveis.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'As previsões abertas ficam onde estão';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Só o saldo disponível pode ser levantado. Venda ou resgate uma previsão primeiro para a incluir.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tem $count previsões abertas. Não podem ser levantadas. Venda ou resgate-as primeiro.',
      one:
          'Tem 1 previsão aberta. Não pode ser levantada. Venda ou resgate-a primeiro.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprovações no seu Ledger',
      one: '1 aprovação no seu Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Se parte do saldo estiver em uso para previsões, primeiro aprova a sua libertação. Depois aprova a transferência.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'O seu Ledger mostra um código';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Chega depois das confirmações';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin enviada';

  @override
  String get ledgerPmFundSentDetail => 'A aguardar confirmações.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversão enviada';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Os fundos ficam disponíveis depois de a rede confirmar.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Levantamento enviado';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Chega depois de a Orchestra e a rede confirmarem.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'O seu Ledger pede-lhe que aprove duas vezes agora: o endereço de reembolso e depois a transação de bitcoin. Quando o bitcoin chegar, aprova mais uma vez para disponibilizar os fundos.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Os fundos não podem ser usados em previsões até o bitcoin ser confirmado e os disponibilizar.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'A sua conta de previsões é criada primeiro. Não é precisa aprovação nem taxa.';

  @override
  String get ledgerPmFundConnectCta => 'Ligar o Ledger para continuar';

  @override
  String get ledgerPmFundStepPlan => 'A verificar a sua conta de previsões';

  @override
  String get ledgerPmFundStepQuote =>
      'Confira o endereço de reembolso no seu Ledger e aprove. Depois obtemos um preço.';

  @override
  String get ledgerPmFundReviewAccount => 'Conta de previsões';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Quando o bitcoin chegar, disponibilize os fundos nas Previsões com mais uma aprovação no Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Esta conta de previsões não pode receber fundos do seu Ledger. Nada foi enviado.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Confirme primeiro a criação da sua conta de previsões. Nada foi enviado.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'A sua conta de previsões ainda está a ser criada. Tente novamente dentro de um minuto. Nada foi enviado.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Um endereço não corresponde a este Ledger. Nada foi enviado.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Não foi possível ler a sua conta de previsões. Nada foi enviado. Tente novamente.';

  @override
  String get ledgerPmMakeAvailableCta => 'Disponibilizar fundos';

  @override
  String get ledgerPmMakeAvailableTitle => 'Disponibilizar fundos';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Use nas previsões os fundos que chegaram';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Chegaram fundos que ainda não podem ser usados nas previsões.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'O seu bitcoin chegou à sua conta de previsões. Falta um passo para o converter no saldo usado nas previsões.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'O seu Ledger pede uma aprovação. Mostra um código e não os detalhes, por isso confira aqui o valor primeiro.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Valor a disponibilizar';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Não há fundos que chegaram à espera de serem disponibilizados.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Ainda estamos a verificar esta conversão. Não precisa de a aprovar novamente.';

  @override
  String get settlementOpenLedgerAccount => 'Abrir conta Ledger';

  @override
  String get routePausedBody =>
      'Esta ação está em pausa de momento. Os seus saldos e transferências pendentes não são afetados.';

  @override
  String get stepUpBiometricUnavailable =>
      'O Face ID não está disponível neste momento. Introduza o seu PIN do Kute para continuar.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'A sua impressão digital não está disponível neste momento. Introduza o seu PIN do Kute para continuar.';

  @override
  String get stepUpBiometricChanged =>
      'O Face ID foi alterado neste telemóvel. Introduza o seu PIN do Kute para continuar.';

  @override
  String get stepUpDetailsChanged =>
      'O montante, o preço ou o destino mudou depois de confirmar. Verifique os detalhes e confirme novamente.';

  @override
  String get stepUpReviewAgain => 'Rever novamente';

  @override
  String stepUpReasonSend(String amount) {
    return 'Confirmar o envio de $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Confirmar uma previsão de $amount';
  }

  @override
  String get stepUpReasonSell => 'Confirmar a venda da sua posição';

  @override
  String stepUpReasonOrder(String market) {
    return 'Confirmar a sua ordem de $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Confirmar o seu depósito de $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Confirmar o seu levantamento de $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Mostrar a sua frase de recuperação';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Mudar para $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Remover esta carteira';

  @override
  String get stepUpReasonBiometrics => 'Alterar o desbloqueio biométrico';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Esta carteira não tem cópia de segurança';

  @override
  String get removeWalletNotBackedUpBody =>
      'Se a remover sem as suas 12 palavras, não a consegue recuperar.';

  @override
  String get removeWalletBackUpFirst => 'Fazer cópia primeiro';

  @override
  String get removeWalletAnyway => 'Remover mesmo assim';

  @override
  String get pendingIntentExpired =>
      'A sua ordem em espera expirou. Confirme-a novamente para a colocar.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Confirmar as suas $count ordens do portefólio',
      one: 'Confirmar a sua ordem do portefólio',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'A sua aprovação expirou. Coloque esta ordem novamente.';

  @override
  String get stepUpApprovalExpired =>
      'A sua aprovação expirou. Confirme novamente para continuar.';

  @override
  String get feeUiEstimatedFee => 'Taxa estimada';

  @override
  String get feeUiYouReceiveAtLeast => 'Recebe pelo menos';

  @override
  String get feeUiShownBeforeYouConfirm => 'Apresentado antes de confirmar';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Incluída no valor que recebe';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimativa. As taxas exatas são apresentadas antes de confirmar.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Descontadas do valor que envia.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Taxa Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inclui o seu desconto de amigo de $discount.';
  }

  @override
  String get feeUiUnavailable => 'Indisponível';

  @override
  String get feeUiEnterAnAmount => 'Introduza um valor';

  @override
  String get feeUiCalculating => 'A calcular…';

  @override
  String get feeUiUnavailableRetry => 'Indisponível · Tentar novamente';

  @override
  String get feeUiTotalUnavailable => 'Total indisponível';

  @override
  String get feeUiExchangeFeeEstimate => 'Taxa estimada da plataforma';

  @override
  String get feeUiKuteFee => 'Taxa Kute';

  @override
  String get feeUiPolymarketFee => 'Taxa Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Valor estimado após taxas';

  @override
  String get feeUiConversionFeeEstimate => 'Taxa de conversão estimada';

  @override
  String get feeUiBridgeWithdrawalFee => 'Taxa de levantamento da bridge';

  @override
  String get feeUiNetworkFee => 'Taxa de rede';

  @override
  String get feeUiBitcoinNetworkFee => 'Taxa da rede Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Apresentada no Ledger antes de assinar';

  @override
  String get feeUiCoveredByRelayer => 'Paga pelo relayer';

  @override
  String get feeUiPaidFee => 'Taxa paga';

  @override
  String get feeUiFeeRebate => 'Reembolso de taxa';

  @override
  String get feeUiPaidTradingFee => 'Taxa de negociação paga';

  @override
  String get feeUiNotReportedInActivity => 'Não indicada no histórico';

  @override
  String get feeUiProviderQuote => 'Cotação do fornecedor';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Histórico de entrada indisponível';

  @override
  String get feeUiEntryCapitalUnavailable => 'Capital inicial indisponível';

  @override
  String get feeUiAvailableAfterSelling => 'Disponível após vender';

  @override
  String get feeUiVsHoldingBitcoin => 'vs manter Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Posição vs manter Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimativa · preços diários de Bitcoin · antes de taxas';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Posição atual · preços diários de entrada de Bitcoin · antes de taxas';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Acima de manter Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Abaixo de manter Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Incluída na conversão. Podem aplicar-se taxas de rede e diferenças na taxa de câmbio.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Se executada como taker. As taxas de maker podem ser inferiores.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'A taxa final depende do preço de execução.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Sobre o valor executado. As taxas finais podem variar; os reembolsos não são descontados.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'A taxa da plataforma varia por mercado. A taxa Kute é apresentada abaixo.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee => 'Inclui a eventual taxa Kute.';

  @override
  String get feeUiTransferFee => 'Taxa de transferência';

  @override
  String get feeUiNotQuotedByVenue => 'Não indicada pela plataforma';

  @override
  String get coinLabelHint => 'Dê-lhe um nome';

  @override
  String get coinBlockHeight => 'Altura do bloco';

  @override
  String get coinsEmptyHint =>
      'As moedas aparecem aqui assim que esta carteira sincronizar.';

  @override
  String get coinLabelsLocal =>
      'As etiquetas ficam neste dispositivo. A frase de recuperação não as recupera.';

  @override
  String get coinLabelInheritedHint =>
      'Deixe em branco para usar a etiqueta da transação.';

  @override
  String get coinLabelSaveFailed =>
      'Não foi possível guardar a etiqueta. Tente novamente.';

  @override
  String get coinAddTransactionLabel => 'Etiquetar transação';

  @override
  String get coinTransactionLabel => 'Etiqueta da transação';

  @override
  String get coinDetails => 'Detalhes da moeda';

  @override
  String get coinAddLabel => 'Etiquetar moeda';

  @override
  String get coinLabel => 'Etiqueta da moeda';

  @override
  String get coinOutput => 'Saída';

  @override
  String get coinSelection => 'Seleção de moedas';

  @override
  String get coinSelectionAutomatic => 'Automática';

  @override
  String get coinSelectionHelp =>
      'Escolha as moedas a gastar. Deixe todas por selecionar para seleção automática.';

  @override
  String get coinSelectionInsufficient =>
      'As moedas selecionadas devem cobrir o pagamento e a taxa de rede.';

  @override
  String get feeUiAddFundsToContinue => 'Adiciona fundos para continuar';

  @override
  String get feeUiPriceUnavailable => 'Preço indisponível';

  @override
  String get feeUiEstimateUnavailable => 'Estimativa indisponível';

  @override
  String get feeUiVariesByMarket => 'Varia consoante o mercado';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Disponível após configurar a conta';

  @override
  String get feeUiChooseALargerAmount => 'Escolhe um montante maior';

  @override
  String get feeUiShownInCashApp => 'Apresentada no Cash App';

  @override
  String get feeUiInsufficientBalance => 'Saldo insuficiente';

  @override
  String get feeUiUpdatingBalance => 'A atualizar o saldo';

  @override
  String get feeUiBalanceUnavailable => 'Saldo indisponível';

  @override
  String get walletImportedConfirmation => 'Carteira importada';

  @override
  String get errorCopyGeneric => 'Algo correu mal. Tente novamente.';

  @override
  String get errorCopyOffline =>
      'Parece que está sem ligação. Verifique a internet e tente novamente.';

  @override
  String get errorCopyTimeout => 'Demorou demasiado. Tente novamente.';

  @override
  String get errorCopyLocked =>
      'Desbloqueie o Kute primeiro e tente novamente.';

  @override
  String get errorCopyBusy =>
      'A sua carteira ainda está a sincronizar. Tente novamente daqui a pouco.';

  @override
  String get errorCopyInsufficientFunds =>
      'Fundos insuficientes para cobrir este valor e a taxa de rede.';

  @override
  String get errorCopyInvalidInput =>
      'Verifique o que escreveu e tente novamente.';

  @override
  String get sendAmountUnitTitle => 'Valor em';

  @override
  String get sendAmountUnitSubtitle =>
      'Escolha a unidade em que quer escrever o valor.';

  @override
  String get sendUnitSats => 'Bitcoin, em sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dólar americano';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Real brasileiro';

  @override
  String get currencyNameGbp => 'Libra esterlina';

  @override
  String get currencyNameChf => 'Franco suíço';

  @override
  String get chartToolTrendLine => 'Linha de tendência';

  @override
  String get chartToolLevel => 'Nível horizontal';

  @override
  String get chartToolRay => 'Semirreta';

  @override
  String get chartToolRectangle => 'Retângulo';

  @override
  String get chartToolFibonacci => 'Retração de Fibonacci';

  @override
  String get chartToolText => 'Nota de texto';

  @override
  String get chartToolHorizontalRay => 'Raio horizontal';

  @override
  String get chartToolVerticalLine => 'Linha vertical';

  @override
  String get chartToolExtendedLine => 'Linha estendida';

  @override
  String get chartToolParallelChannel => 'Canal paralelo';

  @override
  String get chartToolLongPosition => 'Posição longa';

  @override
  String get chartToolShortPosition => 'Posição curta';

  @override
  String get chartToolPriceRange => 'Intervalo de preço';

  @override
  String get chartToolDateRange => 'Intervalo de tempo';

  @override
  String get chartToolDateAndPriceRange => 'Intervalo de tempo e preço';

  @override
  String get chartToolsButton => 'Ferramentas';

  @override
  String get chartStyleTitle => 'Estilo do gráfico';

  @override
  String get hlAdvancedChart => 'Gráfico avançado';

  @override
  String get optionAdvancedChartSub => 'Desenhos e indicadores';

  @override
  String get optionAboutMarketSub => 'Estatísticas e livro de ordens';

  @override
  String get optionAddMarginSub => 'Mais longe da liquidação';

  @override
  String get optionPositionDetailsSub => 'Tamanho, entrada e financiamento';

  @override
  String optionEndsOn(String date) {
    return 'Termina a $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Terminou a $date';
  }

  @override
  String get optionHowItResolves => 'Como é resolvido';

  @override
  String get optionViewMarketSub => 'Gráfico e probabilidades';

  @override
  String get optionPredictionDetailsSub => 'Unidades e preço pago';

  @override
  String get optionProtectSellSub => 'Vender ao seu preço';

  @override
  String get chartStyleCandles => 'Velas';

  @override
  String get chartStyleHollow => 'Velas ocas';

  @override
  String get chartStyleBars => 'Barras';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linha';

  @override
  String get chartStyleArea => 'Área';

  @override
  String get chartStyleBaseline => 'Linha base';

  @override
  String get chartToolGroupLines => 'Linhas';

  @override
  String get chartToolGroupShapes => 'Formas';

  @override
  String get chartToolGroupPositions => 'Posições';

  @override
  String get chartToolGroupMeasure => 'Medir';

  @override
  String get chartToolGroupNotes => 'Notas';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Toca no gráfico para colocar: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Arrasta no gráfico para desenhar: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Arrasta um ponto para ajustar, arrasta a linha para mover.';

  @override
  String get chartHintPickTool =>
      'Escolhe uma ferramenta ou toca num desenho para o editar.';

  @override
  String get chartMoveOrderTitle => 'Mover ordem';

  @override
  String get chartMoveOrderCta => 'Mover ordem';

  @override
  String chartOrderMoved(String price) {
    return 'Ordem movida para $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Não foi possível mover a ordem. Continua onde estava.';

  @override
  String get chartUndo => 'Desfazer';

  @override
  String get chartRedo => 'Refazer';

  @override
  String get chartDelete => 'Eliminar desenho';

  @override
  String get chartMagnet => 'Alinhar com os preços das velas';

  @override
  String get chartNoteHint => 'Adicionar uma nota a este gráfico';

  @override
  String get chartEditNote => 'Editar nota';

  @override
  String get chartNeutralColor => 'Cor neutra';

  @override
  String get chartUpColor => 'Verde';

  @override
  String get chartDownColor => 'Vermelho';

  @override
  String get chartHighlightColor => 'Âmbar';

  @override
  String get chartVolume => 'Volume';

  @override
  String get chartLogScale => 'Escala logarítmica';

  @override
  String get chartVwapWindow => 'VWAP das velas apresentadas';

  @override
  String get chartIndicators => 'Indicadores';

  @override
  String get chartInterval => 'Intervalo';

  @override
  String get chartIntervalMinute => '1 minuto';

  @override
  String get chartIntervalMinuteHint => 'Movimentos em tempo real';

  @override
  String get chartIntervalFiveMinutes => '5 minutos';

  @override
  String get chartIntervalFiveMinutesHint => 'As oscilações de hoje';

  @override
  String get chartIntervalFifteenMinutes => '15 minutos';

  @override
  String get chartIntervalFifteenMinutesHint => 'O último dia';

  @override
  String get chartIntervalHour => '1 hora';

  @override
  String get chartIntervalHourHint => 'Os últimos dias';

  @override
  String get chartIntervalFourHours => '4 horas';

  @override
  String get chartIntervalFourHoursHint => 'As últimas semanas';

  @override
  String get chartIntervalDay => '1 dia';

  @override
  String get chartIntervalDayHint => 'Os últimos meses';

  @override
  String get chartIntervalWeek => '1 semana';

  @override
  String get chartIntervalWeekHint => 'A longo prazo';

  @override
  String get chartSelectTool => 'Selecionar e editar desenhos';

  @override
  String get chartStopDrawing => 'Parar de desenhar';

  @override
  String get chartRemoveAllTitle => 'Eliminar todos os desenhos';

  @override
  String get chartRemoveAllBody =>
      'Todos os desenhos deste gráfico são eliminados. Desfazer repõe-nos enquanto o gráfico estiver aberto.';

  @override
  String get chartRemoveAllCta => 'Eliminar todos';

  @override
  String get portfolioPerformanceUnavailable => 'Desempenho indisponível';

  @override
  String get portfolioStatRealized => 'Lucros realizados';

  @override
  String get portfolioStatAmountPredicted => 'Valor em previsões';

  @override
  String get portfolioStatCount => 'Previsões';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares unidades a $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Rever previsão';

  @override
  String get ledgerBetMaxSpend => 'Gasto máximo';

  @override
  String get ledgerBetMinShares => 'Unidades mínimas antes das taxas';

  @override
  String get ledgerBetWorstPrice => 'Preço máximo';

  @override
  String get ledgerBetVerifyCash =>
      'Liga o Ledger para verificar o saldo de Previsões e as ordens abertas.';

  @override
  String get ledgerBetCashUnavailable =>
      'Não foi possível verificar o saldo de Previsões e as ordens abertas. Tenta novamente.';

  @override
  String get ledgerBetInsufficientCash =>
      'Esta previsão excede o saldo disponível. Deposita ou disponibiliza primeiro os fundos recebidos.';

  @override
  String get ledgerBetPending =>
      'Uma previsão anterior ainda está a ser confirmada. Verifica o seu estado antes de fazer outra.';

  @override
  String get ledgerBetSubmitted => 'Previsão enviada';

  @override
  String get ledgerBetDetailsChanged =>
      'Os detalhes do mercado ou da conta mudaram. Revê a previsão novamente.';

  @override
  String get ledgerBetUnavailable =>
      'Esta conta Ledger ainda não pode fazer previsões.';

  @override
  String get ledgerBetCheckStatus => 'Verificar estado da previsão';

  @override
  String get chartPriceDelayed => 'Preço atrasado';

  @override
  String get chartMaxLeverage => 'Alavancagem máxima';

  @override
  String get chartInstrument => 'Instrumento';

  @override
  String get chartYourInvestment => 'O seu investimento';

  @override
  String get chartBoughtAt => 'Comprado a';

  @override
  String get chartSoldAt => 'Vendido a';

  @override
  String get chartManage => 'Gerir';

  @override
  String get chartPositionSize => 'Dimensão da posição';

  @override
  String get chartLeverage => 'Alavancagem';

  @override
  String get chartLiquidationPrice => 'Preço de liquidação';

  @override
  String get chartYouHold => 'Tem';

  @override
  String polyPosIfReaches(String side) {
    return 'Se $side chegar a';
  }

  @override
  String get polyPosWorthNow => 'Vale agora';

  @override
  String get polyPosWorthThen => 'Valeria';

  @override
  String get polyPosNow => 'Agora';

  @override
  String polyPosIfWins(String side) {
    return 'Se $side ganhar';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Definir venda a $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'desde a compra a $price';
  }

  @override
  String get polyPosDragHint => 'Arrasta o ponteiro para veres quanto valeria';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent desde $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'A sua média $price';
  }

  @override
  String get chartNoData => 'Sem dados para o gráfico';

  @override
  String get ledgerBetPrepared =>
      'Gastos ativados. Revê a previsão para continuar.';

  @override
  String get moveAddPredictions => 'Adicionar a Previsões';

  @override
  String get moveAddInvesting => 'Adicionar a Investimentos';

  @override
  String get moveWithdrawPredictions => 'Levantar de Previsões';

  @override
  String get moveWithdrawInvesting => 'Levantar de Investimentos';

  @override
  String get moveBuyBitcoin => 'Comprar bitcoin';

  @override
  String get dollarDeposit => 'Depósito em Dólares';

  @override
  String get dollarWithdrawal => 'Levantamento em dólares';

  @override
  String get moveSellBitcoin => 'Vender bitcoin';

  @override
  String get moveTransfer => 'Mover dinheiro';

  @override
  String get moveVerb => 'Mover';

  @override
  String get moveToBitcoin => 'Mover para Bitcoin';

  @override
  String get moveAdd => 'Adicionar';

  @override
  String get moveWithdraw => 'Levantar';

  @override
  String get moveBuy => 'Comprar';

  @override
  String get moveSell => 'Vender';

  @override
  String get moveFailure =>
      'Não foi possível concluir a transferência. Verifique o estado antes de tentar novamente.';

  @override
  String get moveInvestingBalance => 'O seu saldo de Investimentos';

  @override
  String moveAmountArrived(String amount) {
    return '$amount chegaram à sua conta de Despesas';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount enviados para $name. A aguardar confirmação.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações',
      one: '1 transação',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Permitir gastos em Previsões';

  @override
  String get ledgerSummaryContracts => 'Contratos autorizados';

  @override
  String get ledgerPmEnableShareTrading => 'Permitir vender e resgatar';

  @override
  String get feeBitcoinNetwork => 'Rede Bitcoin';

  @override
  String get feeLightningNetwork => 'Pagamento Lightning';

  @override
  String get feePredictions => 'Negociação de previsões';

  @override
  String get feeConversion => 'Conversão de moeda';

  @override
  String get feeApp => 'Taxa da aplicação';

  @override
  String get feeNoHistory => 'Sem taxas neste período';

  @override
  String get feeTotalPaid => 'Total de taxas';

  @override
  String feeShareOfTotal(String share) {
    return '$share% do total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações',
      one: '1 transação',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Últimos $count minutos';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Abaixo do tamanho mínimo da ordem.';

  @override
  String investingMinimumOrder(String amount) {
    return 'O mínimo é $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Cada ordem deve ser de pelo menos $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return 'Serão retirados $amount do seu saldo de Investimentos.';
  }

  @override
  String get investingThinMarket =>
      'Este mercado tem pouca liquidez neste momento. Pode obter um preço pior do que o apresentado.';

  @override
  String get investingFeeApprovalFailed =>
      'A aprovação da taxa não foi concluída. Tente novamente.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Não foi possível verificar as taxas dos Investimentos. Tente novamente.';

  @override
  String get investingViewOrders => 'Ver ordens';

  @override
  String get investingViewPositions => 'Ver posições';

  @override
  String get investingBought => 'Comprado';

  @override
  String get investingSold => 'Vendido';

  @override
  String get investingBalanceUpdating =>
      'O seu saldo será atualizado dentro de momentos.';

  @override
  String get investingNoFillConfirmed => 'Execução não confirmada';

  @override
  String get investingPartiallyClosed => 'Parcialmente fechada';

  @override
  String get investingPositionClosed => 'Posição fechada';

  @override
  String get investingAmountClosed => 'Montante fechado';

  @override
  String get investingExitPrice => 'Preço de saída';

  @override
  String get investingProfitBeforeCosts =>
      'Lucro / perda (antes das taxas e do financiamento)';

  @override
  String get investingStillOpen => 'Ainda aberta';

  @override
  String get investingOrderAccepted => 'Ordem colocada';

  @override
  String get investingCloseOrderAccepted => 'Ordem de fecho colocada';

  @override
  String get investingOrderPendingFill =>
      'A sua ordem foi aceite. Pode ser executada ao longo do tempo. Pode consultá-la ou cancelá-la nos Investimentos.';

  @override
  String get investingCurrentPrice => 'Preço atual';

  @override
  String get investingInsufficientBalance =>
      'Saldo insuficiente para esta negociação.';

  @override
  String get investingTradeRejected =>
      'A bolsa rejeitou este pedido. Reveja as suas ordens antes de tentar novamente.';

  @override
  String get investingSubmissionUnknown =>
      'A bolsa ainda não confirmou o resultado. Verifique as suas ordens e o saldo antes de tentar novamente.';

  @override
  String get betConfirmingWithVenue => 'A confirmar com a Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'A confirmar com a bolsa…';

  @override
  String get investingOrderNotPlaced =>
      'Esta ordem não foi concluída. Nada foi registado.';

  @override
  String get investingApprovalExpired =>
      'A aprovação expirou. Reveja a negociação e aprove novamente.';

  @override
  String investingLeverageCapped(int max) {
    return 'A Kute limita a alavancagem a ${max}x na sua região.';
  }

  @override
  String get investingMarginMode => 'Modo de margem';

  @override
  String get investingCrossMargin => 'Saldo partilhado';

  @override
  String get investingIsolatedMargin => 'Saldo separado';

  @override
  String get investingReturnOnInvestment => 'Retorno do investimento';

  @override
  String get investingCollateral => 'Garantia';

  @override
  String get investingFundingPaid => 'Financiamento pago';

  @override
  String get investingFundingReceived => 'Financiamento recebido';

  @override
  String get investingDepositsUnavailable =>
      'Os depósitos nos Investimentos estão temporariamente indisponíveis';

  @override
  String get investingWithdrawalsUnavailable =>
      'Os levantamentos dos Investimentos estão temporariamente indisponíveis';

  @override
  String get betReceiptCost => 'Custo';

  @override
  String get betReceiptPayout => 'Pagamento se ganhares';

  @override
  String get betReceiptUpdating => 'Os valores finais estão a ser atualizados.';

  @override
  String get betViewPrediction => 'Ver previsão';

  @override
  String get betSaleProceeds => 'Valor antes das taxas';

  @override
  String get betSaleReturn => 'Lucro / perda estimado antes das taxas';

  @override
  String get betAddFundsToPredict => 'Adicionar fundos para prever';

  @override
  String get betMarketNotReady =>
      'Este mercado ainda não está aberto. Tenta novamente dentro de momentos.';

  @override
  String get betSaleNoBuyers =>
      'Ninguém está a comprar este resultado neste momento. Podes esperar ou manter as tuas unidades.';

  @override
  String get betSaleTooThin =>
      'Não há compradores suficientes a este preço. Tenta um valor menor ou espera.';

  @override
  String get betSaleBalanceChanged =>
      'As tuas unidades disponíveis mudaram. Atualiza a posição e revê novamente.';

  @override
  String get betMarketEndedReview =>
      'Este mercado terminou. Atualiza a posição para ver as ações disponíveis.';

  @override
  String get betApprovalRefresh =>
      'Não foi possível verificar a tua aprovação. Revê a ação novamente.';

  @override
  String get betActionNotCompleted =>
      'Esta ação não foi concluída. Verifica o saldo e a atividade antes de tentares novamente.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Cripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Ações';

  @override
  String get investingCommodities => 'Matérias-primas';

  @override
  String get investingIndices => 'Índices';

  @override
  String get investingPrelaunch => 'Pré-lançamento';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Baixa liquidez';

  @override
  String get investingStats => 'Estatísticas';

  @override
  String investingAboutMarket(String name) {
    return 'Sobre $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Manter isto custa cerca de $amount por dia à taxa atual.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'À taxa atual, esta posição recebe cerca de $amount por dia, e isso pode passar a ser um custo.';
  }

  @override
  String get investingCancelled => 'Ordem cancelada';

  @override
  String get investingAllCancelled => 'Ordens canceladas';

  @override
  String get investingRecurringStopped => 'Ordem interrompida';

  @override
  String get investingCancelUnconfirmed =>
      'O cancelamento não foi confirmado. Verifique as suas ordens abertas antes de tentar novamente.';

  @override
  String get investingOrderType => 'Tipo de ordem';

  @override
  String get investingReference => 'Referência da ordem';

  @override
  String get investingCloseRemainderNote =>
      'O seu saldo será atualizado dentro de momentos. Consulte as ordens abertas para verificar se resta alguma ordem de fecho.';

  @override
  String get betSalePending => 'Estado da venda pendente';

  @override
  String get betSalePendingDetail =>
      'Ainda não há uma execução confirmada. Verifica as posições e as ordens abertas antes de tentares novamente.';

  @override
  String get betClaimUpdating =>
      'Resgate confirmado. O valor creditado está a ser atualizado.';

  @override
  String get betClaimAdded => 'Adicionado ao teu saldo de Previsões.';

  @override
  String get investingCancellationIncomplete =>
      'Não foi possível identificar algumas ordens. Nada foi cancelado. Atualize as suas ordens e tente novamente.';

  @override
  String get investingOrderCount => 'Ordens';

  @override
  String get investingCancellationDetails =>
      'Os montantes já executados permanecem na sua conta.';

  @override
  String get betPreviousOrderChecked =>
      'Ordem anterior verificada. Revê as ordens e o saldo antes de continuar.';

  @override
  String get walletPortfolioAction => 'Portefólio';

  @override
  String get seeFullPortfolioAndActivity => 'Ver todo o portefólio e atividade';

  @override
  String get walletActionsWalletChanged =>
      'A carteira mudou. Reabre o menu de ações para continuar.';

  @override
  String get ledgerBuilderReviewEach =>
      'Revê cada previsão no teu Ledger. A configuração ou uma submissão incerta pausa a carteira.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Liga o teu Ledger para verificar os fundos disponíveis.';

  @override
  String get builderRunPaused =>
      'Carteira pausada. Revê o estado acima antes de continuar.';

  @override
  String get builderRunReviewRemaining => 'Rever previsões restantes';

  @override
  String get builderRunSummary => 'Submissões da carteira';

  @override
  String get builderOrderStatusPending =>
      'Estado da ordem pendente. Verifica o estado antes de continuar.';

  @override
  String get investingTwapPending =>
      'A sua ordem programada anterior pode já estar em execução. Novas ordens programadas estão bloqueadas até o estado ser conhecido. Consulte a sua conta Hyperliquid antes de continuar.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'A ordem programada anterior foi aceite. Não foi enviada uma nova ordem. Reveja a sua conta antes de colocar outra.';

  @override
  String get investingTwapPreviouslyRejected =>
      'A ordem programada anterior não foi aceite. Não foi enviada uma nova ordem. Reveja a ordem antes de tentar novamente.';

  @override
  String get investingTwapPreviouslyExpired =>
      'A janela da ordem programada anterior terminou e o seu resultado nunca foi confirmado. Não foi enviada uma nova ordem. Consulte as execuções na sua conta Hyperliquid antes de colocar outra.';

  @override
  String get investingTotal => 'Total em investimentos';

  @override
  String get predictionsTotal => 'Total em previsões';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount em ordens abertas';
  }

  @override
  String get portfolioTabOpen => 'Abertas';

  @override
  String get portfolioTabOrders => 'Ordens';

  @override
  String get portfolioTabStatistics => 'Estatísticas';

  @override
  String get portfolioBalanceDollars => 'Dólares';

  @override
  String get portfolioRebalance => 'Reequilibrar';

  @override
  String get portfolioRebalanceMoving => 'A mover para USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'A mover para USDB… demora alguns minutos';

  @override
  String get portfolioRebalanceHeldOrders => 'Retido por ordens abertas';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Mantido como margem para posições abertas';

  @override
  String get portfolioRebalanceBelowMinimum => 'Abaixo do mínimo para mover';

  @override
  String get portfolioRebalanceNotNow =>
      'Não foi possível mover agora. Toque em Reequilibrar para tentar de novo.';

  @override
  String get sendMoreThanAvailable => 'Isso é mais do que tem disponível.';

  @override
  String get receiveRequestAmount => 'Pedir um valor';

  @override
  String get sendRecentRecipients => 'Recentes';

  @override
  String get sendClipboardAddressFound =>
      'Endereço encontrado na área de transferência. Usar?';

  @override
  String get useIt => 'Usar';

  @override
  String get sendFailedTitle => 'Pagamento não enviado';

  @override
  String get scannerCameraAccessOff =>
      'O acesso à câmara está desligado. Abra as Definições para o permitir.';

  @override
  String get openSettings => 'Abrir Definições';

  @override
  String get sendChooseAccountFirst =>
      'Escolha uma conta disponível antes de enviar.';

  @override
  String get sendWaitForFee =>
      'Aguarde a taxa de rede e depois reveja o pagamento.';

  @override
  String get sendFeeEstimateFailed =>
      'Não foi possível estimar a taxa de rede.';

  @override
  String get lightningInvoiceMemo => 'Pagamento a um utilizador Kute';

  @override
  String get sendEstimatedNetworkFee => 'Taxa de rede estimada';

  @override
  String get searchInvestmentsHint => 'Procurar investimentos';

  @override
  String get searchPredictionsHint => 'Procurar previsões';

  @override
  String get assetDollars => 'Dólares';

  @override
  String get moveSourceDollarsSubtitle => 'Pagar com o saldo em Dólares';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Mantenha $device por perto e desbloqueado.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Desbloqueie a sua Jade';

  @override
  String get hwSignUnlockJadeBody => 'Introduza o seu PIN no dispositivo.';

  @override
  String get hwSignReadyTitle => 'Pronto para enviar';

  @override
  String get hwSignReadyBody =>
      'O seu dispositivo assinou. Nada sai da sua carteira até enviar.';

  @override
  String get hwSignSendingTitle => 'A enviar o seu pagamento';

  @override
  String get hwSignSendingBody =>
      'Demora alguns segundos. Mantenha a aplicação aberta.';

  @override
  String get usdSendTitle => 'Enviar dólares';

  @override
  String get usdSendPickCoin =>
      'Escolha o que vão receber. Os seus dólares são convertidos à saída.';

  @override
  String get usdSendAddressHint => 'Cole o endereço de destino';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Este não é um endereço da rede $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Os destinos ainda estão a carregar. Tente de novo daqui a pouco.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Nenhum destino disponível de momento. Verifique a ligação e tente de novo.';

  @override
  String usdSendMinimum(String amount) {
    return 'O mínimo que pode enviar é $amount.';
  }

  @override
  String get usdSendNotEnough => 'Não tem dólares suficientes.';

  @override
  String get usdSendFailed =>
      'Não foi possível enviar. Os seus dólares não saíram.';

  @override
  String get receiveOneOffTag => 'um pagamento';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Expira em $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Depósitos atrasados podem ter um preço diferente.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Moeda ou rede errada? Você pode perder seu dinheiro.';

  @override
  String get receiveOneOffNewAddress => 'Obter um novo endereço';

  @override
  String get usdFlowStepCoin => 'Escolha uma moeda';

  @override
  String get usdSendAmountSubtitle => 'Quantos dólares você está enviando?';

  @override
  String get usdReceiveTitle => 'Receber dólares';

  @override
  String get usdReceivePickCoin =>
      'Escolha o que estão te enviando. Cai nos seus dólares.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'As moedas ainda estão carregando. Tente de novo em instantes.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Nenhuma moeda disponível de momento. Verifique a ligação e tente de novo.';

  @override
  String get usdReceiveShareStep => 'Compartilhe isto';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Envie apenas $asset na rede $network para este endereço.';
  }

  @override
  String get usdReceiveCreating => 'Preparando seu endereço.';

  @override
  String get receiveAlsoAccepts => 'Também aceita';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'As moedas ainda estão carregando. Tente de novo em instantes.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Escolha o que estão te enviando. Chega como bitcoin.';

  @override
  String get receivePickNetwork => 'Em qual rede?';

  @override
  String get betAdvancedSale => 'Venda avançada';

  @override
  String get betSaleStatusChecked => 'Estado da venda verificado';

  @override
  String get betSaleStatusCheckedDetail =>
      'Vê as tuas posições e ordens abertas para saberes onde ficou a venda.';

  @override
  String get betSoldConfirming => 'Vendido · a confirmar';

  @override
  String get betSaleNotMatched =>
      'Já não havia compradores ao seu preço, por isso nada foi vendido. As suas unidades estão seguras.';

  @override
  String get betSaleFailedOnChain =>
      'A venda foi correspondida, mas não foi concluída na rede. As unidades continuam a ser suas.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Vendidas $sold de $total unidades a $price. $remaining unidades continuam à venda ao seu preço.';
  }

  @override
  String get betSaleSettlingNote =>
      'A liquidar na rede. O seu saldo atualiza dentro de momentos.';

  @override
  String get betPlacingPrediction => 'A registar a previsão…';

  @override
  String get betMatchedConfirming => 'Correspondida · a confirmar';

  @override
  String get betSettingUpWallet => 'A configurar a sua carteira de Previsões…';

  @override
  String get betSetupSlow =>
      'A tua conta de Previsões ainda está a ser configurada. Pode demorar um minuto. Tenta novamente em breve.';

  @override
  String get betSetupFailed =>
      'Não foi possível concluir a configuração da tua conta de Previsões. O teu dinheiro está seguro. Tenta novamente.';

  @override
  String get betVenueBalanceRefused =>
      'Saldo ou autorização insuficiente para este mercado. O teu dinheiro está seguro. Tenta um valor mais pequeno.';

  @override
  String get betVenueSettling =>
      'A Polymarket ainda está a liquidar uma negociação anterior no teu saldo. O teu dinheiro está seguro. Tenta novamente daqui a pouco.';

  @override
  String get betDepositStillConverting =>
      'O teu depósito ainda está a ser preparado para uso. Tenta novamente dentro de momentos.';

  @override
  String get betPreviousStillPlacing =>
      'A tua última previsão ainda está a ser colocada. Verifica o estado dentro de momentos.';

  @override
  String get betApprovingSpend => 'A aprovar…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Compradas $bought de $total unidades a $price. Não havia mais vendedores ao seu preço, por isso o resto não foi comprado.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Vendidas $sold de $total unidades a $price. Não havia mais compradores ao seu preço, por isso o resto não foi vendido.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Compradas $bought de $total unidades a $price. O resto aguarda ao seu preço em Ordens abertas.';
  }

  @override
  String get betBuyNotMatched =>
      'Já não havia vendedores ao seu preço, por isso nada foi comprado. O seu dinheiro não foi gasto.';

  @override
  String get betBuyFailedOnChain =>
      'A previsão foi correspondida, mas não foi concluída na rede. O seu dinheiro não foi gasto.';

  @override
  String get sendAlsoSendsTo => 'Também envia para';

  @override
  String get ledgerSellOrderType => 'Tipo de ordem';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Estes termos são fixos. A tua Ledger revê e assina exatamente esta ordem.';

  @override
  String get betSharesToSell => 'Unidades a vender';

  @override
  String get betPricePerShare => 'Preço por unidade';

  @override
  String get betOrderDuration => 'Duração';

  @override
  String get betUntilCanceled => 'Até cancelar';

  @override
  String get advancedFillsNow => 'Executa já';

  @override
  String get advancedRests => 'Aguarda no livro';

  @override
  String get betLimitOrderFilled => 'Ordem limite executada';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Compradas $shares ações de $outcome a $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Escolha um preço em passos de $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Escolha um preço de $low a $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'A menor ordem aqui é de $count ações.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count ações em ordens abertas';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Só $count ações estão livres para vender. O resto está nas suas ordens abertas.';
  }

  @override
  String get ordersCancelAllTitle => 'Cancelar todas as ordens?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Isto remove $count ordens abertas:',
      one: 'Isto remove 1 ordem aberta:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Manter ordens';

  @override
  String get betOrderTypeRow => 'Tipo de ordem';

  @override
  String get betReservedRow => 'Reservado';

  @override
  String get betProceedsToPredictions => 'Para Previsões';

  @override
  String get betYourPosition => 'A tua posição';

  @override
  String get betAdvancedSaleSellingAll => 'A vender a posição inteira';

  @override
  String get moveWithdrawDestinationHint =>
      'Escolha o que chega à sua conta de despesas.';

  @override
  String get moveDestDollarsSubtitle => 'Para o seu saldo em Dólares';

  @override
  String get moveConversionOngoing => 'Conversão em curso';

  @override
  String get quotedReceiveExpired =>
      'Este endereço expirou. Não envie outro pagamento. Consulte a Atividade se já pagou.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Valor previsto a receber: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'A sua conta mudou. Feche isto e comece de novo.';

  @override
  String get onetimeRefundAddressTitle => 'Endereço de devolução';

  @override
  String get optionalLabel => 'Opcional';

  @override
  String get quotedReceiveReturnsTo => 'Devolvido para';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Devolvido para $address na rede $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Confirme a retirada de $amount, com até $fee de taxa de rede. Débito máximo: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Não foi possível verificar a taxa de ativação da rede. Tente novamente.';

  @override
  String get errorCopyActivationFeeChanged =>
      'A taxa de ativação da rede mudou. Reveja esta retirada.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Deixe 1 USDC disponível para a taxa de ativação da rede e tente novamente.';

  @override
  String get salProgressPreparing => 'A preparar a sua resposta…';

  @override
  String get salProgressReading => 'A ler a sua pergunta…';

  @override
  String get salProgressConnecting => 'A ligar os detalhes…';

  @override
  String get salProgressWriting => 'A dar forma à resposta…';

  @override
  String get salProgressChecking => 'A verificar os detalhes…';

  @override
  String get receiveOwnRefundAddress =>
      'Usa um endereço da tua carteira que não necessite de memo ou tag para reembolsos.';

  @override
  String get standingDepositsRefund => 'Pedir reembolso';

  @override
  String get standingDepositsRefundRequested =>
      'Reembolso pedido. Ainda não foi enviado.';

  @override
  String get standingDepositsRefundNote =>
      'Devolve este depósito a um endereço que controlas na rede de origem. Podem aplicar-se taxas de rede.';

  @override
  String get standingDepositsOperatorRefund =>
      'Este depósito necessita do apoio do fornecedor para ser devolvido.';

  @override
  String get standingDepositsUnknownRefund =>
      'O estado do reembolso está a ser verificado. Não faças outro pedido.';

  @override
  String get activityNeedsReturn => 'Por devolver';

  @override
  String get activityReturnRequested => 'Devolução pedida';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordem aceite. Consulte as posições e ordens abertas para acompanhar a execução.';

  @override
  String get betAccountUnavailable =>
      'Não foi possível verificar a sua conta de Previsões. Atualize as Previsões e tente novamente.';

  @override
  String get betConnectionUnavailable =>
      'Não foi possível contactar a Polymarket. Verifique a ligação e tente novamente.';

  @override
  String get betConnectionSlowNotSent =>
      'A sua ligação está lenta e esta ordem não foi enviada.';

  @override
  String get betFeesUnavailable =>
      'Não foi possível verificar as taxas. Atualize a estimativa e tente novamente.';

  @override
  String get betMarketUnavailable =>
      'Este mercado não está pronto para aceitar esta ordem. Atualize o mercado e tente novamente.';

  @override
  String get betOrderFormatRejected =>
      'A Polymarket rejeitou o formato da ordem. Não foi colocada nenhuma ordem.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Não há unidades suficientes a este preço. Tente um valor menor ou aguarde.';

  @override
  String get betSideMismatchStopped =>
      'A ordem não correspondia ao lado escolhido, por isso nada foi colocado. Verifique a sua escolha e tente novamente.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Até $amount pode ser executado agora a este preço. Nada foi comprado. Tente esse valor ou menos.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'O preço subiu para $price, acima do seu limite de $limit, por isso nada foi comprado. Tente novamente ao novo preço.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Até $price por ação';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Tentar novamente a $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'O preço desceu para $price, abaixo do seu limite de $limit, por isso nada foi vendido. Tente novamente ao novo preço.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investir e Previsões';

  @override
  String get walletsEvmKey => 'Chave de Investir e Previsões';

  @override
  String get walletsInvestingAccount => 'Conta de Investir';

  @override
  String get walletsInvestingAccountNote =>
      'Os seus fundos de Investir na Hyperliquid estão neste endereço. É o endereço da sua chave de Investir e Previsões. Seguro de partilhar. Não dá acesso aos seus fundos.';

  @override
  String get walletsPredictionsWallet => 'Carteira de Previsões';

  @override
  String get walletsPredictionsWalletNote =>
      'Os seus fundos de Previsões estão nesta carteira inteligente na Polymarket, controlada pela sua chave de Investir e Previsões. Seguro de partilhar. Não dá acesso aos seus fundos.';

  @override
  String get walletsEvmNotSetUp => 'Ainda não configurado';

  @override
  String get walletsEvmFormatStandard => 'Formato padrão';

  @override
  String get walletsEvmFormatLegacy => 'Formato antigo';

  @override
  String get walletsPrivateKey => 'Chave privada';

  @override
  String get walletsPrivateKeyWarning =>
      'Quem tiver esta chave controla os seus fundos de Investir e Previsões. Nunca a partilhe.';

  @override
  String get walletsShowPrivateKey => 'Mostrar chave';

  @override
  String get walletsPrivateKeyCopied =>
      'Chave copiada. A área de transferência é limpa em 60 segundos.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Não foi possível ler esta chave. Tente novamente.';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsNotificationsOn => 'Ativadas';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Desativadas · Toque para ativar';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Desativadas · Ative nas Definições do dispositivo';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Ative as notificações da Kute na app Definições do dispositivo.';

  @override
  String get buyUnavailableTitle => 'Compra indisponível';

  @override
  String get buyUnavailableBody =>
      'De momento, não há fornecedores de compra disponíveis.';

  @override
  String get capabilityComingSoon => 'Brevemente.';

  @override
  String get capabilityRegionRestricted =>
      'Esta funcionalidade está restrita na região em que a sua ligação à internet parece estar. Se não é aí que está, verifique as definições de VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Atualize a Kute para a versão mais recente para usar esta funcionalidade.';

  @override
  String get capabilityDeviceRestricted =>
      'Esta funcionalidade não está disponível neste dispositivo.';

  @override
  String get capabilityAccountRestricted =>
      'Esta funcionalidade ainda não está disponível para a sua conta.';

  @override
  String get capabilityCountryUnknown =>
      'Não foi possível verificar a sua região com a Kute. Tente novamente.';

  @override
  String get capabilityPolicyUnavailable =>
      'Não foi possível verificar a disponibilidade com a Kute. Tente novamente.';

  @override
  String get capabilityOfflineGrace =>
      'Não é possível contactar o Kute neste momento. Isto continua disponível com base na sua última verificação.';

  @override
  String get capabilityUnavailable =>
      'Esta funcionalidade está indisponível na Kute neste momento.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Alavancagem acima de ${maxLeverage}x não está disponível na sua região.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return 'A $provider está restrita na região em que a sua ligação à internet parece estar. Se não é aí que está, verifique as definições de VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Não foi possível verificar a disponibilidade com a $provider. Tente novamente.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'O trading não está disponível na sua região.';

  @override
  String get gateNotAvailableFromConnection =>
      'Indisponível a partir desta ligação';

  @override
  String get gatePredictionsUnavailable => 'Previsões indisponíveis';

  @override
  String get gateInvestingUnavailable => 'Investir indisponível';

  @override
  String get capabilityRegionTitle => 'Indisponível na sua região';

  @override
  String get capabilityNotAvailableNow => 'Indisponível de momento';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Indisponível em $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Se não é aí que está, verifique as definições de VPN.';

  @override
  String get checkConnection => 'Verificar ligação';

  @override
  String get gateUnavailableTitle => 'Indisponível';

  @override
  String get ledgerInvestingUnavailable =>
      'Investir com o Ledger está indisponível neste momento.';

  @override
  String get ledgerPredictionsUnavailable =>
      'As Previsões com o Ledger estão indisponíveis neste momento.';

  @override
  String get salActionUnavailable => 'Essa ação não está disponível.';

  @override
  String get salPredictionMarketUnavailable =>
      'Este mercado de previsões está indisponível.';

  @override
  String get salMarketUnavailable => 'Este mercado está indisponível.';

  @override
  String get salOpenFromOrder =>
      'Abra o Sal a partir da ordem para usar esse controlo.';

  @override
  String get salCouldNotOpenMarket =>
      'Não foi possível abrir esse mercado. Tente novamente.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Formato de endereço não suportado ou inválido';

  @override
  String get errorCopyDepositTermsChanged =>
      'As condições do depósito mudaram. Tente novamente.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'As condições do depósito reutilizável mudaram. Use um endereço de depósito único.';

  @override
  String get errorCopyFeesUnavailable =>
      'Não foi possível carregar as taxas. Tente novamente.';

  @override
  String get errorCopyWalletNameLength =>
      'Introduza um nome de carteira com até 60 caracteres.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Escolha um tipo de endereço Bitcoin suportado.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Introduza uma frase de recuperação válida de 12 palavras.';

  @override
  String get feeUiEstimatedFees => 'Taxas estimadas';

  @override
  String get feeUiNetworkActivation => 'Ativação na rede';

  @override
  String get feeUiNetworkActivationUpTo => 'Ativação na rede (até)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Definições de taxas indisponíveis';

  @override
  String get fillExecutionPrice => 'Preço de execução';

  @override
  String get fillDirection => 'Direção';

  @override
  String get fillId => 'ID da execução';

  @override
  String get ledgerTotalWithdrawal => 'Total do levantamento';

  @override
  String get hlFillLiquidated => 'Posição liquidada';

  @override
  String get hlFillBoughtAsset => 'Ativo comprado';

  @override
  String get hlFillSoldAsset => 'Ativo vendido';

  @override
  String get hlFillOpened => 'Posição aberta';

  @override
  String get hlFillClosed => 'Posição fechada';

  @override
  String get hlFillReversed => 'Posição invertida';

  @override
  String get hlFillAdded => 'Reforço da posição';

  @override
  String get hlFillReduced => 'Redução da posição';

  @override
  String get hlFillTradeFilled => 'Negociação executada';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novas notificações',
      one: '1 nova notificação',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'As suas notificações';

  @override
  String get notificationsLoadFailedRetry =>
      'Não foi possível carregar as notificações. Tentar novamente';

  @override
  String get notificationsEmpty =>
      'As previsões liquidadas e as negociações fechadas aparecem aqui.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Não foi possível atualizar as negociações. Tentar novamente';

  @override
  String poweredByProvider(String provider) {
    return 'Com tecnologia $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Estamos a trabalhar para trazer $title para a Kute. Fique atento!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount a chegar · depósito em processamento';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount a sair · levantamento em processamento';
  }

  @override
  String get btcPredictPriceToBeat => 'Preço a bater';

  @override
  String get liveBadge => 'Em direto';

  @override
  String get addWalletCreateNew => 'Criar nova carteira';

  @override
  String get addWalletCreateNewSubtitle =>
      'Configuração imediata para os gastos do dia a dia.';

  @override
  String get addWalletRecover => 'Recuperar carteira';

  @override
  String get addWalletRecoverSubtitle =>
      'Restaure com as 12/24 palavras de recuperação.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Assinador isolado da rede, feito por si';

  @override
  String get addWalletKruxSubtitle =>
      'Assinador isolado da rede e de código aberto';

  @override
  String get addWalletOther => 'Outra carteira';

  @override
  String get addWalletOtherSubtitle => 'Código QR, ficheiro ou colar';

  @override
  String get addWalletTrackSubtitle =>
      'Acompanhe qualquer endereço Bitcoin (apenas consulta).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importar $device';
  }

  @override
  String get addWalletImportWallet => 'Importar carteira';

  @override
  String get btcSetupSubtitle =>
      'Crie uma carteira nova ou restaure uma que já tenha.';

  @override
  String get btcSetupCreateSubtitle =>
      'Uma carteira separada com uma nova frase de recuperação de 12 palavras.';

  @override
  String get btcSetupRecoverTitle => 'Recuperar com 12 palavras';

  @override
  String get btcSetupRecoverSubtitle =>
      'Restaure a sua carteira Bitcoin com a respetiva frase de recuperação.';

  @override
  String get btcSetupUnlockFirst =>
      'Desbloqueie a Kute antes de adicionar uma carteira.';

  @override
  String get btcSetupCreateFailed =>
      'Não foi possível criar a carteira Bitcoin. Verifique o nome e tente novamente.';

  @override
  String get btcSetupCreateTitle => 'Criar carteira Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Envie e receba Bitcoin com uma frase de recuperação separada de 12 palavras.';

  @override
  String get btcSetupBackupTitle => 'Guarde as suas 12 palavras';

  @override
  String get btcSetupBackupBody =>
      'Anote-as num local seguro. Vai precisar delas para recuperar esta carteira.';

  @override
  String get btcSetupCreateOrRecover => 'Criar ou recuperar com 12 palavras';

  @override
  String get kuteTagline01 =>
      'O sistema antigo não foi feito para si. Por isso criámos um novo.';

  @override
  String get kuteTagline02 => 'Complicaram o dinheiro. Nós tornámo-lo simples.';

  @override
  String get kuteTagline03 => 'Não precisa de autorização para criar riqueza.';

  @override
  String get kuteTagline04 => 'O seu dinheiro. O seu futuro. As suas regras.';

  @override
  String get kuteTagline05 =>
      'Tenha um pouco hoje. Seja dono do seu futuro amanhã.';

  @override
  String get kuteTagline06 =>
      'Deixe de arrendar o seu futuro. Comece a ser dono dele.';

  @override
  String get kuteTagline07 => 'O futuro pertence a quem o constrói.';

  @override
  String get kuteTagline08 => 'Não está atrasado. Está apenas a começar.';

  @override
  String get kuteTagline09 => 'As grandes coisas começam pequenas.';

  @override
  String get kuteTagline10 => 'O mais difícil é começar. E já começou.';

  @override
  String get kuteTagline11 =>
      'Os dias melhores não chegam sozinhos. É você quem os constrói.';

  @override
  String get kuteTagline12 =>
      'A melhor altura para começar foi ontem. A segunda melhor é agora.';

  @override
  String get splashTagline => 'A mudança começa em si';

  @override
  String get shareCodeTitle => 'Convide amigos e ganhem juntos';

  @override
  String get shareCodeStartUsing => 'Começar a usar a Kute';

  @override
  String get shareCodeSettingUp => 'A preparar o seu código…';

  @override
  String get shareCodeTimedOut =>
      'O seu código está a ser criado. Pode encontrá-lo a qualquer momento em Definições → Programa de referências.';

  @override
  String get referrerCaptureInvalid =>
      'Não conseguimos verificar o seu código de convite. Introduza-o manualmente se tiver um.';

  @override
  String get referrerCodeNotFound =>
      'Não encontrámos esse código. Confirme com o seu amigo.';

  @override
  String get referrerCodeNetwork =>
      'Não foi possível verificar o código. Verifique a sua ligação e tente novamente.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Convite de parceiro $tier';
  }

  @override
  String get referrerGotCode => 'Tem o código de um amigo?';

  @override
  String get referrerCodeAdded => 'Código adicionado';

  @override
  String get referrerAddLater =>
      'Também o pode adicionar mais tarde em Definições → Programa de referências (no prazo de 7 dias).';

  @override
  String get referrerSkip => 'Saltar, não tenho código';

  @override
  String get recoverBtcFailed =>
      'Não foi possível recuperar a carteira Bitcoin. Verifique as 12 palavras e tente novamente.';

  @override
  String get recoverOriginalAddressType => 'Tipo de endereço original';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Escolha o tipo usado pela carteira que está a restaurar.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Os endereços começam por $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Criada em $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Encontrada neste dispositivo. Confirme que o saldo está correto antes de restaurar.';

  @override
  String get recoverOlderVersionSection =>
      'De uma versão anterior neste telemóvel';

  @override
  String get recoverOlderVersionWallet => 'Carteira de uma versão anterior';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Abre com o PIN que essa versão usava';

  @override
  String get recoverOlderVersionIcloud => 'Guardada nas Chaves iCloud';

  @override
  String get recoverOlderVersionEnterPin =>
      'Introduza o PIN que essa versão usava';

  @override
  String get recoverOlderVersionFailed =>
      'Não foi possível restaurar esta cópia.';

  @override
  String get restoreRescueOfferBody =>
      'Ainda há cópias das suas carteiras de uma versão anterior do Kute neste telemóvel. Usá-las em vez de começar de novo?';

  @override
  String get restoreRescueOfferConfirm => 'Usar as cópias guardadas';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Confirme para abrir $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Criar nova carteira';

  @override
  String get btcSetupWalletNameHint => 'Nome da carteira';

  @override
  String get salControlUnavailable =>
      'Esse controlo não está disponível neste ecrã.';

  @override
  String get salChatWith => 'Conversar com o Sal';

  @override
  String get salUnavailable => 'O Sal não está disponível neste momento.';

  @override
  String get salDisclaimer =>
      'Informação factual gerada por IA. Não é aconselhamento de investimento.';

  @override
  String get salAskQuestionHint => 'Faça uma pergunta';

  @override
  String get salStopResponse => 'Parar resposta';

  @override
  String get salSendQuestion => 'Enviar pergunta';

  @override
  String get salPrivateDetailsRemoved => 'Dados privados removidos';

  @override
  String get salPrivateInputBlocked =>
      'Remova dados privados, como endereços de carteira, frases de recuperação, endereços de email ou montantes da sua conta, e faça uma pergunta geral.';

  @override
  String get salAlreadyAccepted =>
      'Esta pergunta já tinha sido aceite. Não gastou outra pergunta do seu limite diário.';

  @override
  String get salResponseStopped => 'Resposta interrompida.';

  @override
  String get salResponseStoppedEarly =>
      'Resposta interrompida antes de terminar.';

  @override
  String get salResetNextDaily => 'na próxima renovação diária';

  @override
  String salResetAt(String time, String day, String month) {
    return 'às $time de $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Já usou as perguntas de hoje. O seu limite renova-se $reset. Pode continuar a pesquisar mercados.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'dentro de cerca de $minutes minutos';
  }

  @override
  String get salRetryInAMinute => 'dentro de cerca de um minuto';

  @override
  String get salRetryInAMoment => 'dentro de momentos';

  @override
  String salRateLimited(String when) {
    return 'Atingiu o limite de perguntas por agora. Volte a perguntar $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Desculpe, não consegui preparar essa resposta agora. Pode reformular?';

  @override
  String get salStubReceiveLightning =>
      'Na Kute, toque em Receber e selecione a carteira de gastos. Pode partilhar o endereço Lightning ou o QR. Para pedir um valor específico, abra “Mais opções”, escolha “Pedir um valor”, introduza o montante e toque em “Criar pedido”. Partilhe o pedido ou o QR com quem vai enviar. Uma conta Bitcoin normal, de hardware ou apenas de consulta recebe on-chain; selecione a carteira de gastos para receber por Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'Na Kute, toque em Receber e selecione a conta que deve receber a bitcoin. Partilhe o endereço Bitcoin ou o QR com quem vai enviar. A carteira de gastos também suporta Lightning. Uma conta Bitcoin normal recebe diretamente on-chain.';

  @override
  String get salStubSendBuy =>
      'Na Kute, toque em Receber para obter bitcoin de outra carteira. Para comprar, toque em Comprar no Início e siga o processo de compra da Cash App. Para enviar, toque em Enviar, selecione a conta de origem, introduza o montante e depois leia ou cole o destinatário em “Enviar para”. Reveja o destino e a taxa e confirme o pagamento. As contas Bitcoin normais enviam on-chain; a carteira de gastos também suporta Lightning. Abrir uma posição em Investir sobre a bitcoin não coloca bitcoin numa carteira.';

  @override
  String get salStubWallets =>
      'A Kute tem uma carteira de gastos para Bitcoin e Lightning. Em Adicionar conta, “Carteira Bitcoin” cria uma conta on-chain separada com uma nova frase de recuperação de 12 palavras, ou recupera uma frase existente. A cópia de segurança aparece separadamente nas frases de recuperação. As contas apenas de consulta acompanham a bitcoin sem guardar chaves de assinatura. Mantenha todas as palavras de recuperação privadas e introduza-as apenas no ecrã de recuperação da carteira, nunca no Sal.';

  @override
  String get salStubLimitOrder =>
      'Uma ordem limite define o preço máximo que paga ao comprar ou o preço mínimo que aceita ao vender. Pode ser executada em parte ou ficar por executar se o mercado não chegar a esse preço.';

  @override
  String get salStubLeverage =>
      'A alavancagem cria uma exposição maior do que a margem que sustenta uma posição. Amplia os ganhos e as perdas. Pode ocorrer uma liquidação quando a margem deixa de cumprir o requisito de manutenção do mercado.';

  @override
  String get salStubFunding =>
      'Os contratos perpétuos não têm data de vencimento. Os pagamentos de financiamento entre posições longas e curtas ajudam a manter o preço do contrato perto do preço de referência. A taxa e quem paga podem mudar.';

  @override
  String get salStubRecoveryPhrase =>
      'Uma frase de recuperação pode restaurar o acesso a uma carteira. Quem a tiver pode conseguir controlar a carteira. Mantenha-a privada e nunca a cole no Sal nem num chat de apoio.';

  @override
  String get salStubApy =>
      'A TAE descreve um rendimento anualizado que inclui a capitalização. Uma taxa apresentada pode mudar e não garante rendimentos futuros.';

  @override
  String get salStubPredictionMarket =>
      'Um mercado de previsões negocia contratos ligados a um evento definido. As regras de resolução publicadas pelo mercado determinam o resultado. Os preços refletem a atividade de negociação e não garantem o desfecho.';

  @override
  String get salStubStocksPerps =>
      'Uma ação representa uma participação numa empresa. Um contrato perpétuo é um derivado sem data de vencimento e pode envolver financiamento e risco de liquidação. Um perpétuo ligado a uma ação não dá a propriedade das ações da empresa.';

  @override
  String get salStubOffline =>
      'O Sal não consegue obter informação pública atual neste momento. Tente novamente daqui a pouco. Pode continuar a fazer perguntas gerais sobre tipos de ordem, alavancagem ou mercados de previsões.';

  @override
  String get salStubLiveUnavailable =>
      'A informação em tempo real está indisponível.';

  @override
  String searchNoResultsFor(String query) {
    return 'Sem resultados para “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Escreva para pesquisar mercados';

  @override
  String get searchMarketsHint => 'Pesquisar mercados';

  @override
  String get searchYourWallet => 'Pesquisar na sua carteira';

  @override
  String get searchNoMatchingActivity => 'Nenhuma atividade corresponde';

  @override
  String searchYourPosition(String outcome) {
    return 'A sua posição · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count formas de negociar $ticker',
      one: 'Mais 1 forma de negociar $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'A pesquisar mercados…';

  @override
  String get searchFilterAll => 'Tudo';

  @override
  String get searchSearching => 'A pesquisar…';

  @override
  String get salViewMarket => 'Ver mercado';

  @override
  String get salPredictionsMarket => 'Mercado de Previsões';

  @override
  String get salMarket => 'Mercado';

  @override
  String get salStockLinkedInvestingMarket =>
      'Mercado de Investir ligado a ações';

  @override
  String get salCryptoInvestingMarket => 'Mercado de Investir em cripto';

  @override
  String get salSpotMarket => 'Mercado à vista';

  @override
  String get salStockLinkedSpotMarket => 'Mercado à vista ligado a ações';

  @override
  String get salInvestingMarket => 'Mercado de Investir';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Atividade pública';

  @override
  String get salMarkPrice => 'Preço de referência';

  @override
  String get salResolutionRules => 'Regras de resolução';

  @override
  String get salStockLinkedDisclaimer =>
      'Produto ligado a ações, não é propriedade das ações subjacentes.';

  @override
  String salAsOf(String date) {
    return 'Em $date';
  }

  @override
  String get salShowLess => 'Mostrar menos';

  @override
  String salShowMore(int count) {
    return 'Mostrar mais $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transação: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Divulgado: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Não foi possível abrir esta fonte.';

  @override
  String get tnPredictionWon => 'Previsão ganha';

  @override
  String get tnPredictionLost => 'Previsão perdida';

  @override
  String get tnPredictionSettled => 'Previsão liquidada';

  @override
  String get tnPredictionBought => 'Previsão comprada';

  @override
  String get tnPredictionSold => 'Previsão vendida';

  @override
  String get tnTradeClosedProfit => 'Negociação fechada com lucro';

  @override
  String get tnTradeClosed => 'Negociação fechada';

  @override
  String get tnClosingFill => 'Execução de fecho';

  @override
  String get tnSettlementPayout => 'Pagamento da liquidação';

  @override
  String get tnPositionCostBasis => 'Custo de aquisição da posição';

  @override
  String get tnReturnLessCost => 'Retorno menos o custo de aquisição';

  @override
  String get tnProfitDetails => 'Detalhes do lucro';

  @override
  String get tnFeesMayAffect => 'Outras taxas podem afetar o lucro líquido';

  @override
  String get tnResult => 'Resultado';

  @override
  String get tnCheckClaimStatus =>
      'Abra as Posições para ver o estado do resgate';

  @override
  String get tnNetProfit => 'Lucro líquido';

  @override
  String get tnTradingPnl => 'Lucros da negociação';

  @override
  String get tnAllTradingFees => 'Todas as taxas de negociação';

  @override
  String get tnFunding => 'Financiamento recebido / pago';

  @override
  String get tnIncludes => 'Inclui';

  @override
  String get tnIncludesAllCloses => 'Abertura, fechos parciais e fecho final';

  @override
  String get tnClosedPnlExchange => 'Lucros fechados (bolsa)';

  @override
  String get tnFillFee => 'Taxa de execução';

  @override
  String get tnFilledSize => 'Quantidade executada';

  @override
  String get tnFillPrice => 'Preço de execução';

  @override
  String get tnAccounting => 'Contabilização';

  @override
  String get tnSeeTradeHistory =>
      'Veja o histórico de negociações para todas as taxas e financiamento';

  @override
  String get tnClaimCredited => 'Resgate creditado';

  @override
  String get tnAverageFillPrice => 'Preço médio de execução';

  @override
  String get tnTransaction => 'Transação';

  @override
  String get tnFullPosition => 'Posição completa';

  @override
  String get tnPrediction => 'Previsão';

  @override
  String txValueAtTx(String value, String change) {
    return 'Valor na transação: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Levantamento on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Desconhecido';

  @override
  String get openInvestPlacementFailed => 'Falha ao colocar';

  @override
  String get openInvestUpdatingPosition => 'A atualizar a posição…';

  @override
  String get openInvestOpenPredictions => 'Previsões abertas';

  @override
  String get openInvestPositionsUnavailable => 'Posições indisponíveis';

  @override
  String get openInvestNoOpenPredictions => 'Sem previsões abertas';

  @override
  String get openInvestNoOpenInvestments => 'Sem investimentos abertos';

  @override
  String openInvestHeld(String amount) {
    return '$amount em carteira';
  }

  @override
  String get walletNotFound => 'Carteira não encontrada';

  @override
  String get settingsSupportInfo => 'Informação para o suporte';

  @override
  String get settingsAppVersion => 'Versão da app';

  @override
  String get settingsAffiliateId => 'Número de utilizador';

  @override
  String get settingsAffiliateIdNotRegistered => 'Ainda não registado';

  @override
  String get feeVendorLightningRouting => 'Encaminhamento Lightning';

  @override
  String liveSince(String time) {
    return 'desde as $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Permissão de Bluetooth recusada. Ative-a nas Definições.';

  @override
  String get jadeBluetoothOff =>
      'O Bluetooth está indisponível. Ligue o Bluetooth e tente novamente.';

  @override
  String get jadeScanFailed =>
      'A pesquisa por Bluetooth falhou. Tente novamente.';

  @override
  String get jadeDisconnected =>
      'A Jade desligou-se. Volte a ligá-la e tente novamente.';

  @override
  String get jadePinAuthFailed =>
      'A autenticação por PIN falhou. Tente novamente.';

  @override
  String get jadeNotConnected => 'A Jade não está ligada ou autenticada';

  @override
  String get jadeCancelledOnDevice => 'A operação foi cancelada na Jade.';

  @override
  String get jadeBadParams =>
      'Foram enviados parâmetros inválidos à Jade. Tente novamente.';

  @override
  String get jadeCommunicationError =>
      'Erro de comunicação com a Jade. Volte a ligá-la.';

  @override
  String get jadeLocked => 'A Jade não está desbloqueada. Introduza o seu PIN.';

  @override
  String get jadeWrongPin =>
      'PIN incorreto. Atenção: 3 tentativas falhadas repõem o dispositivo.';

  @override
  String get jadeNotAJade =>
      'O dispositivo não é uma Blockstream Jade. Verifique o seu dispositivo.';

  @override
  String get jadeNotFound =>
      'Nenhuma Jade encontrada. Verifique se:\n1. A Jade está ligada\n2. O Bluetooth está ativo na Jade e no telemóvel\n\nDica: também pode usar o Modo QR para ler a sua xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Não é possível contactar o servidor de PIN. Verifique a internet ou use o Modo QR.';

  @override
  String get jadePinServerEmpty =>
      'O servidor de PIN devolveu uma resposta vazia. Verifique a ligação à internet ou experimente o Modo QR.';

  @override
  String get jadePinServerBlockstream =>
      'Não é possível contactar o servidor de PIN da Blockstream. Verifique a ligação à internet ou use o Modo QR.';

  @override
  String get betConfirmedAppearing =>
      'Confirmada. A aparecer nas suas previsões…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'O seu depósito chegou. Os preços mudaram desde que confirmou. Abra a ordem novamente para a colocar.';

  @override
  String get hlFundsTimeout =>
      'Os fundos não chegaram a tempo. Tente novamente.';

  @override
  String get betAutofireFundsTimeout =>
      'Os seus fundos estão seguros no saldo da Polymarket, mas não foi possível registar a previsão automaticamente. Abra as Previsões e toque para a registar novamente. Deve ser imediato.';

  @override
  String get betAutofireBookUnavailable =>
      'Não foi possível contactar a Polymarket para registar a previsão. Os seus fundos estão seguros no saldo da Polymarket. Tente novamente.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Os depósitos em Investir estão temporariamente indisponíveis.';

  @override
  String get movePredictionsWalletNotReady =>
      'A carteira de Previsões ainda não está pronta.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Não foi possível aceder às Previsões agora. Nada foi enviado. Verifica a tua ligação e tenta novamente.';

  @override
  String get moveDepositRouteUnavailable =>
      'Esta via de depósito está temporariamente indisponível. Tente mais tarde.';

  @override
  String get moveWalletNotReady =>
      'A carteira ainda não está pronta. Tente novamente dentro de momentos.';

  @override
  String get moveSelectCurrency => 'Selecionar moeda';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Abra as Previsões e escolha Disponibilizar fundos para confirmar no seu Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Custo estimado da conversão';

  @override
  String get moveNotQuoted => 'Sem cotação';

  @override
  String get moveCashAppMayCharge => 'A Cash App pode cobrar taxas adicionais.';

  @override
  String get moveAvailableCaption => 'disponível';

  @override
  String moveFeeAbout(String amount) {
    return 'Taxa de cerca de $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount de $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount para $destination';
  }

  @override
  String get moveBankComingSoon =>
      'As transferências bancárias chegam brevemente.';

  @override
  String get moveShownBeforeSigning => 'Apresentada antes de assinar';

  @override
  String get movePurchaseFee => 'Taxa de compra';

  @override
  String get moveAddFunds => 'Adicionar fundos';

  @override
  String get moveHintAWallet => 'uma carteira';

  @override
  String moveHintTwo(String first, String second) {
    return '$first ou $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Escolha de onde vem o dinheiro: $list.';
  }

  @override
  String get moveBuyFrom => 'Comprar de';

  @override
  String get moveMoveFrom => 'Mover de';

  @override
  String get moveMoveTo => 'Mover para';

  @override
  String get moveSelectedBadge => 'SELECIONADO';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Ronda em direto';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset Sobe ou Desce $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Alvo $price';
  }

  @override
  String get predictPastRounds => 'Rondas anteriores';

  @override
  String get predictNoOpenMarketsCategory =>
      'De momento, não há mercados abertos nesta categoria';

  @override
  String predictSharesCount(String count) {
    return '$count unidades';
  }

  @override
  String predictStartsIn(String time) {
    return 'Começa dentro de $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Em direto · Termina dentro de $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Termina dentro de $time';
  }

  @override
  String get predictYesChance => 'Probabilidade de Sim';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome à frente';
  }

  @override
  String get betSlipBalanceUpdating => 'A atualizar o saldo…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Disponível $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Previsão avançada';

  @override
  String betSlipLimitAt(String price) {
    return 'Limite · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Fica ao seu preço até ser executada ou até a cancelar. Pode nunca ser executada.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'É executada de imediato às probabilidades atuais, pagando até mais $slippage% se o preço mudar antes de concluir.';
  }

  @override
  String get slipExpertSettings => 'Definições avançadas';

  @override
  String get betSlipEstimatedShares => 'Unidades estimadas';

  @override
  String get betSlipFromPredictions => 'De Previsões';

  @override
  String marketCardStartsIn(String time) {
    return 'Começa dentro de $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Começa a $date';
  }

  @override
  String get marketCardSoon => 'em breve';

  @override
  String get pmOrdersConnectLedger =>
      'Ligue a negociação de Previsões para este Ledger para carregar as ordens.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Não foi possível cancelar todas as ordens. Tente novamente.';

  @override
  String get ordersCancelAll => 'Cancelar todas';

  @override
  String get betHistoryTitle => 'Histórico de previsões';

  @override
  String get betHistoryEmpty => 'Ainda sem previsões';

  @override
  String get betHistoryEmptyBody =>
      'As suas previsões colocadas, ganhas e perdidas aparecem aqui.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Sem resultados em $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Pesquisar $title';
  }

  @override
  String get clearRulesTitle => 'Regras do mercado';

  @override
  String get clearRulesUnavailable =>
      'Não foi possível carregar as regras de resolução completas agora. Pode, ainda assim, fechar esta posição.';

  @override
  String get marketResolved => 'Mercado resolvido';

  @override
  String get slipDependsOnPosition => 'Depende da sua posição aberta';

  @override
  String get slipEnterLimitPrice => 'Introduza um preço limite.';

  @override
  String get slipEnterStartEndPrices => 'Introduza os preços inicial e final.';

  @override
  String get slipScaleMinOrders =>
      'Uma ordem escalonada precisa de pelo menos 2 ordens.';

  @override
  String get slipTwapDurationRange =>
      'A duração tem de ser entre 5 minutos e 7 dias.';

  @override
  String get slipEnterTriggerPrice => 'Introduza um preço de ativação.';

  @override
  String get slipTpAboveEntry => 'O take-profit tem de estar acima da entrada.';

  @override
  String get slipTpBelowEntry =>
      'O take-profit tem de estar abaixo da entrada.';

  @override
  String get slipSlBelowEntry => 'O stop-loss tem de estar abaixo da entrada.';

  @override
  String get slipSlAboveEntry => 'O stop-loss tem de estar acima da entrada.';

  @override
  String get slipTrailingBelow100 =>
      'Introduza uma distância de stop móvel inferior a 100%.';

  @override
  String get slipEnterTrailingDistance =>
      'Introduza uma distância de stop móvel.';

  @override
  String get slipEnterActivationPrice =>
      'Introduza um preço de ativação do stop móvel.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Tem $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Não tem $coin para vender.';
  }

  @override
  String get slipWaitingForPrice => 'A aguardar um preço…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avançado';
  }

  @override
  String get slipMarketOrder => 'Ordem ao mercado';

  @override
  String get slipLimitOrder => 'Ordem limite';

  @override
  String get slipReduceOnly => 'Apenas reduzir';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Apenas maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Slippage máximo de $percent%';
  }

  @override
  String get slipScaleOrder => 'Ordem escalonada';

  @override
  String get slipStopLimit => 'Stop limite';

  @override
  String get slipStopMarket => 'Stop ao mercado';

  @override
  String get slipTakeLimit => 'Take limite';

  @override
  String get slipTakeMarket => 'Take ao mercado';

  @override
  String get slipTwapOrder => 'Ordem TWAP';

  @override
  String get slipScale => 'Escalonada';

  @override
  String get slipProtectPosition => 'Proteger esta posição';

  @override
  String get slipAttachTrailing => 'Juntar stop móvel';

  @override
  String get slipTrailingExplainLong =>
      'Acompanha o máximo e vende a posição quando o preço desce a distância definida. É colocado assim que a ordem é executada.';

  @override
  String get slipTrailingExplainShort =>
      'Acompanha o mínimo e recompra a posição quando o preço sobe a distância definida. É colocado assim que a ordem é executada.';

  @override
  String get slipPercent => 'Percentagem';

  @override
  String get slipDistancePercent => 'Distância (%)';

  @override
  String get slipDistance => 'Distância';

  @override
  String get slipActivationPrice => 'Preço de ativação';

  @override
  String get slipStartFollowingAtPrice =>
      'Começar a acompanhar a partir de um preço';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'A ordem foi executada, mas o stop móvel não foi colocado: $reason';
  }

  @override
  String get slipCross => 'Cruzada';

  @override
  String get slipIsolated => 'Isolada';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Máx. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Apenas margem isolada. Este mercado não suporta margem cruzada.';

  @override
  String slipHeld(String amount) {
    return 'Detido: $amount';
  }

  @override
  String get slipTotalMargin => 'Margem total';

  @override
  String get slipStartPrice => 'Preço inicial';

  @override
  String get slipEndPrice => 'Preço final';

  @override
  String get slipNumberOfOrders => 'Número de ordens';

  @override
  String get slipTwapMinutes => 'Duração (minutos, mín. 5)';

  @override
  String get slipRandomizeTiming => 'Aleatorizar o momento das subordens';

  @override
  String get slipTriggerPrice => 'Preço de ativação';

  @override
  String get slipPostOnlyOption => 'Apenas maker (ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Apenas reduzir (nunca abre uma nova posição)';

  @override
  String get slipTimeInForce => 'Validade da ordem';

  @override
  String get slipAttachTpSl => 'Juntar take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Preço de take-profit';

  @override
  String get slipStopLossPrice => 'Preço de stop-loss';

  @override
  String get slipVerbBuys => 'compra';

  @override
  String get slipVerbSells => 'vende';

  @override
  String get slipVerbGoesLong => 'abre uma posição long em';

  @override
  String get slipVerbGoesShort => 'abre uma posição short em';

  @override
  String get slipMarginCross => 'cruzada';

  @override
  String get slipMarginIsolated => 'isolada';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' com alavancagem de ${leverage}x em margem $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Só pode reduzir a sua posição, nunca abrir uma.';

  @override
  String get slipTpSlSentence =>
      ' Tem um take-profit e um stop-loss associados que fecham a posição quando atingidos.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb uma parte de $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'É executada já ao melhor preço disponível, até $slippage% do preço atual; $action.$extra';
  }

  @override
  String get slipTifIoc => ' O que não for executado de imediato é cancelado.';

  @override
  String get slipTifAlo =>
      ' Fica sempre no livro de ordens (apenas maker), por isso paga a taxa de maker.';

  @override
  String get slipTifGtc =>
      ' Fica no livro de ordens até ser executada ou cancelada.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Fica a $price e só é executada a esse preço ou melhor; $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Coloca $count ordens limite distribuídas entre $start e $end; cada uma $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Divide a ordem em pequenas ordens ao mercado ao longo de $minutes minutos para acompanhar o preço médio; $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Aguarda até $coin negociar a $trigger e depois envia uma ordem ao mercado que $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Aguarda até $coin negociar a $trigger e depois coloca uma ordem limite a $limit que $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Realiza lucro: quando $coin chegar a $trigger, uma ordem ao mercado $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Realiza lucro: quando $coin chegar a $trigger, uma ordem limite a $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Valor da posição';

  @override
  String get slipEstLiquidation => 'Liquidação estimada';

  @override
  String get slipNotional => 'Nocional';

  @override
  String get slipEstEntry => 'Entrada estimada';

  @override
  String get slipRange => 'Intervalo';

  @override
  String slipLegsCount(int count) {
    return '$count ordens';
  }

  @override
  String get slipOver => 'Ao longo de';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Ativação';

  @override
  String get slipLiqNoteCross =>
      'Estimada a partir do capital da sua conta, da sua alavancagem e da margem de manutenção da Hyperliquid (metade da margem inicial à alavancagem máxima). Outras posições, taxas e financiamento alteram-na; a plataforma define o valor final após a execução.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimada a partir da sua margem, da sua alavancagem e da margem de manutenção da Hyperliquid (metade da margem inicial à alavancagem máxima). Taxas, financiamento e escalões de posições grandes alteram-na; a plataforma define o valor final após a execução.';

  @override
  String slipWideSpread(String percent) {
    return 'Spread largo: $percent%. As ordens ao mercado aqui podem ser executadas bem longe do preço médio.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Colocar $side $coin limite';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Colocar $count ordens $side escalonadas';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Iniciar TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Colocar ordem stop';

  @override
  String get slipCtaTakeProfit => 'Colocar take-profit';

  @override
  String get closeMarketUnavailable =>
      'Mercado indisponível. Tente mais tarde.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Detalhes da ordem indisponíveis para este mercado.';

  @override
  String closeTitle(String coin) {
    return 'Fechar $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Fechar $percent% já';
  }

  @override
  String get closeMarketCta => 'Colocar fecho ao mercado';

  @override
  String get closeLimitCta => 'Colocar fecho limite';

  @override
  String get closeStopMarketCta => 'Colocar fecho stop ao mercado';

  @override
  String get closeStopLimitCta => 'Colocar fecho stop limite';

  @override
  String get closeTakeMarketCta => 'Colocar fecho take ao mercado';

  @override
  String get closeTakeLimitCta => 'Colocar fecho take limite';

  @override
  String get closeTwapCta => 'Colocar fecho TWAP';

  @override
  String get closeTwapMinutes => 'Duração (minutos, 5–10080)';

  @override
  String get trailingClose => 'Fechar';

  @override
  String get trailingFollowsLowBuys =>
      'Acompanha o mínimo e compra quando o preço sobe a distância definida.';

  @override
  String get trailingFollowsHighSells =>
      'Acompanha o máximo e vende quando o preço desce a distância definida.';

  @override
  String get trailingDistance => 'Distância do stop móvel';

  @override
  String get trailingDistanceUsd => 'Distância (USD)';

  @override
  String get trailingActivationPriceUsd => 'Preço de ativação (USD)';

  @override
  String get trailingPlace => 'Colocar stop móvel';

  @override
  String get hlOrdersEmpty =>
      'Sem ordens pendentes.\nAs ordens que não são executadas de imediato aparecem aqui.';

  @override
  String get hlOrdersStop => 'Parar';

  @override
  String get hlOrdersReduceOnly => 'Apenas reduzir';

  @override
  String get hlOrdersTrailingStopMarket => 'Stop móvel ao mercado';

  @override
  String get hlNoHistoryYet => 'Ainda sem histórico';

  @override
  String get hlClosePosition => 'Fechar posição';

  @override
  String get hlLongsPayShorts => 'Os longs pagam aos shorts';

  @override
  String get hlShortsPayLongs => 'Os shorts pagam aos longs';

  @override
  String get hlChartEntry => 'Entrada';

  @override
  String get hlChartLiq => 'Liq.';

  @override
  String hlChartYourEntry(String price) {
    return 'A sua entrada $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidação $price';
  }

  @override
  String get hlPositionYouPutIn => 'O seu investimento';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Alavancagem ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Sem alavancagem';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Vale $amount agora';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Lucro $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Perda $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Móvel';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Compra limite';

  @override
  String get hlSellLimit => 'Venda limite';

  @override
  String get hlOrderBookUnavailable => 'Livro de ordens indisponível';

  @override
  String get hlOrderBook => 'Livro de ordens';

  @override
  String get hlEmptyBook => 'Livro vazio';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Negociações recentes';

  @override
  String get hlWaitingNextTrade => 'A aguardar a próxima negociação';

  @override
  String get hlMark => 'Referência';

  @override
  String get hlOpenInterest => 'Interesse aberto';

  @override
  String get hlFunding => 'Financiamento';

  @override
  String hlChartBoughtSize(String size) {
    return 'Comprado $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Vendido $size';
  }

  @override
  String get hlChartYouTraded => 'Negociou aqui';

  @override
  String get hlChartYouBought => 'Comprou aqui';

  @override
  String get hlChartYouSold => 'Vendeu aqui';

  @override
  String hlChartOpenedLong(String size) {
    return 'Abriu long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Abriu short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Reforçou long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Reforçou short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Reduziu long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Reduziu short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Fechou long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Fechou short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Virou para long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Virou para short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidado $size';
  }

  @override
  String get hlChartYouWentLong => 'Ficou long aqui';

  @override
  String get hlChartYouWentShort => 'Ficou short aqui';

  @override
  String get hlChartYouClosedHere => 'Fechou aqui';

  @override
  String get hlWithdrawalsUnavailable =>
      'Os levantamentos estão temporariamente indisponíveis. Tente mais tarde.';

  @override
  String get hlNoMarketsNow => 'Não há mercados para mostrar de momento';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin a $price';
  }

  @override
  String get ledgerSummaryOrder => 'Ordem';

  @override
  String get ledgerSummaryReduceOnly => 'Apenas reduzir';

  @override
  String get ledgerSummaryTrailingDistance => 'Distância do stop móvel';

  @override
  String get ledgerSummaryActivation => 'Ativação';

  @override
  String get ledgerSummaryImmediately => 'Imediatamente';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Taxa de ativação na rede (máximo)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Disponibilizar fundos para levantamento';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Levantar para a sua carteira Bitcoin do Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Stop móvel · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Mercados de 5 minutos';

  @override
  String get builderSetAmount => 'Definir montante';

  @override
  String get builderOrderNotPlaced => 'Não foi possível colocar a ordem.';

  @override
  String get builderBetNotPlaced => 'Não foi possível registar a previsão.';

  @override
  String get builderMarketGone => 'Este mercado já não está disponível.';

  @override
  String get builderStepBuild => 'Criar carteira';

  @override
  String get builderStepAmounts => 'Definir montantes';

  @override
  String get builderStepReview => 'Rever e colocar';

  @override
  String get builderClearSearch => 'Limpar pesquisa';

  @override
  String get builderSearchCoinsStocks => 'Pesquisar moedas e ações';

  @override
  String get builderNoMarketsNow => 'Não há mercados de momento.';

  @override
  String get builderNoMarketsFound => 'Nenhum mercado encontrado.';

  @override
  String get builderMarketsLoadFailed =>
      'Não foi possível carregar os mercados. Tente mais tarde.';

  @override
  String get builderSelectMarkets => 'Selecionar mercados';

  @override
  String builderContinueSelected(int count) {
    return 'Continuar · $count selecionados';
  }

  @override
  String get builderChooseMarkets =>
      'Escolha mercados para criar a sua carteira.';

  @override
  String get builderReviewPortfolio => 'Rever carteira';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Editar montante, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Comprar $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Remover mercado';

  @override
  String builderFailedCount(int count) {
    return '$count falharam. Veja os detalhes acima.';
  }

  @override
  String get builderAllPlaced => 'Tudo foi colocado.';

  @override
  String builderAddToContinue(String amount) {
    return 'Adicione $amount para continuar.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'A colocar $done de $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done de $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Depositar em $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Colocar $count previsões',
      one: 'Colocar 1 previsão',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Colocar $count ordens',
      one: 'Colocar 1 ordem',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount disponível em $pool';
  }

  @override
  String get importEnterXpub => 'Introduza uma xPub';

  @override
  String get importInvalidXpub => 'Formato de chave pública estendida inválido';

  @override
  String importAlreadyImported(String name) {
    return 'Esta carteira já foi importada como \"$name\"';
  }

  @override
  String get importEnterAddress => 'Introduza um endereço Bitcoin';

  @override
  String get importInvalidAddress => 'Formato de endereço Bitcoin inválido';

  @override
  String get pdfNotTaxShort =>
      'Não é um documento fiscal. Apenas para orientação pessoal.';

  @override
  String pdfPage(String number) {
    return 'Página $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Página $number de $count';
  }

  @override
  String get pdfTotalReceived => 'Total recebido';

  @override
  String get pdfTotalSent => 'Total enviado';

  @override
  String get pdfNetFlow => 'Fluxo líquido';

  @override
  String get pdfOpeningBalance => 'Saldo inicial';

  @override
  String pdfBefore(String date) {
    return 'Antes de $date';
  }

  @override
  String get pdfStartOfHistory => 'Início do histórico';

  @override
  String get pdfClosingBalance => 'Saldo final';

  @override
  String get pdfOpeningPlusNet => 'Saldo inicial mais fluxo líquido';

  @override
  String get pdfFeesPaid => 'Taxas pagas';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Mais $amount em taxas das plataformas';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Resultado realizado em Investir';

  @override
  String get pdfPredictionsNet => 'Resultado líquido das Previsões';

  @override
  String get pdfSellsClaimsMinusBets => 'Vendas e resgates menos previsões';

  @override
  String get pdfPredictionsClaimed => 'Previsões resgatadas';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount colocados em previsões';
  }

  @override
  String get pdfLargestTransaction => 'Maior transação';

  @override
  String get pdfSummary => 'Resumo';

  @override
  String get pdfSummaryDesc =>
      'Totais do período, saldos, taxas e resultados realizados';

  @override
  String get pdfYearlyBreakdown => 'Resumo anual';

  @override
  String get pdfYearlyDesc => 'Totais anuais e trimestrais por categoria';

  @override
  String get pdfPortfolioOverview => 'Visão geral da carteira';

  @override
  String get pdfPortfolioDesc =>
      'Distribuição por carteira e por tipo de transação';

  @override
  String get pdfActivityAnalysis => 'Análise da atividade';

  @override
  String get pdfActivityDesc => 'Padrões de volume e métricas principais';

  @override
  String get pdfActivityLedger => 'Registo de atividade';

  @override
  String get pdfLedgerDesc =>
      'Tabelas por plataforma com cada movimento do período';

  @override
  String get pdfActivityReport => 'Relatório de atividade';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from a $to';
  }

  @override
  String get pdfGenerated => 'Gerado';

  @override
  String get pdfWallets => 'Carteiras';

  @override
  String get pdfTransactions => 'Transações';

  @override
  String get pdfDays => 'Dias';

  @override
  String get pdfBtcPrice => 'Preço do BTC';

  @override
  String get pdfExecutiveSummary => 'Resumo executivo';

  @override
  String get pdfContents => 'Índice';

  @override
  String pdfCoversOne(String venue) {
    return 'Inclui $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Inclui $list e $last.';
  }

  @override
  String get pdfYear => 'Ano';

  @override
  String get pdfReceived => 'Recebido';

  @override
  String get pdfReceivedUsd => 'Recebido (USD)';

  @override
  String get pdfSent => 'Enviado';

  @override
  String get pdfSentUsd => 'Enviado (USD)';

  @override
  String get pdfTxs => 'Transações';

  @override
  String get pdfCategory => 'Categoria';

  @override
  String get pdfValueUsd => 'Valor (USD)';

  @override
  String get pdfShare => 'Percentagem';

  @override
  String get pdfAnnualSummary => 'Resumo anual';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Resumo trimestral ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Resumo por categoria';

  @override
  String get pdfNotTaxTitle => 'Não é um documento fiscal';

  @override
  String get pdfTaxAdvice =>
      'Consulte um profissional fiscal qualificado sobre as obrigações declarativas na sua jurisdição. Os valores apresentados podem não refletir o valor exato em moeda fiduciária no momento de cada transação.';

  @override
  String get pdfNoActivity => 'Sem atividade';

  @override
  String get pdfNet => 'Líquido';

  @override
  String get pdfWallet => 'Carteira';

  @override
  String pdfAsOf(String date) {
    return 'Em $date';
  }

  @override
  String get pdfWalletAllocation => 'Distribuição por carteira';

  @override
  String get pdfTransactionTypes => 'Tipos de transação';

  @override
  String get pdfWalletBreakdown => 'Resumo por carteira';

  @override
  String get pdfType => 'Tipo';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Distribuição';

  @override
  String get pdfWalletTracked => 'Monitorizada';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Apenas consulta';

  @override
  String get pdfWalletStandard => 'Normal';

  @override
  String get pdfKeyMetrics => 'Métricas principais';

  @override
  String get pdfMostActiveWallet => 'Carteira mais ativa';

  @override
  String get pdfMostActiveMonth => 'Mês mais ativo';

  @override
  String get pdfLargestReceive => 'Maior receção';

  @override
  String get pdfLargestSend => 'Maior envio';

  @override
  String get pdfMedianTx => 'Transação mediana';

  @override
  String get pdfActiveMonths => 'Meses ativos';

  @override
  String get pdfActivityByDay => 'Atividade por dia';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from a $to. As conversões e as ordens bancárias mostram os dois ativos; as transferências de liquidação aparecem em separado.';
  }

  @override
  String get pdfLedgerContinued => 'Registo de atividade (continuação)';

  @override
  String get pdfDate => 'Data';

  @override
  String get pdfMarket => 'Mercado';

  @override
  String get pdfDetails => 'Detalhes';

  @override
  String get pdfAmountUsd => 'Montante (USD)';

  @override
  String get pdfAmount => 'Montante';

  @override
  String get pdfRealizedPnl => 'Resultado realizado';

  @override
  String get pdfFiatUsd => 'Fiduciária (USD)';

  @override
  String get pdfFee => 'Taxa';

  @override
  String get pdfStatus => 'Estado';

  @override
  String get pdfNoBalanceData => 'Sem dados de saldo';

  @override
  String get pdfWeekdaysShort => 'Seg,Ter,Qua,Qui,Sex,Sáb,Dom';

  @override
  String get pdfVenueInvesting => 'Investir (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Previsões (Polymarket)';

  @override
  String get pdfOther => 'Outros';

  @override
  String pdfRowSent(String rail) {
    return '$rail enviado';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail recebido';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Compra $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Conversão $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Depósito por resgatar';

  @override
  String get pdfRowBankPurchase => 'Compra por banco';

  @override
  String get pdfRowBankWithdrawal => 'Levantamento para banco';

  @override
  String get pdfRowBitcoinDeposit => 'Depósito de Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Recebido em Previsões';

  @override
  String get pdfRowPredictionsDeposit => 'Depósito em Previsões';

  @override
  String get pdfRowPredictionsWithdrawal => 'Levantamento de Previsões';

  @override
  String get pdfRowPredictionsBuy => 'Compra em Previsões';

  @override
  String get pdfRowPredictionsSell => 'Venda em Previsões';

  @override
  String get pdfRowPredictionsClaim => 'Resgate em Previsões';

  @override
  String get pdfCatExchange => 'Câmbio';

  @override
  String get pdfStatusConfirmed => 'Confirmada';

  @override
  String get pdfStatusPending => 'Pendente';

  @override
  String get pdfStatusUnclaimed => 'Por resgatar';

  @override
  String get pdfStatusCompleted => 'Concluída';

  @override
  String get pdfStatusFilled => 'Executada';

  @override
  String get pdfStatusFailed => 'Falhada';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count execuções',
      one: '1 execução',
    );
    return '$_temp0, $fees em taxas';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimentos',
      one: '1 movimento',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Preço do BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações',
      one: '1 transação',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, líquido $net';
  }

  @override
  String get pdfDisclaimer =>
      'Este relatório destina-se apenas a orientação pessoal. Não é um documento fiscal e pode estar incompleto ou ser impreciso.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Relatório de atividade kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Máx.';

  @override
  String get hlBookPrice => 'Preço';

  @override
  String get hlBookSize => 'Tamanho';

  @override
  String get hl24hHigh => 'Máximo 24h';

  @override
  String get hl24hLow => 'Mínimo 24h';

  @override
  String get hl24hVolume => 'Volume 24h';

  @override
  String hlFundingIn(int minutes) {
    return 'dentro de $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual anualizado)';
  }

  @override
  String get chartIndFundingNote => 'Pagamentos entre longas e curtas';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual anualizado) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Acumulado $value';
  }

  @override
  String get chartFundingEmpty => 'Sem financiamento nestas datas';

  @override
  String get chartFundingError => 'Não foi possível carregar o financiamento';

  @override
  String get hlWideSpreadAck =>
      'Compreendo que este mercado tem um spread muito largo neste momento.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size ao longo de $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Ainda sem posições';

  @override
  String get pdfFooterTagline => 'kute. Carteira Bitcoin sem custódia.';

  @override
  String get psbtShareText => 'Assine esta transação';

  @override
  String get usdSendAddressUnsupported =>
      'Não é possível enviar dólares para este endereço.';

  @override
  String get usdSendConvertedFromDollars =>
      'Convertido a partir dos seus dólares';

  @override
  String get polyPillTrending => 'Em alta';

  @override
  String get polyPillBreaking => 'Última hora';

  @override
  String get polyPillNew => 'Novos';

  @override
  String get polyPillLive => 'Ao vivo';

  @override
  String get polyPillPolitics => 'Política';

  @override
  String get polyPillSports => 'Desporto';

  @override
  String get polyPillCrypto => 'Cripto';

  @override
  String get polyPillEconomy => 'Economia';

  @override
  String get polyPillWorld => 'Mundo';

  @override
  String get polyPillMore => 'Mais';

  @override
  String get polySubAll => 'Todos';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 hora';

  @override
  String get polySub4h => '4 horas';

  @override
  String get polySubDaily => 'Diário';

  @override
  String get polySubWeekly => 'Semanal';

  @override
  String get polySubMonthly => 'Mensal';

  @override
  String get polySubYearly => 'Anual';

  @override
  String get polySubPreMarket => 'Pré-mercado';

  @override
  String get polySubFutures => 'Futuros';

  @override
  String get polySubFinance => 'Finanças';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Geopolítica';

  @override
  String get polyPillTech => 'Tecnologia';

  @override
  String get polyPillCulture => 'Cultura';

  @override
  String get polyPillWeather => 'Meteorologia';

  @override
  String get polyPillMentions => 'Menções';

  @override
  String get polyPillElections => 'Eleições';

  @override
  String get polyPillArt => 'Arte';

  @override
  String get polySubTargets => 'Preços-alvo';

  @override
  String get polySubInstitutions => 'Instituições';

  @override
  String get polySubIndustry => 'Setor';

  @override
  String get polySubProtocolMetrics => 'Métricas de protocolo';

  @override
  String get polySubStocks => 'Ações';

  @override
  String get polySubEarnings => 'Resultados';

  @override
  String get polySubIndices => 'Índices';

  @override
  String get polySubCommodities => 'Matérias-primas';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Empresas privadas';

  @override
  String get polySubAcquisitions => 'Aquisições';

  @override
  String get polySubIpos => 'IPOs';

  @override
  String get polySubFedRates => 'Taxas da Fed';

  @override
  String get polySubPredictionMarkets => 'Mercados de previsões';

  @override
  String get polySubTreasuries => 'Obrigações do Tesouro';

  @override
  String get polySubKpis => 'KPIs';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Precipitação';

  @override
  String get polySubDrought => 'Seca';

  @override
  String get polySubGlobal => 'Global';

  @override
  String get polySubTornadoes => 'Tornados';

  @override
  String get polySubHurricanes => 'Furacões';

  @override
  String get polySubEarthquakes => 'Sismos';

  @override
  String get polySubVolcanoes => 'Vulcões';

  @override
  String get polySubPandemics => 'Pandemias';

  @override
  String get polySportSoccer => 'Futebol';

  @override
  String get polySportTennis => 'Ténis';

  @override
  String get polySportCricket => 'Críquete';

  @override
  String get polySportBasketball => 'Basquetebol';

  @override
  String get polySportBaseball => 'Basebol';

  @override
  String get polySportFootball => 'Futebol americano';

  @override
  String get polySportHockey => 'Hóquei';

  @override
  String get polySportRugby => 'Râguebi';

  @override
  String get polySportTableTennis => 'Ténis de mesa';

  @override
  String get polySportDarts => 'Dardos';

  @override
  String get polySportVolleyball => 'Voleibol';

  @override
  String get polySportHandball => 'Andebol';

  @override
  String get polySportGolf => 'Golfe';

  @override
  String get polySportCombat => 'Combate';

  @override
  String get polySportMotorsports => 'Desportos motorizados';

  @override
  String get polySportCycling => 'Ciclismo';

  @override
  String get polySportChess => 'Xadrez';

  @override
  String get polyDayTomorrow => 'Amanhã';

  @override
  String get polyMoreTitle => 'Todas as categorias';

  @override
  String get polyStatsTitle => 'Estatísticas';

  @override
  String get polyStatEnds => 'Termina';

  @override
  String get polyStatEnded => 'Terminou';

  @override
  String get polyRulesAndResolution => 'Regras e resolução';

  @override
  String polyCardMoveToday(String move) {
    return '$move hoje';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count mais';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count mercados';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol';
  }

  @override
  String get polyCountSoFar => 'Contagem até agora';

  @override
  String get polyCountNow => 'Agora';

  @override
  String get polyMapRepublican => 'Republicano';

  @override
  String get polyMapDemocratic => 'Democrata';

  @override
  String get polyMapIndependent => 'Independente';

  @override
  String get polyMapNotRepublican => 'Não republicano';

  @override
  String get polyMapNotDemocratic => 'Não democrata';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republicanos à frente em $count de $total estados';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Democratas à frente em $count de $total estados';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Sim à frente em $count de $total estados';
  }

  @override
  String get polyMapNoMarket => 'Sem mercado aberto';

  @override
  String get polyMapChanceOfYes => 'Probabilidade de Sim';

  @override
  String get polyMapTapToBuild => 'Toque nos estados para construir o seu mapa';

  @override
  String get polyMapMostLikely => 'Mapa mais provável';

  @override
  String get polyMapYourMap => 'O seu mapa';

  @override
  String get polyMapNoSuchMap => 'Não há mercado para este mapa';

  @override
  String get polyMapBackToMostLikely => 'Voltar ao mapa mais provável';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side no seu mapa';
  }

  @override
  String get polyPillWatchlist => 'A seguir';

  @override
  String get polyWatchlistAdd => 'Adicionar à lista a seguir';

  @override
  String get polyWatchlistRemove => 'Remover da lista a seguir';

  @override
  String get hlWatchlistCreate => 'Criar lista a seguir';

  @override
  String get hlWatchlistCreateHint =>
      'Escolha os mercados que acompanha. Investir abre neles.';

  @override
  String get livestreamInMiniPlayer => 'A tocar no minileitor';

  @override
  String polyLivePossession(String team) {
    return '$team tem a bola';
  }

  @override
  String get polyMomentumTitle => 'Dinâmica do jogo';

  @override
  String polyPressureLabel(String team) {
    return 'Pressão: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Lido apenas nos preços do mercado: probabilidade de vitória subiu $points pontos em $minutes min sem alteração no resultado.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Lido apenas nos preços do mercado: probabilidade de vitória subiu $points pontos em $minutes min sem alteração no resultado, e o preço do Over também está a subir.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Mapas anteriores $score';
  }

  @override
  String get polyGameMoneyline => 'Vencedor';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'Mais mercados';

  @override
  String get polyGroupHalves => 'Partes';

  @override
  String get polyGroupQuarters => 'Quartos';

  @override
  String get polySubStreams => 'Transmissões';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Durante o jogo, as ordens esperam ${seconds}s antes de chegar ao livro de ordens.';
  }

  @override
  String get polyMarkerGoal => 'Golo';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Resultado';

  @override
  String get polyMarkerCorrection => 'Resultado corrigido';

  @override
  String get polyMarkerFinal => 'Final';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Final · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Hoje $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Amanhã $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Termina hoje às $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Termina amanhã às $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Começa dentro de $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Intervalo';

  @override
  String get polyMarkerSecondHalf => '2.ª parte';

  @override
  String get polyMarkerFullTime => 'Fim do jogo';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Mapa $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Mapa $number ganho';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number para $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (hora aproximada)';
  }

  @override
  String get livestreamMiniPlayer => 'Minileitor';

  @override
  String livestreamOnHost(String host) {
    return 'Em direto no $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'A transmitir: $title';
  }

  @override
  String get hlPillTrending => 'Em alta';

  @override
  String get hlKindAll => 'Todos';

  @override
  String get comboCombineTitle => 'Combinar numa só previsão';

  @override
  String get comboCombineSubtitle =>
      'Um só valor. Todas as seleções têm de ganhar, para um prémio maior.';

  @override
  String get comboStake => 'Valor';

  @override
  String get comboGettingPrice => 'A obter um preço';

  @override
  String get comboPaysIfAllWin => 'Paga se todas ganharem';

  @override
  String get comboMultiplier => 'Multiplicador';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Preço válido por ${seconds}s';
  }

  @override
  String get comboRefreshingPrice => 'A atualizar o preço';

  @override
  String get comboGetNewPrice => 'Obter novo preço';

  @override
  String get comboNoPrice =>
      'Sem preço para esta combinação agora. Experimenta outro valor ou outras seleções.';

  @override
  String get comboPriceFailed =>
      'Não foi possível obter um preço. Tenta de novo.';

  @override
  String get comboTooManyPrices =>
      'Pediste demasiados preços. Espera um minuto e tenta de novo.';

  @override
  String get comboPlace => 'Fazer combinação';

  @override
  String get comboPlaced => 'Combinação feita';

  @override
  String comboPlacedBody(String amount) {
    return 'Paga $amount se todas ganharem.';
  }

  @override
  String get comboSettling =>
      'A tua combinação está a ser liquidada. Vamos continuar a verificar.';

  @override
  String get comboDeclined =>
      'O preço foi retirado antes de a combinação ser feita. Nada foi gasto.';

  @override
  String get comboPriceChanged =>
      'O preço mudou. Vê o novo preço e confirma de novo.';

  @override
  String get comboStillSettling =>
      'Uma combinação anterior ainda está a ser liquidada. Tenta daqui a pouco.';

  @override
  String comboLegsLabel(int count) {
    return 'Combinação · $count seleções';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Confirma a tua combinação de $count seleções';
  }

  @override
  String get stepUpReasonComboClose => 'Confirma o fecho da tua combinação';

  @override
  String get combosTitle => 'Combinações';

  @override
  String get comboPotentialPayout => 'Prémio possível';

  @override
  String get comboEstimatedValue => 'Valor estimado';

  @override
  String get comboEstimateNote =>
      'Estimativa a partir dos preços das seleções. O preço exato aparece quando fechas.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled de $total seleções decididas';
  }

  @override
  String get comboLegWon => 'Ganhou';

  @override
  String get comboLegLost => 'Perdeu';

  @override
  String get comboLegOpen => 'Em aberto';

  @override
  String get comboLegVoid => 'Anulada';

  @override
  String get comboLegs => 'Seleções';

  @override
  String get comboChartEstimate => 'Valor estimado ao longo do tempo';

  @override
  String get comboChartUnavailable =>
      'Ainda não há gráfico para esta combinação';

  @override
  String get comboClose => 'Fechar combinação';

  @override
  String comboCloseFor(String amount) {
    return 'Recebes $amount';
  }

  @override
  String get comboCloseExact => 'Valor exato depois das taxas';

  @override
  String comboClosed(String amount) {
    return 'Combinação fechada por $amount';
  }

  @override
  String get comboNoBuyers =>
      'Ninguém está a comprar esta combinação agora. Tenta mais tarde.';

  @override
  String comboClaim(String amount) {
    return 'Receber $amount';
  }

  @override
  String get comboLost => 'Esta combinação perdeu';

  @override
  String get hlOrdersEndedTitle => 'Encerradas pela Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Cancelada: não havia margem suficiente para a manter aberta.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Cancelada: só podia reduzir uma posição que já não existe.';

  @override
  String get hlOrderEndedSibling =>
      'Cancelada: o take-profit ou stop-loss associado foi executado.';

  @override
  String get hlOrderEndedOiCap =>
      'Cancelada: este mercado atingiu o limite de posições abertas.';

  @override
  String get hlOrderEndedDelisted => 'Cancelada: este mercado foi retirado.';

  @override
  String get hlOrderEndedLiquidated => 'Cancelada: a posição foi liquidada.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Cancelada: iria negociar contra outra ordem sua.';

  @override
  String get hlOrderEndedScheduled => 'Cancelada por um cancelamento agendado.';

  @override
  String get hlOrderEndedTriggered =>
      'Acionada: o preço foi atingido e a ordem foi enviada.';

  @override
  String get hlOrderEndedRejected => 'Rejeitada pela Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Encerrada pela Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Ordem de $coin executada';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit de $coin acionado';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss de $coin acionado';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Ordem condicional de $coin enviada';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'A sua posição em $coin foi liquidada';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin está a $distance do preço de liquidação ($price). Adicione margem ou reduza a posição.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'O funding de $coin está alto: a sua posição paga cerca de $amount por dia.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Ordem de $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Próximo funding em $time: paga cerca de $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Próximo funding em $time: recebe cerca de $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin está a $distance do seu preço de take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin está a $distance do seu preço de stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Pressão de compra/venda';

  @override
  String get hlLayerPressureNote =>
      'Parte comprada e vendida nos últimos 5 minutos';

  @override
  String get hlLayerBigTrades => 'Negócios grandes';

  @override
  String get hlLayerBigTradesNote =>
      'Negócios invulgarmente grandes desde que abriu o gráfico';

  @override
  String get hlLayerOi => 'Sinal de interesse aberto';

  @override
  String get hlLayerOiNote =>
      'Aparece após 10 minutos no gráfico, quando muda de forma acentuada';

  @override
  String get hlLayerCrowd => 'Níveis das Previsões';

  @override
  String get hlLayerCrowdNote =>
      'Probabilidade de chegar a um preço, das Previsões';

  @override
  String get hlLayerMacro => 'Datas da Fed e da inflação';

  @override
  String get hlLayerMacroNote =>
      'Próxima decisão da Fed e relatório de inflação dos EUA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent até $date';
  }

  @override
  String get hlChartFedDecision => 'Decisão da Fed';

  @override
  String get hlChartUsInflation => 'Inflação EUA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Interesse aberto a subir: $percent em $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Interesse aberto a descer: $percent em $minutes min';
  }

  @override
  String get hlMarginAdd => 'Adicionar margem';

  @override
  String get hlMarginRemove => 'Retirar margem';

  @override
  String get hlMarginAddExplain =>
      'Mais margem afasta o preço de liquidação. Sai do seu saldo disponível.';

  @override
  String get hlMarginRemoveExplain =>
      'Menos margem aproxima o preço de liquidação. Volta para o seu saldo disponível.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Disponível: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Pode retirar: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Alavancagem depois';

  @override
  String get hlMarginTooMuch => 'É mais do que pode mover.';

  @override
  String get hlMarginAdded => 'Margem adicionada';

  @override
  String get hlMarginRemoved => 'Margem retirada';

  @override
  String hlMarginStepUp(String coin) {
    return 'Alterar a margem em $coin';
  }

  @override
  String get hlPositionMoney => 'O seu dinheiro na posição';

  @override
  String get hlIfYouCloseNow => 'Se fechar agora';

  @override
  String get hlMargin => 'Margem';

  @override
  String get hlPositionSizeExplain =>
      'A dimensão da posição é o valor que a alavancagem controla, não o seu dinheiro. Ao fechar, recebe de volta a margem mais o lucro ou a perda.';

  @override
  String get hlLiquidation => 'Liquidação';

  @override
  String hlLiqAway(String percent) {
    return 'a $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Sem preço de liquidação';

  @override
  String get hlMarginModeAdd => 'Adicionar';

  @override
  String get hlMarginModeRemove => 'Retirar';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Adicionar margem a $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Retirar margem de $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Adiciona $amount do seu saldo de Investimentos a esta posição.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Retira $amount desta posição de volta para o seu saldo de Investimentos.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'O preço de liquidação passa de $from para $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'O seu saldo de Investimentos passa de $from para $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Isto também altera a alavancagem e o modo de margem da sua posição aberta em $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin atingiu o limite de posições abertas. Ordens que aumentam uma posição podem ser rejeitadas; reduzir ou fechar continua a funcionar.';
  }

  @override
  String get hlRejectTick =>
      'O preço não respeita os intervalos de preço deste mercado. Experimente um preço mais redondo.';

  @override
  String get hlRejectMinNotional => 'As ordens têm de valer pelo menos 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Esta ordem só pode reduzir a sua posição e iria aumentá-la. A posição pode já estar fechada.';

  @override
  String get hlRejectPostOnly =>
      'Uma ordem só de criação não pode negociar de imediato. Afaste o preço do mercado.';

  @override
  String get hlRejectNoLiquidity =>
      'Não havia contraparte a esse preço. Tente novamente ou permita mais derrapagem.';

  @override
  String get hlRejectTpsl =>
      'O preço de take-profit ou stop-loss está do lado errado do preço atual.';

  @override
  String get hlRejectOiCap =>
      'Este mercado atingiu o limite de posições abertas, por isso aumentar uma posição está em pausa. Ainda pode reduzir ou fechar.';

  @override
  String get hlRejectOracle =>
      'Esse preço está demasiado longe do preço de mercado.';

  @override
  String amountMinimumInline(String amount) {
    return 'Mínimo $amount';
  }

  @override
  String get salSource => 'Fonte';

  @override
  String get portfolioStatVolume => 'Volume negociado';

  @override
  String get portfolioStatTrades => 'Negociações';

  @override
  String get investingDeposit => 'Depósito para Investir';

  @override
  String get predictionsDeposit => 'Depósito em Previsões';

  @override
  String get walletActionsTitle => 'Centro financeiro';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent do total';
  }

  @override
  String get shareHeaderLabel => 'Enviar a um amigo';

  @override
  String get bragPositionAction => 'Gabe-se desta posição';

  @override
  String get bragPositionActionSub => 'Um cartão com o seu resultado';

  @override
  String get bragPortfolioAction => 'Gabe-se do seu portefólio';

  @override
  String get bragBarLabel => 'Partilhar e gabar-se';

  @override
  String get bragPortfolioBarLabel => 'Partilhar portefólio';

  @override
  String get bragPnlBarLabel => 'Partilhar lucros';

  @override
  String get bragMyPnl => 'Os meus lucros';

  @override
  String bragShareText(String title, String link) {
    return '$title no Kute $link';
  }

  @override
  String get bragMyPortfolio => 'O meu portefólio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count mais',
      one: '+$count mais',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Código';

  @override
  String get bragSinceYouBought => 'Desde a compra';

  @override
  String get bragAboutIt => 'Gabe-se disso';

  @override
  String get positionShareCardSub =>
      'Enviar o mercado ou mostrar o seu resultado';

  @override
  String get recoverYourAccountTitle => 'Recuperar a sua conta';

  @override
  String get barNeedAmount => 'Indicar um valor';

  @override
  String get barNeedLowerAmount => 'Baixar o valor';

  @override
  String get barNeedRaiseAmount => 'Aumentar o valor';

  @override
  String get barNeedRecipient => 'Indicar o destinatário';

  @override
  String get barNeedNetwork => 'Escolher uma rede';

  @override
  String get barNeedCoin => 'Escolher uma moeda';

  @override
  String get barNeedAddress => 'Colar um endereço';

  @override
  String get barNeedValidAddress => 'Verificar o endereço';

  @override
  String get barNeedTick => 'Marcar a caixa para continuar';

  @override
  String get barNeedPin => 'Introduzir o PIN de 6 dígitos';

  @override
  String get barNeedPinAgain => 'Introduzir o PIN de novo';

  @override
  String get barNeedPinCreate => 'Criar';

  @override
  String get barNeedName => 'Introduzir um nome';

  @override
  String get barNeedCode => 'Introduzir um código';

  @override
  String get barNeedPhrase => 'Introduzir as 12 palavras';

  @override
  String get passkeyChoiceHaveWallet => 'Já tenho uma carteira';

  @override
  String get startLogIn => 'Iniciar sessão';

  @override
  String get logInChoiceDescription => 'Escolha como abre a sua carteira.';

  @override
  String get logInWithWords => 'Usar as suas 12 palavras';

  @override
  String get barNeedPublicKey => 'Colar uma chave pública';

  @override
  String get barNeedNote => 'Escrever uma nota';

  @override
  String get barNeedFee => 'Escolher uma taxa';

  @override
  String get barNeedPrice => 'A obter um preço…';

  @override
  String get barNeedOption => 'Escolher uma opção';

  @override
  String get barNeedWallet => 'Escolher uma carteira';

  @override
  String get barNeedCheckAmount => 'Verificar o valor';

  @override
  String get barNeedWait => 'Um momento…';

  @override
  String get searchPredictionsOrManageAi =>
      'Pesquisar previsões ou gerir com IA';

  @override
  String get searchInvestmentsOrManageAi =>
      'Pesquisar investimentos ou gerir com IA';

  @override
  String get searchOrManageAi => 'Pesquisar ou gerir com IA';

  @override
  String get connectOwnAiTitle => 'Ligue a sua própria IA';

  @override
  String get connectOwnAiSubtitle =>
      'Deixe o Claude, o ChatGPT ou o Grok gerir a sua carteira';

  @override
  String get financialHubAndSettings => 'Centro financeiro e definições';

  @override
  String get portfolioStatsActive => 'Ativas';

  @override
  String get portfolioStatsHistoric => 'Histórico';

  @override
  String get portfolioStatAtStake => 'Montante em jogo';

  @override
  String get portfolioProfitLoss => 'Lucros';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumentar o long · $amount',
        'other': 'Aumentar o short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reduzir o long · $amount',
        'other': 'Reduzir o short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Fechar o long',
        'other': 'Fechar o short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Mudar para long · $amount',
        'other': 'Mudar para short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Tem um long de $size $coin — isto aumenta-o',
        'other': 'Tem um short de $size $coin — isto aumenta-o',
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
            'Tem um long de $size $coin — isto reduz-o para $remaining $coin',
        'other':
            'Tem um short de $size $coin — isto reduz-o para $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Tem um long de $size $coin — isto fecha-o',
        'other': 'Tem um short de $size $coin — isto fecha-o',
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
            'Tem um long de $size $coin — isto fecha-o e abre um short de $remainder $coin',
        'other':
            'Tem um short de $size $coin — isto fecha-o e abre um long de $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long aumentado',
        'other': 'Short aumentado',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long reduzido · $size $coin',
        'other': 'Short reduzido · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long fechado',
        'other': 'Short fechado',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Mudou para long · $size $coin',
        'other': 'Mudou para short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Total em investimentos';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount a caminho de $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount a regressar de $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount indisponível até o equilíbrio terminar';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'A chegar $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Adicionar $amount a Dólares';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side o mínimo em $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Colocar o mínimo em $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount em $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Adicionar $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Faltam $amount para o mínimo';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumenta o teu Long',
        'other': 'Aumenta o teu Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · paga $amount se ganhares';
  }

  @override
  String get slipMoveFee => 'Taxa de transferência';

  @override
  String get slipMoveFromDollars => 'Mover de Dólares';

  @override
  String get slipMoveFromBitcoin => 'Mover de Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Mover de Investir';

  @override
  String get slipMoveFromPredictions => 'Mover de Previsões';

  @override
  String get addMoneyToInvestments => 'Adicionar dinheiro a Dólares';

  @override
  String get depositFromSpendingWallet => 'A sua carteira de despesas';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'A sua carteira de despesas · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Obtenha um endereço para enviar dólares';

  @override
  String get portfolioStatOpenPnl => 'Lucros em aberto';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Enviar $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Mover $amount para $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered entregues · $remaining em falta';
  }

  @override
  String get activityPartlyDone => 'Concluído em parte';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount continua em $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Os seus $amount estão em $balance. Toque para os mover para Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Os seus $amount estão em $balance. O envio não foi feito';
  }

  @override
  String get usdReceiveDepositNow => 'Depositar agora';

  @override
  String get usdReceiveFromYourWallet => 'Da sua carteira';

  @override
  String get usdReceiveFromAnotherWallet => 'De outra carteira ou exchange';

  @override
  String get receiveAnotherCrypto => 'Outra cripto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins e outras';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first e $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Para a sua carteira';

  @override
  String get usdWithdrawToAnotherWallet => 'Para outra carteira ou exchange';

  @override
  String get usdWithdrawNow => 'Levantar agora';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'A adicionar $amount a Dólares';
  }

  @override
  String get slipStepPreparingPrediction => 'A preparar a sua previsão';

  @override
  String get slipStepPreparingOrder => 'A preparar a sua ordem';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'A colocar $amount em $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'A abrir $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Está a demorar mais do que o esperado. Aguarde só mais um pouco, está quase.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Os seus $amount estão em Dólares. Toque para colocar.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'A adição a Dólares não foi concluída. A sua bitcoin está a voltar.';

  @override
  String get slipFundingPriceMoved => 'O preço mudou depressa demais.';

  @override
  String get slipFundingRoundClosed =>
      'Esta ronda fechou antes de o seu dinheiro chegar.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'O preço mudou para $price enquanto o seu dinheiro estava a ser movido.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Esta ronda terminou enquanto o seu dinheiro estava a ser movido. Os seus $amount estão nas Previsões.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Os seus $amount estão nas Previsões. Toque para tentar de novo.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Os seus $amount estão em Investir. Toque para tentar de novo.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'A adicionar $amount de margem a $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Os seus $amount estão em Dólares. Toque para adicionar margem.';
  }

  @override
  String get positionProtectIt => 'Protegê-la';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Se $market descer para $price, esta posição fecha e perde $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Se $market subir para $price, esta posição fecha e perde $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Se $outcome perder, perde $cost; se ganhar, recebe $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'A mover $amount de $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount movidos de $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'A mover $amount de $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount movidos de $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount de $source não foram movidos';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Rota de $source ocupada, a seguir por $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source segue por $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Rota de $source indisponível, a seguir por $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Valor demasiado baixo para ir direto de $source, a seguir por $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Os seus $amount estão em $balance. A ordem não foi feita';
  }

  @override
  String get moneyStepConverting => 'A converter para pUSD';

  @override
  String get moneyStepConverted => 'Convertido para pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A aguardar que chegue tudo',
      two: 'A aguardar que cheguem ambos',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chegou tudo',
      two: 'Chegaram ambos',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'A mover $amount1 de $source1 e $amount2 de $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'A mover $amount de $count saldos';
  }

  @override
  String get moneyStepApproving => 'A aprovar o gasto';

  @override
  String get moneyStepApproved => 'Gasto aprovado';

  @override
  String get moneyStepConfirming => 'A confirmar o saldo';

  @override
  String get moneyStepConfirmed => 'Saldo confirmado';

  @override
  String get moneyStepCrediting => 'A creditar no saldo de trading';

  @override
  String get moneyStepCredited => 'Creditado no saldo de trading';

  @override
  String moneyStepBuying(String amount) {
    return 'A mover $amount para Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount movidos para Bitcoin';
  }

  @override
  String get moneyStepArriving => 'A chegar ao Bitcoin';

  @override
  String get moneyStepArrived => 'Chegou ao Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'A enviar $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Enviados $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Em $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count de $total chegaram';
  }

  @override
  String get moneyJourneyPlaced => 'Colocado!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Reembolsado para o seu endereço $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Para o mover, use uma carteira como a MetaMask com a mesma frase de recuperação.';

  @override
  String get cctpRefundContactSupport => 'Para o mover, contacte o suporte.';

  @override
  String get portfolioSectionPnlCharts => 'Lucros';

  @override
  String get portfolioSectionBalances => 'Posições';

  @override
  String balanceChangePastWeek(String change) {
    return '$change na última semana';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change no último mês';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change nos últimos 3 meses';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change no último ano';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change no total';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change desde $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Sem alterações na última semana';

  @override
  String get balanceNoChangePastMonth => 'Sem alterações no último mês';

  @override
  String get balanceNoChangePast3Months => 'Sem alterações nos últimos 3 meses';

  @override
  String get balanceNoChangePastYear => 'Sem alterações no último ano';

  @override
  String balanceNoChangeSince(String date) {
    return 'Sem alterações desde $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Sem alterações, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'O seu saldo ao longo do tempo aparece aqui quando tiver bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'O seu saldo ao longo do tempo aparece aqui quando tiver dólares';

  @override
  String get chartPeriodPastDay => 'Último dia';

  @override
  String get chartPeriodPastWeek => 'Última semana';

  @override
  String get chartPeriodPastMonth => 'Último mês';

  @override
  String get chartPeriodPast3Months => 'Últimos 3 meses';

  @override
  String get chartPeriodPastYear => 'Último ano';

  @override
  String get chartPeriodAllTime => 'Desde o início';

  @override
  String get chartNoChange => 'Sem alteração';

  @override
  String get pnlChartNoHistory =>
      'Os seus lucros aparecem após a sua primeira posição.';

  @override
  String get balanceChartNoHistory =>
      'O histórico do saldo começa com a sua primeira transação.';

  @override
  String get pnlChartEmpty =>
      'Os seus lucros aparecem aqui quando negociar ou fizer previsões';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posições',
      one: '1 posição',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Disponível para investir';

  @override
  String get portfolioNoOpenPositions => 'Sem posições abertas';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares unidades · méd. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'entrada $price';
  }

  @override
  String get activityOnItsWay => 'A caminho';

  @override
  String get investingTradfi => 'Tradicional';

  @override
  String get purchaseShort => 'Comprar';

  @override
  String get categoryGroupDiscover => 'Descobrir';

  @override
  String get categoryGroupMarkets => 'Mercados';

  @override
  String get categoryGroupTopics => 'Temas';

  @override
  String get categoryGroupTrendingNow => 'Em tendência agora';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mercados',
      one: '$count mercado',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Mais ativos';

  @override
  String get categoryStatToday => 'hoje';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol hoje';
  }

  @override
  String categoryAllOf(String group) {
    return 'Tudo em $group';
  }

  @override
  String get searchHomeMovingNow => 'Em movimento';

  @override
  String get searchHomeTrendingPredictions => 'Previsões em alta';

  @override
  String get barPickMarketGroup => 'Escolher um grupo de mercados';

  @override
  String get barPickMarketGroupSub => 'ou pedir ao Sal para encontrar um';

  @override
  String get barShareWithFriends => 'Enviar a um amigo';

  @override
  String get barShareMarketSub => 'Enviar o mercado ou uma previsão';

  @override
  String get barSharePositionSub => 'Enviar o mercado ou a sua posição';

  @override
  String get shareTheMarket => 'Enviar o mercado';

  @override
  String get shareTheMarketSub => 'Recebem um link para o ver';

  @override
  String get shareThisPosition => 'Enviar esta posição';

  @override
  String get shareThisPositionSub => 'O mercado e como lhe está a correr';

  @override
  String get sendThisPrediction => 'Enviar esta previsão';

  @override
  String get sendThisInvestment => 'Enviar este investimento';

  @override
  String get sendThisPickSub => 'Recebem a sua escolha, pronta a registar';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome em $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investido';

  @override
  String get portfolioAvailableLabel => 'Disponível';

  @override
  String get balanceNoHistoryTitle => 'Ainda sem histórico de saldo';

  @override
  String get balanceNoHistorySub => 'Começa com a sua primeira transação.';

  @override
  String balanceGoalLevel(int level) {
    return 'Nível $level';
  }

  @override
  String get balanceLevelName0 => 'Soneca Kute';

  @override
  String get balanceLevelName1 => 'Moeda Kute';

  @override
  String get balanceLevelName2 => 'Pilha Kute';

  @override
  String get balanceLevelName3 => 'Pódio Kute';

  @override
  String get balanceLevelName4 => 'Pasta Kute';

  @override
  String get balanceLevelName5 => 'Cofre Kute';

  @override
  String get balanceLevelName6 => 'Torre Kute';

  @override
  String get balanceLevelName7 => 'Barras Kute';

  @override
  String get balanceLevelName8 => 'Monte Kute';

  @override
  String get balanceLevelName9 => 'Coroa Kute';

  @override
  String get balanceLevelName10 => 'Lenda Kute';

  @override
  String get balanceLevelName11 => 'Fora dos gráficos Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% até $goal';
  }

  @override
  String get balanceGoalsHeading => 'Metas';

  @override
  String get balanceGoalsTab => 'Metas';

  @override
  String get balanceLadderTitle => 'Níveis';

  @override
  String balanceLadderFrom(String amount) {
    return 'A partir de $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Abaixo de $amount';
  }

  @override
  String get balanceGoalNext => 'Próxima meta';

  @override
  String balanceGoalToGo(String amount) {
    return 'Faltam $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Próximo: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Mover $amount para Dólares';
  }

  @override
  String get balanceGoalMovePlain => 'Mover para Dólares';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Ultrapassou $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin e dólares juntos. O Sal finge que não é nada.';

  @override
  String get pnlNoHistoryTitle => 'Ainda sem lucros';

  @override
  String get pnlByVenue => 'Por plataforma';

  @override
  String get portfolioPnlAllVenues => 'Tudo';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posições fora do gráfico (sem histórico)',
      one: '1 posição fora do gráfico (sem histórico)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'A subir $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'A descer $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Está a ganhar $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Está a perder $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'De posições fechadas';

  @override
  String get portfolioPnlOnOpen => 'Em posições abertas';

  @override
  String get portfolioPnlByProduct => 'Por produto';

  @override
  String get portfolioClosedPositions => 'Posições fechadas';

  @override
  String get portfolioBrowseInvesting => 'Explorar investimentos';

  @override
  String get dollarsStartInvesting => 'Começar a investir';

  @override
  String get activityFilterTrades => 'Negociações';

  @override
  String get activityFilterPayouts => 'Pagamentos';

  @override
  String get activityFilterTransfers => 'Transferências';

  @override
  String activityRowClosedLong(String coin) {
    return 'Fechou $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Fechou $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizado desde sempre';

  @override
  String get pnlStatUnrealisedAllTime => 'Não realizado desde sempre';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investido em $venue';
  }

  @override
  String get pnlStatWinRate => 'Taxa de acerto';

  @override
  String get portfolioAllTime => 'Desde o início';

  @override
  String get barWhatIsThis => 'O que é isto?';

  @override
  String get barReceiveExplainSub => 'O Sal explica como funciona receber';

  @override
  String get barReceiveQuestion =>
      'Explica-me este ecrã de receber: o QR, o endereço Lightning, Unificado vs Apenas Bitcoin vs Apenas Lightning, e o que significa «Também aceita»';

  @override
  String get barScannerLabel => 'O que posso digitalizar?';

  @override
  String get barScannerQuestion =>
      'O que posso digitalizar com o leitor da Kute: endereços, faturas, códigos QR, e o que acontece depois de digitalizar?';

  @override
  String get barBackupLabel => 'Porquê fazer cópia?';

  @override
  String get barBackupQuestion =>
      'Porque devo fazer uma cópia de segurança da minha carteira, o que é a frase de recuperação e como a mantenho segura?';

  @override
  String get barReceiptLabel => 'O que aconteceu aqui?';

  @override
  String get barReceiptQuestion =>
      'Explica-me este recibo de transação: o que foi movido, as taxas, o estado e o que significa cada linha';

  @override
  String get barAskSalSub => 'Perguntar ao Sal sobre este ecrã';

  @override
  String get barMoveMoney => 'Mover dinheiro';

  @override
  String get barMoveMoneySub => 'perguntar ao Sal para onde deve ir';

  @override
  String get barAskWhatNext => 'Perguntar ao Sal o que acontece a seguir';

  @override
  String get barAskAboutKute => 'Perguntar ao Sal sobre a Kute';

  @override
  String get searchHomeRecent => 'Recentes';

  @override
  String get searchHomeClear => 'Limpar';

  @override
  String get searchScopeTitle => 'Pesquisar em';

  @override
  String get searchShowMore => 'Mostrar mais';

  @override
  String get shareSendToAnyone => 'Enviar a qualquer pessoa';

  @override
  String get shareSendToAnyoneSubtitle => 'Um link para resgatar com a Kute';

  @override
  String get shareWhoIsItFor => 'Para quem é?';

  @override
  String get shareFirstNameHint => 'Nome próprio (opcional)';

  @override
  String get shareCreateLink => 'Criar link';

  @override
  String get shareCreatingLink => 'A criar link';

  @override
  String get shareCreateFailed =>
      'Não foi possível criar o link. Tente novamente.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount em Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, enviei-te $amount com a Kute. Resgata aqui: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Enviei-te $amount com a Kute. Resgata aqui: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, enviei-te uma previsão na Kute: $outcome em $title, $amount. Resgata-a: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Enviei-te uma previsão na Kute: $outcome em $title, $amount. Resgata-a: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, enviei-te um investimento na Kute: $outcome em $title, $amount. Resgata-o: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Enviei-te um investimento na Kute: $outcome em $title, $amount. Resgata-o: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link enviado · à espera que $name resgate';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Link enviado · à espera de resgate';

  @override
  String get shareLinkClaimedReady => 'Resgatado · pronto a enviar';

  @override
  String get shareLinkPaid => 'Enviado';

  @override
  String get shareLinkCancelled => 'Cancelado';

  @override
  String get shareLinkExpired => 'Expirado';

  @override
  String get shareLinkCancel => 'Cancelar link';

  @override
  String get shareLinkCancelFailed =>
      'Não foi possível cancelar o link. Tente novamente.';

  @override
  String get shareLinkShareAgain => 'Partilhar novamente';

  @override
  String get sharePendingLinksTitle => 'Links que enviou';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name resgatou os seus $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Os seus $amount foram resgatados';
  }

  @override
  String get shareClaimedPromptBody =>
      'Envie agora para concluir. Só sai da sua carteira quando confirmar.';

  @override
  String get shareSendNow => 'Enviar agora';

  @override
  String get shareLater => 'Mais tarde';

  @override
  String get storageWarningBackupTitle => 'Anote as suas 12 palavras';

  @override
  String get storageWarningBackupBody =>
      'Esta carteira está neste navegador. O navegador pode apagar os dados de um site se não o abrir durante 7 dias. As suas 12 palavras são a única forma de a recuperar.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Adicione a Kute ao ecrã principal';

  @override
  String get storageWarningHomeScreenBody =>
      'No ecrã principal, a Kute guarda os seus dados mesmo que não a abra durante algum tempo. Abra o menu Partilhar e escolha Adicionar ao ecrã principal. Aí a Kute começa vazia: toque em Iniciar sessão e introduza as suas 12 palavras.';

  @override
  String get storageWarningDockTitle => 'Adicione a Kute à Dock';

  @override
  String get storageWarningDockBody =>
      'No Safari, escolha Ficheiro e depois Adicionar à Dock. A Kute passa a abrir a partir da Dock como uma app própria, separada do Safari. Começa vazia: escolha Iniciar sessão e introduza as suas 12 palavras.';

  @override
  String get shareSendFailed =>
      'Não foi possível enviar. A Kute volta a perguntar da próxima vez que abrir.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender enviou-lhe $amount';
  }

  @override
  String get claimSomeone => 'Alguém';

  @override
  String claimMarketLine(String market) {
    return 'para uma previsão em $market';
  }

  @override
  String get claimButton => 'Resgatar';

  @override
  String get claimClaiming => 'A resgatar';

  @override
  String get claimOnItsWay => 'A caminho';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Chega quando $sender abrir a Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender enviou-lhe uma previsão';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender enviou-lhe um investimento';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'À espera que $sender envie';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount já está nos seus Dólares';
  }

  @override
  String get claimPlacePrediction => 'Registar a previsão';

  @override
  String get claimPlaceInvestment => 'Registar o investimento';

  @override
  String get claimOpenMarket => 'Abrir o mercado';

  @override
  String get claimAlreadyClaimed => 'Este link já foi resgatado.';

  @override
  String get claimExpired => 'Este link expirou.';

  @override
  String get claimUnavailable => 'Este link não está disponível.';

  @override
  String get claimFailed => 'Não foi possível resgatar. Tente novamente.';

  @override
  String get claimNeedsWallet =>
      'A sua carteira ainda está a ser preparada. Tente novamente dentro de momentos.';

  @override
  String get shareMarketShareLink => 'Enviar o link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Vê isto na Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% de probabilidade';
  }

  @override
  String get sendRecipientSearchHint => 'Nome, telefone ou endereço cripto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nome ou endereço cripto';

  @override
  String get sendMoveToYourDollars => 'Mover para os teus Dólares';

  @override
  String get sendMoveToYourBitcoin => 'Mover para o teu Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Enviar a $name';
  }

  @override
  String get sendWhatSubtitle => 'O que vais enviar?';

  @override
  String get sendWhatGift => 'Uma previsão ou investimento';

  @override
  String get sendDollarsTitle => 'Enviar dólares';

  @override
  String sendCoinTitle(String coin) {
    return 'Enviar $coin';
  }

  @override
  String get sendContacts => 'Contactos';

  @override
  String get sendToAFriend => 'Enviar a um amigo';

  @override
  String get sendToAFriendSub =>
      'Resgatam com a Kute, sem precisar de carteira';

  @override
  String get sendDollarsToAFriend => 'Enviar dólares a um amigo';

  @override
  String get sendSomeoneElse => 'Outra pessoa';

  @override
  String get sendAllowContactsInSettings => 'Permitir contactos nas Definições';

  @override
  String get sendAllowContactsInSettingsSub =>
      'A Kute só mostra os contactos que permitir';

  @override
  String get sendNoContactsMatch => 'Nenhum contacto corresponde';

  @override
  String get sendContactsSearchHint => 'Pesquisar contactos';

  @override
  String get sendContactsSeeYours => 'Ver os seus contactos';

  @override
  String get sendContactsSeeYoursSub =>
      'Enviar a amigos da sua lista de contactos';

  @override
  String sendLinkToPhone(String phone) {
    return 'Enviar uma ligação para $phone';
  }

  @override
  String get sendBadgeKute => 'Na Kute';

  @override
  String get sendBadgeLightning => 'Endereço Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Do seu Bitcoin';

  @override
  String get receiveFromYourDollars => 'Dos seus Dólares';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount em Dólares';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin e Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Não é um endereço $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Enviar uma previsão ou investimento';

  @override
  String get sendPickMarketSub => 'Pesquise um mercado e escolha o lado';

  @override
  String get sendPickMarketSearchHint => 'Pesquisar previsões e investimentos';

  @override
  String get sendPickMarketNoResults => 'Nada corresponde';

  @override
  String get sendPickSideSub => 'Escolha o lado que recebem';

  @override
  String get shareSendAgainWhatsApp => 'Enviar novamente por WhatsApp';

  @override
  String get shareSendAgainSms => 'Enviar novamente por SMS';

  @override
  String get sendToLabel => 'Enviar para';

  @override
  String get predictionsChance => 'probabilidade';

  @override
  String get actionSoon => 'Em breve';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Comprar dólares';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Este gestor de palavras-passe não consegue guardar a sua carteira Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Não suporta a chave de que a Kute precisa, por isso nada foi criado.';

  @override
  String get passkeyPrfUseApplePasswords => 'Usar as Palavras-passe da Apple';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Usar o Gestor de Palavras-passe da Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Escolha Palavras-passe quando lhe for pedido';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Escolha o Gestor de Palavras-passe da Google quando lhe for pedido';

  @override
  String get passkeyPrfUsePhraseInstead => 'Usar uma frase de recuperação';

  @override
  String get passkeyPrfTryAgain => 'Tentar de novo';

  @override
  String get passkeyPrfSignInTitle =>
      'Este gestor de palavras-passe não devolveu a sua chave Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nada foi alterado. Tente de novo e escolha o gestor de palavras-passe que guarda a sua passkey da Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Não suporta a chave de que a Kute precisa para abrir a sua carteira. Restaure com a sua frase de recuperação.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Restaurar com a frase de recuperação';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Funciona com as Palavras-passe da Apple';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funciona com o Gestor de Palavras-passe da Google';

  @override
  String get sendRecipientSendingTo => 'A enviar para';

  @override
  String get sendRecipientChange => 'Alterar';

  @override
  String get sendOtherContacts => 'Outros contactos';

  @override
  String get chartSheetTitle => 'Gráfico';

  @override
  String get chartIndEmaNote => 'Tendência de curto prazo, vira depressa';

  @override
  String get chartIndBb => 'Bandas de Bollinger';

  @override
  String get chartIndBbNote => 'Quanto o preço costuma oscilar';

  @override
  String get chartIndRsiNote => 'Se a compra ou a venda está esticada demais';

  @override
  String get chartIndMacdNote => 'O momento a virar para cima ou para baixo';

  @override
  String get chartIndVwapNote => 'Preço médio pago, ponderado pelo volume';

  @override
  String get chartIndVolumeNote => 'Quanto se negociou em cada período';

  @override
  String get chartReset => 'Repor';

  @override
  String chartPaneLimit(String name) {
    return '$name desativado: cabem dois abaixo do gráfico';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Linha horizontal';

  @override
  String get chartToolPriceLine => 'Linha de preço';

  @override
  String get chartPriceLines => 'Linhas de preço';

  @override
  String get chartPriceLineNew => 'Nova linha';

  @override
  String get chartPriceLineNewNote => 'Só verificada com a Kute aberta';

  @override
  String get chartPriceLineAbove => 'Acima do preço';

  @override
  String get chartPriceLineBelow => 'Abaixo do preço';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Atingida em $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin atingiu $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Tem $count linhas de preço. Remova uma para adicionar outra.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Esse é o preço atual. Escolha um nível acima ou abaixo.';

  @override
  String get chartPriceLineTooFar =>
      'Está demasiado longe do preço. Escolha um nível mais próximo.';

  @override
  String get chartPriceLineRemoveTitle => 'Remover esta linha de preço?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin a $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Remover';

  @override
  String get chartMoreTools => 'Mais';

  @override
  String get chartColor => 'Cor';

  @override
  String get chartBlueColor => 'Azul';

  @override
  String get chartLineSolid => 'Linha contínua';

  @override
  String get chartLineDashed => 'Linha tracejada';

  @override
  String get chartExtendLine => 'Prolongar para a direita';

  @override
  String get chartLock => 'Bloquear';

  @override
  String get chartUnlock => 'Desbloquear';

  @override
  String get chartDuplicate => 'Duplicar';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Toca no primeiro ponto: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Agora toca no segundo ponto.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool fica ativo. Toca nele para parar.';
  }

  @override
  String get chartHintLocked => 'Bloqueado. Desbloqueia para o mover.';

  @override
  String get chartHintPickToolKeep =>
      'Escolhe uma ferramenta. Toca duas vezes para a manter ativa.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Negociado em $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, negociado em $venue através da Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, negociado na Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'um contrato perpétuo sobre um token cripto';

  @override
  String get hlAboutKindStockPerp => 'um contrato perpétuo ligado a uma ação';

  @override
  String get hlAboutKindCommodityPerp =>
      'um contrato perpétuo ligado a uma matéria-prima';

  @override
  String get hlAboutKindIndexPerp => 'um contrato perpétuo ligado a um índice';

  @override
  String get hlAboutKindFxPerp => 'um contrato perpétuo sobre um par de moedas';

  @override
  String get hlAboutKindPreIpoPerp =>
      'um contrato perpétuo sobre uma empresa privada antes do IPO';

  @override
  String get hlAboutKindRatesPerp => 'um contrato perpétuo sobre taxas de juro';

  @override
  String get hlAboutKindPerp => 'um contrato perpétuo';

  @override
  String get hlAboutKindSpot => 'um token spot';

  @override
  String get hlAboutKindStockSpot => 'um token spot que acompanha uma ação';

  @override
  String get hlAboutKindCommoditySpot =>
      'um token spot que acompanha uma matéria-prima';

  @override
  String get hlAboutKindIndexSpot => 'um token spot que acompanha um índice';

  @override
  String get receiptAskWhatHappened => 'O que aconteceu aqui?';

  @override
  String receiptCardOnSide(String side) {
    return 'Estou com $side';
  }

  @override
  String get receiptCardEntryChance => 'Probabilidade quando entrei';

  @override
  String get receiptCardCashedOut => 'Encerrado';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Vendido por $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Não foi desta vez';

  @override
  String get receiptCardPaidOut => 'Pago';

  @override
  String get receiptCardMoved => 'Movido';

  @override
  String get receiptEdgeNoBank => 'Nenhum banco se magoou neste pagamento.';

  @override
  String get receiptEdgeSentNext => 'Enviado. Próximo.';

  @override
  String get receiptEdgeLanded => 'Chegou. Nenhum formulário preenchido.';

  @override
  String get receiptEdgeIncoming =>
      'A caminho. A paciência é uma funcionalidade.';

  @override
  String get receiptEdgeMoved => 'O mesmo dinheiro. Um sítio melhor.';

  @override
  String get receiptEdgeStacked => 'Juntei mais um pouco.';

  @override
  String get receiptEdgeTookSome => 'Tirei um pouco da mesa.';

  @override
  String get receiptEdgeLockedIn => 'Decidido. Agora é esperar.';

  @override
  String get receiptEdgeOnRecord => 'A minha previsão. Fica registada.';

  @override
  String get receiptEdgeTookWin => 'Peguei no lucro e saí.';

  @override
  String get receiptEdgeCutIt => 'Cortei. Siga.';

  @override
  String get receiptEdgeInAndOut => 'Entrei e saí.';

  @override
  String get receiptEdgeWrongToday => 'Errei hoje. Volto amanhã.';

  @override
  String get receiptEdgeLesson => 'Lição paga por inteiro.';

  @override
  String get receiptEdgeCollected => 'Previ. Recebi.';

  @override
  String get receiptEdgeOpened => 'Lá dentro. Agora é com o mercado.';

  @override
  String get receiptResult => 'Resultado';

  @override
  String get categoryFilterPrompt => 'Filtrar';

  @override
  String activityPaidFrom(String source) {
    return 'Pago com $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Pago com $first e $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Próxima · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset Sobe ou Desce · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset sobe ou desce · ${minutes}m';
  }

  @override
  String get sendFrequent => 'Frequentes';

  @override
  String get sendAllContacts => 'Todos os contactos';

  @override
  String get shareCardReadyTitle => 'O seu cartão está pronto';

  @override
  String shareCardToday(String change) {
    return '$change hoje';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Para $name';
  }

  @override
  String get shareCardForYou => 'Para ti';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, um palpite para ti';
  }

  @override
  String get shareCardPickForYou => 'Um palpite para ti';

  @override
  String get shareCardInvestmentForYou => 'Um investimento para ti';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, um investimento para ti';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome vence';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'em bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Resgata no Kute';

  @override
  String get shareEdgeStockEarly =>
      'Alguns de nós compram antes das manchetes.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'A subir $change. De nada.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Eu bem avisei.';
  }

  @override
  String get shareEdgeStockDiscount => 'Desconto, não desastre.';

  @override
  String get shareEdgeStockPanic => 'A comprar enquanto entras em pânico.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance diz: cedo, não errado.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance da malta está enganada.';
  }

  @override
  String get shareEdgePredictionDare => 'Escolhe o outro lado. Desafio-te.';

  @override
  String get shareEdgePredictionPolitics =>
      'As sondagens são opiniões. Isto é dinheiro.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome ou nada.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Gasta com cabeça. Ou não.';

  @override
  String get shareEdgeMoneyFlex => 'Considera isto um flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bitcoin grátis. Coisa rara.';

  @override
  String get shareEdgeBragPattern => 'Não é sorte. É ler padrões.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount enquanto fazias scroll.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Bem em baixo, ainda a negociar.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'A construir carácter, $amount de cada vez.';
  }

  @override
  String get shareEdgePatience => 'Paciência também é uma posição.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Probabilidade de $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount em $outcome';
  }

  @override
  String get bragMyPosition => 'A minha posição';

  @override
  String get shareCardOutcomeYes => 'Sim';

  @override
  String get shareCardOutcomeNo => 'Não';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, a subir $change hoje';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, a descer $change hoje';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: preço implícito de $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price por barril';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price por onça';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Mercados: $outcome com $chance de hipóteses';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Os mercados dão-lhe $chance de hipóteses';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorito: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorito: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance para vencer';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance de probabilidade de acontecer';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance de probabilidade';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance de hipóteses de acontecer';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: $chance de hipóteses';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance dizem sim';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance dizem não';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance de hipóteses';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, um amigo enviou-lhe';
  }

  @override
  String get claimCardFromFriend => 'Um amigo enviou-lhe';

  @override
  String claimCardPickNamed(String name) {
    return '$name, um amigo enviou-lhe um palpite';
  }

  @override
  String get claimCardPick => 'Um amigo enviou-lhe um palpite';

  @override
  String get claimCardTapClaim => 'É seu. Toque em Resgatar.';

  @override
  String get bragWonCaps => 'Eu avisei';

  @override
  String bragWonFrom(String entry) {
    return 'Ganha, entrada a $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Paguei $paid · Recebi $payout';
  }

  @override
  String get bragWonAction => 'Gabe-se desta vitória';

  @override
  String get bragEdgeWonReceipts => 'Resolvido. Provas em anexo.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Entrei a $entry. Envelheceu bem.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount por ter razão.';
  }

  @override
  String get challengeToggle => 'Lançar um desafio';

  @override
  String get challengeToggleSub => 'Desafie-o a escolher o outro lado';

  @override
  String get challengeCaps => 'Desafio-te';

  @override
  String challengeCapsNamed(String name) {
    return '$name, desafio-te';
  }

  @override
  String get challengeCapsRecipient => 'Um amigo desafia-te';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, um desafio';
  }

  @override
  String get challengeMySide => 'O meu lado';

  @override
  String get challengeFriendSide => 'O teu amigo';

  @override
  String get challengeYourSide => 'O teu lado?';

  @override
  String challengeStake(String amount) {
    return '$amount para jogar, pago eu';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Estou no $side. Engano-me? Escolhe o outro lado.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Eu digo $side. Atreves-te?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Prova que me engano.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Escolhi $side. É a tua vez.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Sem letras pequenas. Já confirmei.';

  @override
  String get shareEdgeMoneyMakeItText => 'Dinheiro, mas em versão mensagem.';

  @override
  String get shareEdgeMoneyLowBar => 'Mais rápido que um banco. Pouco mérito.';

  @override
  String get shareEdgeMoneyNoForms => 'Sem formulários. Sem conversa fiada.';

  @override
  String get shareEdgeMoneyActNatural => 'Surpresa. Disfarça.';

  @override
  String get shareEdgeMoneyInAdvance => 'De nada, desde já.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, sem perguntas.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Prenda, não empréstimo. Acho eu.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Não gastes tudo de uma vez.';

  @override
  String get shareEdgeMoneyGetUsed => 'Não te habitues.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Enviado com carinho. E algum ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Nenhum banco foi consultado.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Manusear com paciência.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Acumula com moderação.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Sermão não incluído.';

  @override
  String get shareEdgeMoneyTinySats => 'Poucos sats. Grande responsabilidade.';

  @override
  String get shareEdgeMoneySameDollars =>
      'Dólares digitais. Os mesmos dólares.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Dinheiro vivo, sem o envelope.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dólares. Sem câmbio de aeroporto.';

  @override
  String get shareEdgePickScreenshot => 'Palavra minha. Faz screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Arquivar em: eu disse primeiro.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Resposta final.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Não é conselho. É uma opinião forte.';

  @override
  String get shareEdgePickDidReading => 'Fiz o trabalho de casa. Quase todo.';

  @override
  String get shareEdgePickToldYouSo => 'Guardo isto para dizer: eu bem avisei.';

  @override
  String get shareEdgePickConviction => 'A convicção fica-me bem.';

  @override
  String get shareEdgePickNotFree => 'Opiniões são grátis. Esta não.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return 'Os meus $amount dizem $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Pouco drama. Muita convicção.';

  @override
  String get shareEdgePickInsufferable => 'Se acertar, vou ser insuportável.';

  @override
  String get shareEdgePickRevolutionary =>
      'Do lado do favorito. Revolucionário.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance concordam. Malta esperta.';
  }

  @override
  String get shareEdgePickSafePick => 'Escolha segura. Mas é escolha.';

  @override
  String get shareEdgePickWithOdds => 'Fui pelo mais provável. Chocante.';

  @override
  String get shareEdgePickOnPurpose => 'Contra o favorito. De propósito.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Só $chance veem isto. Por mim, ótimo.';
  }

  @override
  String get shareEdgePickLongShot => 'Pouco provável. Sem mais explicações.';

  @override
  String get shareEdgePickContrarian => 'Do contra, não confuso.';

  @override
  String get shareEdgeTopicDebates => 'Debates são ruído. Os números não.';

  @override
  String get shareEdgeTopicCoach => 'Hoje todos são treinadores de bancada.';

  @override
  String get shareEdgeTopicVolatility =>
      'Volatilidade incluída. Sem custo extra.';

  @override
  String get shareEdgeTopicMinutes => 'Lê as atas. Todas.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Escolhe um lado. Ou fica a ver.';

  @override
  String get shareEdgeMarketHasOdds => 'Opinar é grátis. Isto tem números.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Todos são peritos até ao desfecho.';

  @override
  String get shareEdgeMarketGroupChat => 'Grupo, conheçam as probabilidades.';

  @override
  String get shareEdgeMarketHotTakes =>
      'Aceitam-se opiniões. Números em anexo.';

  @override
  String get shareEdgeMarketJustMarket => 'Não é conselho. É o mercado.';

  @override
  String get shareEdgeMarketOddsMove => 'Os números mexem. A pergunta não.';

  @override
  String get shareEdgeMarketYourCall => 'Tu é que sabes. Sem pressão.';

  @override
  String get shareEdgeMarketDiscuss => 'Discutam. Com calma.';

  @override
  String get shareEdgeMarketWhereLand => 'E tu, de que lado estás?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance dizem $side. Discutam.';
  }

  @override
  String get shareEdgeMarketHarder => 'Sim ou não. Mais difícil do que parece.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Uma pergunta. Duas respostas.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance não é garantia.';
  }

  @override
  String get shareEdgeMarketFeelings =>
      'Pergunta simples. Emoções complicadas.';

  @override
  String get shareEdgeMarketLikely => 'Provável não é certo.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader lidera. Nada está decidido.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance não é uma coroação.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Gráfico: $leader. História: logo se vê.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Favorito hoje. Pergunta amanhã.';

  @override
  String get shareEdgeMarketCrowdedField => 'Muitos candidatos. Uma resposta.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader com $chance. Não saiam daí.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Liderar não é ganhar.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorito, não garantido.';

  @override
  String get shareEdgeMarketUpsets => 'Há surpresas. E há favoritos.';

  @override
  String get shareEdgeMarketGameDecides => 'Decide o jogo. Não os comentários.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Os números não entram em campo.';

  @override
  String get shareEdgeMarketScoreboard =>
      'Falem agora. O marcador fala depois.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Vem daí.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Estou no $side. Ficas avisado.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Falar é fácil. Escolhe um lado.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Medo? Compreendo.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. A não ser que saibas mais.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Estou no $side. A tua vez de errar.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, e não peço desculpa.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Escolhi $side. O outro lado é teu.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convence-me do contrário.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Vemo-nos na resolução.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Estou no $side. Traz provas.';
  }

  @override
  String get shareEdgeStockJustChart => 'Não é conselho. É um gráfico.';

  @override
  String get shareEdgeStockFeelings =>
      'O gráfico não quer saber do que sentes.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Talvez já tenhas ouvido falar.';
  }

  @override
  String get shareEdgeStockActNormal => 'Dia verde. Age naturalmente.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Calma. É só $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Não digo que sabia. Mas sabia.';

  @override
  String get shareEdgeStockTomorrow => 'Sobe hoje. Amanhã não é problema meu.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name fica bem de verde.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Gráfico a subir. Ego estável.';

  @override
  String get shareEdgeStockDontClap => 'Não batas palmas. Só olha.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dois dígitos. Eu deixo.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Sobe $change. Os pessimistas estão bem?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Dia vermelho. Calma de sempre.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Desce $change. Afasta o zoom.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Quedas acontecem. Pânico é opcional.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Desce $change. Arco de personagem.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Uma queda, não uma reviravolta.';

  @override
  String get shareEdgeStockStillHere => 'Desce hoje. Continuo aqui.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilidade: tudo como previsto.';

  @override
  String get shareEdgeStockBadDay => 'Todo o gráfico tem um dia mau.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Desce $change. Respira fundo.';
  }

  @override
  String get shareEdgeStockRiveting => 'Não aconteceu nada. Empolgante.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Dia parado. O tédio é subestimado.';

  @override
  String get shareEdgeStockSideways => 'De lado também é uma direção.';

  @override
  String get shareEdgeStockSuspicious => 'Hoje sem drama. Suspeito.';

  @override
  String get shareEdgeStockNap => 'O gráfico foi fazer a sesta.';

  @override
  String get shareEdgeStockPaintDry => 'A ver a tinta secar. Com método.';

  @override
  String get shareEdgeStockUnchanged => 'Inalterado. Imperturbável.';

  @override
  String get shareEdgeStockShortUnbothered => 'Em short e sem stress.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nem tudo sobe.';

  @override
  String get shareEdgeStockGravity => 'A gravidade também é uma estratégia.';

  @override
  String get shareEdgeStockShortHype => 'Contra o hype. Com educação.';

  @override
  String get shareEdgeStockShortContrarian => 'Do contra, com gráfico.';

  @override
  String get shareEdgeStockFlipSide => 'Alguém tem de ficar do outro lado.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Desce $change. Como previsto.';
  }

  @override
  String get shareEdgeStockICanWait => 'Sobe hoje. Eu espero.';

  @override
  String get shareEdgeBragQuietlyGreen => 'No verde, sem fazer barulho.';

  @override
  String get shareEdgeBragGreenSuits => 'O verde fica-me bem.';

  @override
  String get shareEdgeBragCopyMe => 'Explicava, mas ias copiar-me.';

  @override
  String get shareEdgeBragHumbleWorking => 'Humilde? Estou a trabalhar nisso.';

  @override
  String get shareEdgeBragNotVibes => 'Resultados, não vibes.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Sem surpresa. Vagamente satisfeito.';

  @override
  String get shareEdgeBragNotAPromise => 'Resultados passados. Não é promessa.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot antes que mude.';

  @override
  String get shareEdgeBragMainCharacter => 'Energia de protagonista.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Agora vou ser insuportável.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Esta é a minha versão calma.';

  @override
  String get shareEdgeBragAllegedly => 'Número alto. Ego baixo. Alegadamente.';

  @override
  String get shareEdgeBragStillAWin => 'Pequena vitória. Mas vitória.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Roma não se fez num dia.';
  }

  @override
  String get shareEdgeBragModest => 'Modesto. Como eu.';

  @override
  String get shareEdgeBragHumbled => 'Lição de humildade. Temporária.';

  @override
  String get shareEdgeBragRedPhase => 'O vermelho é uma fase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Menos $amount. Lição incluída.';
  }

  @override
  String get shareEdgeBragNotOut => 'Caído, não vencido.';

  @override
  String get shareEdgeBragGrowth => 'Partilho as perdas. Crescimento.';

  @override
  String get shareEdgeBragHumbleEra => 'Estou na minha era humilde.';

  @override
  String get shareEdgeBragOnTheChin => 'Encaixei. Com elegância.';

  @override
  String get shareEdgeBragNotMyBest => 'Não foi o meu melhor. Nem o último.';

  @override
  String get shareEdgeBragDignified => 'No vermelho, mas com dignidade.';

  @override
  String get shareEdgeBragTuition => 'As perdas são o preço da escola.';

  @override
  String get shareEdgeBragNetCalm => 'Saldo zero. Calma total.';

  @override
  String get shareEdgeBragBalanced => 'Plano. Perfeitamente equilibrado.';

  @override
  String get shareEdgeBragDidntPanic => 'Nem ganhei. Nem perdi. Nem tremi.';

  @override
  String get shareEdgeBragUndefeated => 'O empate continua invicto.';

  @override
  String get shareEdgeBragWithStyle => 'De lado, mas com estilo.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nada para ver. Partilho na mesma.';

  @override
  String get shareEdgeBragSteadyHands => 'Linha plana. Mão firme.';

  @override
  String get shareEdgeBragBlinked => 'O mercado pestanejou. Eu não.';

  @override
  String get shareEdgeBragEvenTemper => 'Estável. Como o meu feitio.';

  @override
  String get shareEdgeBragNoDrama => 'Zero drama. Zero mudanças.';

  @override
  String get bragEdgeWonToldPolitely => 'Eu avisei. Com educação.';

  @override
  String get bragEdgeWonNormal => 'Tinha razão. E vou ser discreto.';

  @override
  String get bragEdgeWonMyFavour => 'Resolvido a meu favor.';

  @override
  String get bragEdgeWonPaysSometimes => 'Ter razão compensa. Às vezes.';

  @override
  String get bragEdgeWonAgreed => 'O mercado deu-me razão. Finalmente.';

  @override
  String get bragEdgeWonMySide => 'O meu lado cumpriu.';

  @override
  String get bragEdgeWonThenPayout => 'Paciência, depois recompensa.';

  @override
  String get bragEdgeWonNoNotes => 'Nada a apontar.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot para o meu eu do futuro.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Primeiro cedo. Depois certo.';

  @override
  String get bragEdgeWonCollecting => 'A receber, em silêncio.';

  @override
  String get bragEdgeWonNotSurprised => 'Fingia surpresa. Mas não.';

  @override
  String get receiptEdgeSentNoHold => 'Enviado. Sem música de espera.';

  @override
  String get receiptEdgeSentBeforeBank => 'Feito antes de o banco abrir.';

  @override
  String get receiptEdgeSentDrama => 'O dinheiro mexeu-se. O drama não.';

  @override
  String get receiptEdgeSentBusinessDays => 'Segundos, não dias úteis.';

  @override
  String get receiptEdgeSentThankLater => 'Enviado. Depois agradeces.';

  @override
  String get receiptEdgeSentEfficient => 'Generoso e eficiente.';

  @override
  String get receiptEdgeSentOneTap => 'Um toque. Zero formulários.';

  @override
  String get receiptEdgeSentPaidUp => 'Pago. Assunto arrumado.';

  @override
  String get receiptEdgeSentAdult => 'Saldado. Como um adulto.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, foram-se em segundos.';
  }

  @override
  String get receiptEdgeSentSaga => 'Enviar dinheiro não devia ser novela.';

  @override
  String get receiptEdgeReceivedCasual => 'Pagaram-me. Ar descontraído.';

  @override
  String get receiptEdgeReceivedNoted => 'Recebido. Anotado. Agradecido.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount mais rico. E sereno.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Chegou antes da mensagem de obrigado.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Entra dinheiro. Sobe o humor.';

  @override
  String get receiptEdgeReceivedGrace => 'Recebido com elegância.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Nem tive de pedir duas vezes.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Dia de pagamento, sem aviso.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Chegou. Sem bancos pelo meio.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Aceito elogios e transferências.';

  @override
  String get receiptEdgeIncomingAlmost => 'Quase a chegar. Não fiques a olhar.';

  @override
  String get receiptEdgeIncomingLoading => 'A carregar. Mantém a calma.';

  @override
  String get receiptEdgeIncomingRefreshing => 'A caminho. Atualizar não ajuda.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'Está a caminho. Não estou a ver.';

  @override
  String get receiptEdgeIncomingPending =>
      'Pendente. Como quase tudo o que é bom.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'A entrar. Modo paciência ligado.';

  @override
  String get receiptEdgeIncomingSnacks => 'A caminho. Snacks não incluídos.';

  @override
  String get receiptEdgeIncomingMinute => 'O que é bom faz-se esperar.';

  @override
  String get receiptEdgeIncomingMotion => 'Dinheiro em movimento.';

  @override
  String get receiptEdgeIncomingWatched => 'Transferência vigiada não chega.';

  @override
  String get receiptEdgeMovedFurniture => 'A mudar os móveis de sítio.';

  @override
  String get receiptEdgeMovedDidntLose => 'Mudei-o. Não o perdi.';

  @override
  String get receiptEdgeMovedPockets => 'Do bolso esquerdo para o direito.';

  @override
  String get receiptEdgeMovedRelocated => 'Dinheiro, realojado.';

  @override
  String get receiptEdgeMovedNewRoom => 'Mesmo dono. Outra divisão.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Arrumações, mas de dinheiro.';

  @override
  String get receiptEdgeMovedShuffle => 'Uma reorganização estratégica.';

  @override
  String get receiptEdgeMovedGrownUp => 'A mover dinheiro como um adulto.';

  @override
  String get receiptEdgeMovedOrganised => 'Organizado. Por pouco tempo.';

  @override
  String get receiptEdgeMovedTidying => 'Só a arrumar.';

  @override
  String get receiptEdgeMovedAllocating => 'A distribuir. Com muita calma.';

  @override
  String get receiptEdgeBoughtOverthink => 'Não pensei duas vezes.';

  @override
  String get receiptEdgeBoughtPile => 'Mais um para a pilha.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Acumulação silenciosa.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Não contei a ninguém. Até agora.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Compro. Não adivinho o momento.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount de convicção.';
  }

  @override
  String get receiptEdgeBoughtPatience =>
      'Primeiro, comprar. Depois, paciência.';

  @override
  String get receiptEdgeBoughtNoise => 'A comprar. A ignorar o ruído.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Comprado. De volta ao meu dia.';

  @override
  String get receiptEdgeBoughtShoes => 'Há quem compre sapatos.';

  @override
  String get receiptEdgeSoldKeptCool => 'Vendi um pouco. Mantive a calma.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Convertido. Sem remorsos. Ainda.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Vendido. Não volto a ver o preço.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidez, adquirida.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Levei o dinheiro. Deixei o drama.';

  @override
  String get receiptEdgeSoldSleeping => 'Vendido. Durmo bem.';

  @override
  String get receiptEdgeSoldCashPosition => 'Liquidez também é uma posição.';

  @override
  String get receiptEdgeSoldDeliberately => 'Passei a liquidez. De propósito.';

  @override
  String get receiptEdgeSoldPressed => 'Botão de vender: carregado. Com calma.';

  @override
  String get receiptEdgeSoldLittleCash => 'Um pouco de liquidez nunca fez mal.';

  @override
  String get receiptEdgePredictedCommitted => 'Comprometido. Quase totalmente.';

  @override
  String get receiptEdgePredictedHardPart => 'O difícil é esperar.';

  @override
  String get receiptEdgePredictedSkin => 'Uma opinião, agora com algo em jogo.';

  @override
  String get receiptEdgePredictedNails => 'Feito. Unhas intactas.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Escolhi um lado. Mantive a calma.';

  @override
  String get receiptEdgePredictedJustMySide => 'Não é conselho. É o meu lado.';

  @override
  String get receiptEdgePredictedResolution => 'Vemo-nos na resolução.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount em $side. Fim do post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Entrei. Subiu. Saí.';

  @override
  String get receiptEdgeUpEgo => 'Levei o lucro. Deixei o ego.';

  @override
  String get receiptEdgeUpWhileGreen => 'Saí enquanto estava no verde.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Saber sair a tempo é uma arte.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Por aqui me fico.';
  }

  @override
  String get receiptEdgeUpBooked => 'Lucro no bolso.';

  @override
  String get receiptEdgeUpNoEncore => 'Saída no verde. Sem bis.';

  @override
  String get receiptEdgeUpGreed => 'A ganância não é uma estratégia.';

  @override
  String get receiptEdgeUpDiscipline => 'Saí a ganhar. Disciplina rara.';

  @override
  String get receiptEdgeUpWinIsWin => 'Ganhar é ganhar.';

  @override
  String get receiptEdgeDownDignity => 'Cortei a perda. Mantive a dignidade.';

  @override
  String get receiptEdgeDownExits => 'Sair bem também é talento.';

  @override
  String get receiptEdgeDownQuick => 'Errei, mas saí depressa.';

  @override
  String get receiptEdgeDownLessonKept => 'Saí cedo. Fiquei com a lição.';

  @override
  String get receiptEdgeDownStubborn => 'Antes fora do que teimoso.';

  @override
  String get receiptEdgeDownTookL => 'Aceitei a derrota. Guardei o recibo.';

  @override
  String get receiptEdgeDownNotMyDay => 'Fechado. Não era o meu dia.';

  @override
  String get receiptEdgeDownZeroTears => 'Saída no vermelho. Zero lágrimas.';

  @override
  String get receiptEdgeDownHalfSkill => 'Admitir é metade do trabalho.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Lição paga.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Ida e volta. Sem lembranças.';

  @override
  String get receiptEdgeFlatWiser => 'De volta ao início. Mais sábio.';

  @override
  String get receiptEdgeFlatZeroStress => 'Soma zero. Zero stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ninguém se magoou.';

  @override
  String get receiptEdgeFlatShrugged => 'O mercado nem ligou. Eu também não.';

  @override
  String get receiptEdgeFlatStory => 'Resultado líquido: uma história.';

  @override
  String get receiptEdgeLostNextQuestion => 'Próxima pergunta.';

  @override
  String get receiptEdgeLostRudely => 'O mercado discordou. Sem delicadeza.';

  @override
  String get receiptEdgeLostHumour => 'Perdi uma. Humor intacto.';

  @override
  String get receiptEdgeLostCompany => 'Errado, mas bem acompanhado.';

  @override
  String get receiptEdgeLostOnMe => 'Essa foi culpa minha.';

  @override
  String get receiptEdgeLostConfidence =>
      'Carteira mais leve. Mesma confiança.';

  @override
  String get receiptEdgeLostWrongly => 'Previ. Mal.';

  @override
  String get receiptEdgeLostGraceful => 'Perder com elegância é um flex.';

  @override
  String get receiptEdgeLostOddsWereOdds =>
      'As probabilidades eram o que eram.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Virar a página. Já virada.';

  @override
  String get receiptEdgeLostUpLesson => 'Menos uma previsão. Mais uma lição.';

  @override
  String get receiptEdgePaidResolved => 'Resolvido. Recebido.';

  @override
  String get receiptEdgePaidNormal => 'Chegou o pagamento. Ajo normalmente.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return 'Pagamento integral: $amount.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Pagamento, cortesia de ter razão.';

  @override
  String get receiptEdgeOpenedPulse => 'Posição aberta. Pulso normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Entrei com calma. Sairei com calma.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Entrei a $price. Anotado.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Dentro. Sem atualizar a cada minuto.';

  @override
  String get receiptEdgeOpenedSized => 'Convicção, na medida certa.';

  @override
  String get receiptEdgeOpenedJustMine => 'Não é conselho. É a minha operação.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Eu e o gráfico entendemo-nos.';

  @override
  String get receiptEdgeOpenedMyProblem => 'A minha entrada. O meu problema.';

  @override
  String get receiptEdgeOpenedEither => 'Pronto para qualquer direção.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, a minha escolha: $outcome em $title. Escolhe o outro lado ou junta-te a mim. $amount pago eu: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'A minha escolha: $outcome em $title. Escolhe o outro lado ou junta-te a mim. $amount pago eu: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Escolher o outro lado';

  @override
  String get claimChallengeSameSide => 'O mesmo lado que o seu amigo';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'O seu amigo está no $outcome';
  }

  @override
  String get activityLatest => 'Recentes';

  @override
  String get activityEarlier => 'Anteriores';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader na frente · $chance';
  }

  @override
  String get predictAboveTarget => 'acima do alvo';

  @override
  String get predictBelowTarget => 'abaixo do alvo';

  @override
  String get sendAPrediction => 'Enviar uma previsão';

  @override
  String get sendAnInvestment => 'Enviar um investimento';

  @override
  String get sendAPredictionSub => 'Recebem a previsão que escolher';

  @override
  String get sendAnInvestmentSub => 'Recebem o investimento que escolher';

  @override
  String get sendPickOutcomeSub => 'Escolha o resultado que recebem';

  @override
  String get sendPickAmountSub => 'Quanto recebem?';

  @override
  String get sendToAFriendLabel => 'A um amigo';

  @override
  String get sendPickRowSub =>
      'Ou um investimento. Pesquise um mercado, escolha o lado';

  @override
  String get chartSheetChartType => 'Tipo de gráfico';

  @override
  String get chartGroupTrend => 'Tendência';

  @override
  String get chartGroupMomentum => 'Momento';

  @override
  String get chartGroupVolatility => 'Volatilidade';

  @override
  String get chartGroupDisplay => 'Exibição';

  @override
  String get chartLogScaleNote => 'Mesma variação em %, mesma altura';

  @override
  String get chartYourTrades => 'As tuas operações';

  @override
  String get chartYourTradesNote => 'As tuas compras e vendas aqui';

  @override
  String get chartIndSmaNote => 'Tendência de longo prazo, vira devagar';

  @override
  String get chartIndStNote => 'Um stop móvel que vira com a tendência';

  @override
  String get chartIndSrsiNote =>
      'Oscilações rápidas de sobrecompra e sobrevenda';

  @override
  String get chartIndAtrNote => 'Quanto um período costuma mexer';

  @override
  String get chartIndIchimokuNote => 'Tendência e níveis numa nuvem';

  @override
  String get chartIndPivotNote => 'Os níveis de hoje, a partir de ontem';

  @override
  String get chartIndAdxNote => 'Quão forte é a tendência';

  @override
  String get chartIndObvNote => 'Se o volume sustenta o movimento';

  @override
  String get chartIndVp => 'Perfil de volume';

  @override
  String get chartIndVpNote => 'Preços onde mais se negociou';

  @override
  String chartPriceLimit(String name) {
    return '$name desativado: cabem quatro sobre o preço';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Definições de $name';
  }

  @override
  String get chartParamLength => 'Comprimento';

  @override
  String get chartParamFast => 'Rápida';

  @override
  String get chartParamSlow => 'Lenta';

  @override
  String get chartParamSignal => 'Sinal';

  @override
  String get chartParamMultiplier => 'Multiplicador';

  @override
  String get chartParamRsiLength => 'Comprimento do RSI';

  @override
  String get chartParamStochLength => 'Comprimento estocástico';

  @override
  String get chartParamSmoothK => 'Suavização %K';

  @override
  String get chartParamSmoothD => 'Suavização %D';

  @override
  String get chartParamRows => 'Linhas';

  @override
  String get chartParamSmoothing => 'Suavização';

  @override
  String get chartParamConversion => 'Linha de conversão';

  @override
  String get chartParamBase => 'Linha de base';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Deslocamento';

  @override
  String get polyPeriodMatch => 'Partida';

  @override
  String get polyPeriodFullGame => 'Partida inteira';

  @override
  String polyPeriodGame(int number) {
    return 'Jogo $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Mapa $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1.º tempo';

  @override
  String get polyPeriodSecondHalf => '2.º tempo';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number.º período';
  }

  @override
  String get polyPeriodFirstFive => 'Primeiras 5 entradas';

  @override
  String get polyPeriodFirstInning => '1.ª entrada';

  @override
  String get polyLineSetHandicap => 'Desvantagem de sets';

  @override
  String get polyLineTotalGames => 'Total de jogos';

  @override
  String get polyLineTotalSets => 'Total de sets';

  @override
  String get polyLineTotalKills => 'Total de abates';

  @override
  String get polyLineTotalRounds => 'Total de rondas';

  @override
  String get polyLineDuration => 'Duração';

  @override
  String get polyLineTeamTotals => 'Totais por equipa';

  @override
  String get polyLinePlayers => 'Jogadores';

  @override
  String polyLinesNotTrading(int count) {
    return 'Ainda sem negociação · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Decididos · $count';
  }

  @override
  String get polySideOver => 'Mais';

  @override
  String get polySideUnder => 'Menos';

  @override
  String get sendPickCardSub => 'Escolha um mercado, o lado e o valor';

  @override
  String get sendPredictionCta => 'Enviar previsão';

  @override
  String get sendInvestmentCta => 'Enviar investimento';

  @override
  String get sendPickYourFriend => 'O teu amigo';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who recebe $amount em $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side a $chance';
  }

  @override
  String get sendPickHowItWorks => 'Resgata e coloca com um toque';

  @override
  String get shareCardPredictionForYou => 'Uma previsão para ti';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, uma previsão para ti';
  }

  @override
  String get slipShareEnterAmount => 'Introduz um montante para enviar';

  @override
  String slipShareMinimum(String amount) {
    return 'Introduz pelo menos $amount para enviar';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Só é possível enviar Sim em $outcome. Muda para Sim para enviar.';
  }

  @override
  String get sendPickMarketHow =>
      'Encontra um mercado, escolhe o lado e o montante e toca no Sal para enviar';

  @override
  String slipSendCta(String amount, String side) {
    return 'Enviar $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Só é possível enviar Sim em $outcome';
  }

  @override
  String get sendPickChipFriend => 'A enviar a um amigo';

  @override
  String get sendPickSearchHint => 'Pesquisar previsões e investimentos';

  @override
  String get sendPickSheetTitle => 'Escolhe um presente';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Escolhe um presente para $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Para $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Enviar $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Escolha um resultado';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Estás a comprar para $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Estás a comprar para um amigo';

  @override
  String get inviteCardCaps => 'Foste convidado';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount de desconto';
  }

  @override
  String get inviteCardFees => 'nas taxas da Kute';

  @override
  String get inviteCardJoin => 'Junta-te a mim na Kute';

  @override
  String get inviteCardUseCode => 'Usa o meu código ao registares-te';

  @override
  String get shareEdgeInviteWelcome => 'Trouxe-te até aqui. De nada.';

  @override
  String get shareEdgeInviteGroupChat => 'O teu chat de grupo precisava disto.';

  @override
  String get shareEdgeInviteSurprised => 'Foste recomendado. Finge surpresa.';

  @override
  String get shareEdgeInviteTwice => 'Não me faças pedir duas vezes.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Não é uma corrente. É um pouco melhor.';

  @override
  String get shareEdgeInviteCut =>
      'Eu fico com uma parte. Tu com um desconto. Todos bem.';

  @override
  String get shareEdgeInviteFees =>
      'Taxas mais baixas. O mesmo número de opiniões.';

  @override
  String get shareEdgeInviteDog =>
      'O desconto é real. O cão continua impassível.';

  @override
  String get balanceGoalShareMyLevel => 'Partilhar o meu nível';

  @override
  String get goalCardCaps => 'O meu nível';

  @override
  String get shareEdgeGoalNotFlex => 'Não é para me gabar. É só um nível.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'O Sal verificou. Continua sem se impressionar.';

  @override
  String get shareEdgeGoalNoRush => 'Um nível de cada vez. Sem pressa.';

  @override
  String get shareEdgeGoalNobodyAsked =>
      'Ninguém perguntou. Partilho na mesma.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'O Sal diz que não é nada. Diz isso muitas vezes.';

  @override
  String get shareEdgeGoalOnPurpose => 'Subida lenta. De propósito.';

  @override
  String get shareEdgeGoalNoTrophy => 'Sem troféu. Só um cão e um nível.';

  @override
  String get shareEdgeGoalYourTurn => 'É a tua vez. O Sal espera.';

  @override
  String get receiveArrivesAsBitcoin => 'Chega em bitcoin';

  @override
  String get sendEmailNoLightning => 'Email, sem endereço Lightning';

  @override
  String get barNeedLightningAddress => 'Sem endereço Lightning';

  @override
  String get orderNoticePlacingPrediction => 'A registar a sua previsão';

  @override
  String get orderNoticePlacingOrder => 'A colocar a sua ordem';

  @override
  String get orderNoticeWaitingMoney => 'À espera de que o seu dinheiro chegue';

  @override
  String get orderNoticeConverting => 'A converter os seus dólares';

  @override
  String get orderNoticeSettingUp => 'A configurar a sua conta';

  @override
  String get orderNoticeSending => 'A enviar a sua ordem';

  @override
  String get orderNoticeConfirming => 'A confirmar com a plataforma';

  @override
  String get orderNoticePredictionPlaced => 'Previsão registada';

  @override
  String get orderNoticeOrderPlaced => 'Ordem colocada';

  @override
  String get orderNoticePredictionNotPlaced => 'Previsão não registada';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordem não colocada';

  @override
  String get orderNoticeNotConfirmed => 'Ainda não confirmado';

  @override
  String get orderNoticeOpenToSee => 'Abra o Kute para ver o que aconteceu.';

  @override
  String get orderNoticeProgressChannel => 'Ordens em curso';

  @override
  String get orderNoticeProgressChannelDescription =>
      'O progresso de uma previsão ou ordem enquanto o Kute está em segundo plano.';

  @override
  String get orderNoticeResultChannel => 'Resultados das ordens';

  @override
  String get orderNoticeResultChannelDescription =>
      'Se uma previsão ou ordem colocada enquanto o Kute estava em segundo plano foi concluída.';

  @override
  String get predictionsInstant => 'Instantâneas';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 hora · 4 horas';

  @override
  String get categoryFiveMinuteMarkets => 'Mercados de 5 minutos';

  @override
  String predictRoundNow(String time) {
    return 'Agora · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Ainda sem preços';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · ganha $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset Sobe ou Desce · $length';
  }

  @override
  String get standingPlacingPrediction => 'A colocar a sua previsão';

  @override
  String get standingPlacingOrder => 'A colocar a sua ordem';

  @override
  String get standingPlacingInvestment => 'A colocar o seu investimento';

  @override
  String get standingPredictionPlaced => 'Previsão colocada';

  @override
  String get standingOrderPlaced => 'Ordem colocada';

  @override
  String get standingPredictionFailed =>
      'A sua previsão não foi colocada. O dinheiro está em Previsões, disponível.';

  @override
  String get standingOrderFailed =>
      'A sua ordem não foi colocada. O dinheiro está em Investir, disponível.';

  @override
  String get standingPredictionCancelled =>
      'Cancelado. O dinheiro fica em Previsões, disponível.';

  @override
  String get standingOrderCancelled =>
      'Cancelado. O dinheiro fica em Investir, disponível.';

  @override
  String standingPriceMoved(String price) {
    return 'O preço passou para $price. Toque para colocar ao novo preço.';
  }

  @override
  String get standingStagePlacing => 'A colocar';

  @override
  String get standingStageApproval => 'Precisa da sua aprovação';

  @override
  String get activityDollarsYield => 'Rendimento de Dólares';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Ponto $current de $total: toca no gráfico.';
  }

  @override
  String get chartHintFinishShape =>
      'Toca de novo no último ponto para terminar.';

  @override
  String get chartToolGroupChannels => 'Canais';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Posições e medir';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Todas as ferramentas: $group';
  }

  @override
  String get chartLineWidth => 'Espessura da linha';

  @override
  String get chartFillOpacity => 'Preenchimento';

  @override
  String get chartDrawingLabels => 'Etiquetas';

  @override
  String get chartTextSize => 'Tamanho do texto';

  @override
  String get chartFibLevels => 'Níveis';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Alvo $price  $change';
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
      other: '$count velas',
      one: '1 vela',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'O take-profit não foi colocado.';

  @override
  String get hlAdvSlNotPlaced => 'O stop-loss não foi colocado.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'O take-profit e o stop-loss não foram colocados.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Só $placed de $total ordens foram colocadas.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordem executada em parte';

  @override
  String get hlAdvStillOpen => 'Ainda aberta';

  @override
  String get hlAdvRestStillOpen => 'O resto da ordem continua aberto.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Uma ordem TWAP precisa de pelo menos $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'A sua ordem TWAP está a correr durante $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Escalonada aceita de $min a $max ordens.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'O preço inicial e o final têm de ser diferentes.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Ambos os preços têm de estar abaixo do preço atual.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Ambos os preços têm de estar acima do preço atual.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Este stop-loss está para lá do preço de liquidação estimado, por isso a posição pode ser liquidada antes.';

  @override
  String get hlAdvTrailingNotApproved =>
      'A ordem foi executada, mas o trailing stop não foi colocado porque não foi aprovado.';

  @override
  String get getAppBannerTitle => 'Baixe o app Kute';

  @override
  String get getAppBannerSubtitle => 'Disponível para iPhone e Android';

  @override
  String get chartPriceScale => 'Escala de preços';

  @override
  String get shareOpenInBrowserSafari =>
      'Esta página está aberta dentro de outra app. Para usar o Face ID e manter a sua carteira, abra-a no Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Esta página está aberta dentro de outra app. Para usar uma chave de acesso e manter a sua carteira, abra-a no Chrome.';

  @override
  String get shareOpenInAppBody => 'Tem a app Kute? Abra isto lá.';

  @override
  String get shareOpenInApp => 'Abrir na app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Fechar com um Ledger não cancela as ordens stop e take profit da posição: cada cancelamento precisa do seu Ledger. Cancele-as em Ordens para que não fechem uma nova posição.';

  @override
  String get maxChoiceDollars => 'Dólares';

  @override
  String get maxChoiceWallet => 'Dólares e Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'A tua Bitcoin é trocada por dólares para esta ordem.';

  @override
  String get passkeyFoundTitleOne => 'Encontrámos a sua carteira';

  @override
  String get passkeyFoundTitleMany => 'Encontrámos as suas carteiras';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Está guardada com $method. Restaure-a ou crie uma nova carteira.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Estão guardadas com $method. Restaure uma ou crie uma nova carteira.';
  }

  @override
  String get passkeyFoundRestore => 'Restaurar';

  @override
  String get passkeyFoundCreateNew => 'Criar uma nova carteira';

  @override
  String get passkeyFoundFindOlder => 'Procurar carteiras antigas';

  @override
  String get passkeyFoundFindNewer => 'Procurar carteiras mais recentes';

  @override
  String get passkeyReadyTitle => 'Criar a sua carteira';

  @override
  String passkeyReadyBody(String method) {
    return '$method está pronto. Criar a sua carteira com ele?';
  }

  @override
  String get orderWaiting => 'Pendente';

  @override
  String positionCardStopChip(String price) {
    return 'Stop $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Comprar $outcome · a $price ou menos';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Vender $outcome · a $price ou mais';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Agora $now · executa a $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Executa a $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'comprar a $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'vender a $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Agora $now · $percent acima do seu preço';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Agora $now · $percent abaixo do seu preço';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Agora $now · no seu preço';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% decorrido';
  }

  @override
  String get orderScreenYourPrice => 'O seu preço';

  @override
  String get orderScreenNow => 'Agora';

  @override
  String orderScreenAbove(String percent) {
    return '$percent acima';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent abaixo';
  }

  @override
  String get orderScreenFilledSoFar => 'Executado até agora';

  @override
  String get orderScreenChangePrice => 'Alterar preço';

  @override
  String get orderScreenChangePriceSub =>
      'Arraste a linha do seu preço no gráfico';

  @override
  String get orderScreenCancel => 'Cancelar ordem';

  @override
  String get orderScreenEnded => 'Já não está pendente';

  @override
  String get webMovedTitle => 'A Kute Money mudou-se';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'A Kute Money está agora em $address. Inicie sessão lá com $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'A Kute Money está agora em $address. Anote as suas 12 palavras e depois inicie sessão lá com elas.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Abrir $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'O seu navegador ou gestor de palavras-passe guarda o seu acesso como chave de acesso. Mantenha essa chave de acesso e poderá sempre voltar a entrar.';

  @override
  String get restoreUsePasskeyWeb => 'Usar a sua chave de acesso';

  @override
  String get restorePasskeyFailedWeb =>
      'A Kute não conseguiu restaurar esta carteira com a sua chave de acesso. Tente novamente.';
}
