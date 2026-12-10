// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Tus $amount están en Invertir. El formulario vuelve a una orden normal de 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Tus $amount están en Dólares. El formulario vuelve a una orden normal de 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Tu orden de Avanzado sigue en camino. Podrás colocar una nueva cuando termine.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'No se colocó ninguna orden. El dinero está en tu saldo de inversión.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Esta orden no es solo para reducir, así que no se puede mover mientras tu posición aquí usa apalancamiento o un saldo compartido. Cancélala y coloca una orden solo para reducir.';

  @override
  String get slipLiqDependsOnShared =>
      'Depende de las otras posiciones que comparten este saldo';

  @override
  String get slipLiqNoteTiers =>
      'Las posiciones grandes se liquidan antes (los tramos de margen de la plataforma).';

  @override
  String get hlExpoReductionNoBracket =>
      'Una orden que reduce esta posición se envía solo para reducir, así que no puede llevar take profit ni stop loss. Quítalos para colocarla.';

  @override
  String get hlLeverageNotAvailable =>
      'El apalancamiento no está disponible ahora mismo.';

  @override
  String get hlExpoAboveOffer =>
      'Esta posición usa más apalancamiento del que se ofrece aquí, así que solo puedes reducirla o cerrarla.';

  @override
  String get hlExpoCloseFirst =>
      'Esta posición usa apalancamiento o un saldo compartido. Ciérrala antes de abrir el lado contrario.';

  @override
  String get hlLeverageSettingGone =>
      'La posición o las órdenes para las que se calculó esta orden ya no están. Revisa la orden de nuevo.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Tu posición en este mercado usa $setting. Para aumentarla, hazlo desde Avanzado.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Tus órdenes abiertas en este mercado usan $setting. Las nuevas órdenes aquí se colocan desde Avanzado.';
  }

  @override
  String get slipLiqNotEstimated => 'Sin estimación';

  @override
  String get hlExpoCrossPosition =>
      'Esta posición usa un saldo compartido, así que aquí solo puedes reducirla o cerrarla.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Este mercado permite un apalancamiento de hasta $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'El saldo compartido no está disponible para esta orden.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Tu posición en este mercado usa $setting. Una orden aquí tiene que usar lo mismo.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Tus órdenes abiertas en este mercado usan $setting. Una orden aquí tiene que usar lo mismo.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'No pudimos comprobar el apalancamiento de este mercado. Inténtalo de nuevo en un momento.';

  @override
  String get hlLeverageSettingChecking =>
      'Comprobando el apalancamiento de este mercado.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'A $leverage×, un movimiento de alrededor del $pct% en tu contra pierde todo el importe.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Con un saldo compartido, una pérdida en esta posición puede llevarse el resto de tu dinero en Inversión, no solo este importe.';

  @override
  String get hlLeverageLockedPosition =>
      'Fijado por tu posición abierta en este mercado.';

  @override
  String get hlLeverageLockedOrders =>
      'Fijado por tus órdenes abiertas en este mercado.';

  @override
  String get hlExpoLeveragedPosition =>
      'Esta posición usa apalancamiento, así que aquí solo puedes reducirla o cerrarla.';

  @override
  String get webBiometricOfferBody =>
      'La próxima vez, abre Kute sin escribir tu PIN. Tu PIN sigue funcionando.';

  @override
  String get webBiometricOfferFailed =>
      'No se pudo activar en este navegador. Tu PIN sigue abriendo Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Abre Kute con $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Usa el mismo $method que tu billetera en lugar de tu PIN. No se crea ninguna passkey nueva.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      '¿Guardar una passkey para este navegador?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Al activarlo se guarda una passkey para este navegador en tu gestor de contraseñas. Solo abre Kute aquí y tu PIN sigue funcionando.';

  @override
  String get hlExpoNothingToReduce =>
      'Aquí no hay ninguna posición que esta orden pueda reducir.';

  @override
  String get hlRejectNoAccount =>
      'Aún no hay dinero para operar. Añade dinero antes de enviar esta orden.';

  @override
  String get hlExpoPositionUnknown =>
      'No pudimos comprobar tu posición en este mercado. Inténtalo de nuevo en un momento.';

  @override
  String get hlProtectStopBelowPrice =>
      'Pon el stop loss por debajo del precio actual o cerrará la posición al instante.';

  @override
  String get hlProtectStopAbovePrice =>
      'Pon el stop loss por encima del precio actual o cerrará la posición al instante.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Pon el take profit por encima del precio actual o cerrará la posición al instante.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Pon el take profit por debajo del precio actual o cerrará la posición al instante.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Pon el precio límite igual o por debajo del precio de activación.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Pon el precio límite igual o por encima del precio de activación.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Este stop está más allá del precio de liquidación: la posición se liquidaría antes de que se active.';

  @override
  String get hlProtectLimitFillsNow =>
      'Este precio está más allá del precio de mercado: se ejecuta ya, con la comisión taker más alta.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Cerrarla entera también cancela sus órdenes stop y take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Órdenes de protección canceladas';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Órdenes de protección aún abiertas';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'No se pudieron cancelar sus órdenes stop y take profit. Cancélalas en Órdenes para que no cierren una posición nueva.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Tu nuevo stop loss está colocado, pero no se pudo cancelar el anterior. Cancélalo en Órdenes.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Esta posición ya tiene un stop loss en $price. Al reemplazarlo, el anterior solo se cancela cuando el nuevo está colocado.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Esta posición ya tiene $count stop loss. Al reemplazarlos, los anteriores solo se cancelan cuando el nuevo está colocado.';
  }

  @override
  String get hlProtectReplaceStop => 'Reemplazarlo';

  @override
  String get hlProtectAddStop => 'Añadir otro';

  @override
  String get hlProtectCancelAllTitle => '¿Cancelar todas las órdenes?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Esto cancela todas las órdenes abiertas ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Esto cancela todas las órdenes abiertas ($count), incluidas $stops que protegen una posición.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Tus órdenes de Predictions también se cancelan.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Quedan $left de $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % ejecutado';
  }

  @override
  String get hlProtectTrailPending =>
      'Tu último trailing stop en este mercado aún no está confirmado. Revisa tus órdenes abiertas. No se envió una segunda orden.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop en $price';
  }

  @override
  String get hlProtectCancelOrderTitle => '¿Cancelar esta orden?';

  @override
  String get totalBalance => 'Saldo total';

  @override
  String get or => 'o';

  @override
  String get recoverAccount => 'Recuperar cuenta';

  @override
  String get recoverPickWalletOne => '¿Restaurar esta cartera?';

  @override
  String get recoverPickWalletMany => 'Elige una cartera para restaurar';

  @override
  String get setPin => 'Configurar PIN';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get exchange => 'Cambiar';

  @override
  String get pay => 'Pagar';

  @override
  String get home => 'Inicio';

  @override
  String get analytics => 'Análisis';

  @override
  String get currency => 'Moneda';

  @override
  String get language => 'Idioma';

  @override
  String get bitcoinUnit => 'Unidad de Bitcoin';

  @override
  String get deleteWallet => 'Eliminar cartera';

  @override
  String get receiving => 'Recibiendo';

  @override
  String get sending => 'Enviando';

  @override
  String get portuguese => 'Portugués';

  @override
  String get english => 'Inglés';

  @override
  String get assets => 'Activos';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get swap => 'Intercambiar';

  @override
  String get receive => 'Recibir';

  @override
  String get fastest => 'La más rápida';

  @override
  String get paste => 'Pegar';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Enviado';

  @override
  String get received => 'Recibido';

  @override
  String get fee => 'Comisión';

  @override
  String get allTransactions => 'Todas las transacciones';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get yes => 'Sí';

  @override
  String get outgoing => 'Salientes';

  @override
  String get incoming => 'Entrantes';

  @override
  String get multiple => 'Varios';

  @override
  String get amount => 'Importe';

  @override
  String get type => 'Tipo';

  @override
  String get invoice => 'Factura';

  @override
  String get pleaseAuthenticateToOpenTheApp => 'Autentícate para abrir la app';

  @override
  String get invalidAddress => 'Dirección no válida';

  @override
  String get transactionSent => 'Transacción enviada';

  @override
  String get transactionReceived => 'Transacción recibida';

  @override
  String get unconfirmed => 'Sin confirmar';

  @override
  String get confirmed => 'Confirmada';

  @override
  String get unknown => 'Desconocido';

  @override
  String get burn => 'Quemar';

  @override
  String get settings => 'Ajustes';

  @override
  String get swaps => 'Intercambios';

  @override
  String get orderId => 'ID de la orden';

  @override
  String get receivedAt => 'Recibido el';

  @override
  String get sendTransaction => 'Enviar transacción';

  @override
  String get status => 'Estado';

  @override
  String get confirmations => 'Confirmaciones';

  @override
  String get needed => 'Necesarias';

  @override
  String get processing => 'Procesando';

  @override
  String get done => 'Hecho';

  @override
  String get error => 'Error';

  @override
  String get details => 'Detalles';

  @override
  String get days => 'Días';

  @override
  String get weeks => 'Semanas';

  @override
  String get amountIsTooSmall => 'El importe es demasiado bajo';

  @override
  String get deleted => 'Eliminado';

  @override
  String get delete => 'Eliminar';

  @override
  String get claimed => 'Reclamado';

  @override
  String get claim => 'Reclamar';

  @override
  String get currentBalance => 'Saldo actual';

  @override
  String get addressCopiedToClipboard => 'Dirección copiada al portapapeles';

  @override
  String get refund => 'Reembolso';

  @override
  String get custom => 'Personalizado';

  @override
  String get spending => 'Gastos';

  @override
  String get income => 'Ingresos';

  @override
  String get words => 'palabras';

  @override
  String get word => 'Palabra';

  @override
  String get backupWallet => 'Copia de seguridad';

  @override
  String get verify => 'Verificar';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Selección incorrecta. Inténtalo de nuevo.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' hoy';

  @override
  String get skip => 'Omitir';

  @override
  String get send => 'Enviar';

  @override
  String get change => 'cambio';

  @override
  String get services => 'Servicios';

  @override
  String get wallets => 'Carteras';

  @override
  String get security => 'Seguridad';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get networkFee => 'Comisión de red';

  @override
  String get failed => 'Fallido';

  @override
  String get retry => 'Reintentar';

  @override
  String get createWallet => 'Crear cartera';

  @override
  String get dashboards => 'Paneles';

  @override
  String get charts => 'Gráficos';

  @override
  String get history => 'historial';

  @override
  String get transactionDetails => 'Detalles de la transacción';

  @override
  String get date => 'Fecha';

  @override
  String get pending => 'Pendiente';

  @override
  String get origin => 'Origen';

  @override
  String get name => 'Nombre';

  @override
  String get completed => 'Completado';

  @override
  String get instant => 'Instantáneo';

  @override
  String get openSupportChat => 'Abrir chat de soporte';

  @override
  String get paymentId => 'ID del pago';

  @override
  String get welcome => 'Hola,';

  @override
  String get dailyLimit => 'Límite diario';

  @override
  String get recover => 'Recuperar';

  @override
  String get affiliate => 'Afiliado';

  @override
  String get share => 'Compartir';

  @override
  String get copy => 'Copiar';

  @override
  String get silver => 'Plata';

  @override
  String get gold => 'Oro';

  @override
  String get registered => 'Registrado:';

  @override
  String get submit => 'Enviar';

  @override
  String get affiliateCode => 'Código de afiliado';

  @override
  String get close => 'Cerrar';

  @override
  String get insufficientFunds => 'Fondos insuficientes';

  @override
  String get waiting => 'En espera';

  @override
  String get amounts => 'Importes';

  @override
  String get fees => 'Comisiones';

  @override
  String get awaitingPayment => 'Esperando el pago';

  @override
  String get about => 'Acerca de ';

  @override
  String get paymentReceived => 'Pago recibido';

  @override
  String get totalFees => 'Comisiones totales';

  @override
  String get confirmPin => 'Confirmar PIN';

  @override
  String get pinsDoNotMatch => 'Los PIN no coinciden';

  @override
  String get attemptsRemaining => 'intentos restantes';

  @override
  String get support => 'Soporte';

  @override
  String get price => 'Precio: ';

  @override
  String get register => 'Registrarse';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get payments => 'pagos';

  @override
  String get migrate => 'Migrar';

  @override
  String get invalidInput => 'Dato no válido';

  @override
  String get warning => 'Aviso';

  @override
  String get information => 'Información';

  @override
  String get fromAsset => 'Activo de origen';

  @override
  String get toAsset => 'Activo de destino';

  @override
  String get providerFee => 'Comisión del proveedor';

  @override
  String get networkFee2 => 'Comisión de red';

  @override
  String get minAmount => 'Importe mínimo';

  @override
  String get price2 => 'Precio';

  @override
  String get feeRate => 'Tasa de comisión';

  @override
  String get loading => 'Cargando...';

  @override
  String get buy => 'Comprar';

  @override
  String get sell => 'Vender';

  @override
  String get deposit => 'Depositar';

  @override
  String get serviceFee => 'Comisión de servicio';

  @override
  String get store => 'Tienda';

  @override
  String get paymentStatus => 'Estado del pago';

  @override
  String get paid => 'Pagado';

  @override
  String get asset => 'Activo';

  @override
  String get recipient => 'Destinatario';

  @override
  String get confirmation => 'Confirmación';

  @override
  String get transactionId => 'ID de la transacción';

  @override
  String get copied => 'Copiado';

  @override
  String get blocks => 'bloques';

  @override
  String get purchase => 'Compra';

  @override
  String get purchaseBitcoin => 'Comprar Bitcoin';

  @override
  String get next => 'Siguiente';

  @override
  String get accounts => 'Cuentas';

  @override
  String get searchAction => 'Buscar';

  @override
  String get all => 'TODO';

  @override
  String get confirmTransaction => 'Confirmar transacción';

  @override
  String get syncing => 'Sincronizando';

  @override
  String get online => 'En línea';

  @override
  String get offline => 'Sin conexión';

  @override
  String get transactions => 'Transacciones';

  @override
  String get optional => '(Opcional)';

  @override
  String get recipientAddress => 'Dirección del destinatario';

  @override
  String get variation => 'Variación';

  @override
  String get chatWithSupport => 'Hablar con soporte';

  @override
  String get id => 'ID';

  @override
  String get from => 'De';

  @override
  String get to => 'A';

  @override
  String get paymentMethod => 'Método de pago';

  @override
  String get provider => 'Proveedor';

  @override
  String get sync => 'Sincronizar';

  @override
  String get min => 'Mín.';

  @override
  String get max => 'Máx.';

  @override
  String get amountUseMaximum => 'Usar el máximo';

  @override
  String get serviceFee2 => 'Comisión de servicio';

  @override
  String get backupCompleted => 'Copia de seguridad completada';

  @override
  String get waitingForDeposit => 'Esperando el depósito';

  @override
  String get refundInProgress => 'Reembolso en curso';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Caduca el';

  @override
  String get coin => 'Moneda';

  @override
  String get network => 'Red';

  @override
  String get address => 'Dirección';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Comisión de red en USD';

  @override
  String get save => 'Guardar';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get expired => 'Caducado';

  @override
  String get receiveAddress => 'Dirección de recepción';

  @override
  String get mandatory => '(Obligatorio)';

  @override
  String get refreshing => 'Actualizando';

  @override
  String get release => 'Liberar';

  @override
  String get insufficientBalance => 'Saldo insuficiente';

  @override
  String get welcomeBack => 'Hola de nuevo';

  @override
  String get forgotPin2 => '¿Has olvidado el PIN?';

  @override
  String get biometricUnlock => 'Desbloqueo biométrico';

  @override
  String get createAPin => 'Crea un PIN';

  @override
  String get confirmYourPin => 'Confirma tu PIN';

  @override
  String get depositAddress => 'Dirección de depósito';

  @override
  String get rate => 'Tipo';

  @override
  String get marketData => 'Datos de mercado';

  @override
  String get swapInitiated => 'Intercambio iniciado';

  @override
  String get reverse => 'Invertir';

  @override
  String get refunded => 'Reembolsado';

  @override
  String get comment => 'Comentario';

  @override
  String get pleaseEnterAValidAmount => 'Introduce un importe válido';

  @override
  String get usernameUpdatedSuccessfully => '¡Nombre de usuario actualizado!';

  @override
  String get editUsername => 'Editar nombre de usuario';

  @override
  String get editLightningAddress => 'Editar dirección Lightning';

  @override
  String get pleaseEnterAUsername => 'Introduce un nombre de usuario.';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get usernameAlreadyExists => 'Ese nombre de usuario ya existe';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Se ha producido un error. Inténtalo de nuevo.';

  @override
  String get paymentPending => 'Pago pendiente';

  @override
  String get expires => 'Caduca';

  @override
  String get description => 'Descripción';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash del pago';

  @override
  String get sendTx => 'TX de envío';

  @override
  String get verifyBackup => 'Verificar copia de seguridad';

  @override
  String get slow => 'Lenta';

  @override
  String get fast => 'Rápida';

  @override
  String get edit => 'Editar';

  @override
  String get transactionIdCopied => 'ID de la transacción copiado';

  @override
  String get quoting => 'Cotizando';

  @override
  String get valuation => 'Valoración';

  @override
  String get allocation => 'Distribución';

  @override
  String get checking => 'Comprobando...';

  @override
  String get comingSoon2 => 'Próximamente';

  @override
  String get sendTo => 'Enviar a';

  @override
  String get quoteExpired => 'Cotización caducada';

  @override
  String get account => 'Cuenta';

  @override
  String get actionRequired => 'Acción necesaria';

  @override
  String get activeWallet => 'Cartera activa';

  @override
  String get activity => 'Actividad';

  @override
  String get addressCopied => 'Dirección copiada';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      '¡Las direcciones no coinciden! La dirección de tu Jade no coincide.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      '¡Las direcciones no coinciden! La dirección de tu Ledger no coincide.';

  @override
  String get addressVerifiedOnJade => 'Dirección verificada en Jade';

  @override
  String get addressVerifiedOnLedger => 'Dirección verificada en Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Cuando tu dispositivo firme la transacción, escanea el código QR firmado que muestre.';

  @override
  String get appPin => 'PIN de la app';

  @override
  String get appearance => 'Apariencia';

  @override
  String get available => 'Disponible';

  @override
  String get avg => 'Media';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Atrás';

  @override
  String get bitcoinAddress => 'Dirección Bitcoin';

  @override
  String get bitcoinNetwork => 'Red Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning y Spark';

  @override
  String get blockHeight => 'Altura de bloque';

  @override
  String get buys => 'Compras';

  @override
  String get changeUnlockCode => 'Cambiar código de desbloqueo';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Elige qué carteras incluir en el informe.';

  @override
  String get claimDeposit => 'Reclamar depósito';

  @override
  String get clear => 'Borrar';

  @override
  String get confirmClaim => 'Confirmar reclamación';

  @override
  String get connectSign => 'Conectar y firmar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get createdAt => 'Creado el';

  @override
  String get creatingWallet => 'Creando cartera...';

  @override
  String get currentWallet => 'Cartera actual';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String get destinationNetwork => 'Red de destino';

  @override
  String get displayCurrency => 'Moneda de visualización';

  @override
  String get electrumNode => 'Servidor Bitcoin';

  @override
  String get encrypted => 'Cifrado';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Comprueba que el nodo está activo. Un nodo incorrecto puede mostrar saldos incorrectos.';

  @override
  String get enterAmount => 'Introduce un importe.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Introduce una dirección $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Introduce tu PIN en el dispositivo Jade...';

  @override
  String get errorLoadingUtxos => 'No se han podido cargar las monedas';

  @override
  String get errorLoadingData => 'Error al cargar los datos';

  @override
  String get errorLoadingPriceData => 'Error al cargar los precios';

  @override
  String get export => 'Exportar';

  @override
  String get exportPeriod => 'Periodo';

  @override
  String get exportPeriodAllTime => 'Todo';

  @override
  String get exportPeriodThisYear => 'Este año';

  @override
  String get exportPeriodLastYear => 'El año pasado';

  @override
  String get exportPeriodLast90Days => 'Últimos 90 días';

  @override
  String get exportOrientationOnly =>
      'Este informe es solo orientativo. No es un documento fiscal y puede estar incompleto o contener errores.';

  @override
  String get exportActivitySubtitle =>
      'Informe PDF u hoja de cálculo CSV de la actividad de tu cartera, Invertir y Predicciones';

  @override
  String get exportTransactionsSheetTitle => 'Exportar transacciones';

  @override
  String get exported => 'Exportado';

  @override
  String get failedToGetAddress => 'No se ha podido obtener la dirección';

  @override
  String get failedToLoadUtxos => 'No se han podido cargar las monedas';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Más rápido es más caro. Más lento es más barato, pero tarda más.';

  @override
  String get feeRate2 => 'Tasa de comisión';

  @override
  String get hlMarketInvestCta => 'Invertir';

  @override
  String get financials => 'Finanzas';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get startTaglineLead => 'El cambio empieza ';

  @override
  String get startTaglineAccent => 'por ti.';

  @override
  String get goBack => 'Volver';

  @override
  String get gotIt => 'Entendido';

  @override
  String get howItWorks2 => 'Cómo funciona';

  @override
  String get importSignedFile => 'Importar archivo firmado';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importa el archivo firmado desde tu tarjeta SD.';

  @override
  String get incorrectPin => 'PIN incorrecto';

  @override
  String get inputsOutputs => 'Entradas / Salidas';

  @override
  String get insufficientBalanceForFees =>
      'Saldo insuficiente para las comisiones';

  @override
  String get invalidAddressOrAmount => 'Dirección o importe no válidos';

  @override
  String get liquidity => 'LIQUIDEZ';

  @override
  String get lastUpdated => 'Última actualización';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Último intento. Se borrará la cartera.';

  @override
  String get lightMode => 'Modo claro';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Carga el archivo en tu dispositivo de firma y aprueba la transacción.';

  @override
  String get mustBe6Digits => 'Debe tener 6 dígitos';

  @override
  String get netFlow => 'Flujo neto';

  @override
  String get networkSpeed => 'Velocidad de red';

  @override
  String get feeEstimateUnavailable =>
      'Estimación de comisión no disponible. Reintenta o fija una comisión personalizada.';

  @override
  String get feeRatesStale =>
      'Las comisiones en tiempo real no están disponibles ahora. Estas son estimaciones recientes.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avanzado';

  @override
  String customFeeActive(String rate) {
    return 'Comisión personalizada: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monedas seleccionadas',
      one: '1 moneda seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'A enviar';

  @override
  String get coinSelectionEstimatedFee => 'Comisión estimada';

  @override
  String get coinSelectionEnough =>
      'Suficiente para cubrir el pago y la comisión de red.';

  @override
  String get coinSelectionNotEnough =>
      'Aún no es suficiente. Selecciona más monedas.';

  @override
  String get coinSelectionAutomaticHint =>
      'La selección automática elige las monedas por ti.';

  @override
  String get coinSelectionDrainHint =>
      'Cada moneda seleccionada se enviará entera.';

  @override
  String get noUtxosAvailable => 'No hay monedas disponibles';

  @override
  String get noActiveWalletFound => 'No hay ninguna cartera activa.';

  @override
  String get noPriceDataForThisRange => 'No hay precios para este periodo';

  @override
  String get noResults => 'Sin resultados';

  @override
  String get noTransactionSelected => 'Ninguna transacción seleccionada';

  @override
  String get noTransactionsToExport => 'No hay transacciones para exportar';

  @override
  String get noWalletSelected => 'Ninguna cartera seleccionada';

  @override
  String get nodeId => 'ID del nodo';

  @override
  String get notAvailable => 'No disponible';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Solo se permiten minúsculas, números y \"._-\".';

  @override
  String get out => 'Salida';

  @override
  String get overview => 'Resumen';

  @override
  String get pasteSignedTransactionHere =>
      'Pega aquí la transacción firmada...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Pega abajo la transacción firmada y envíala.';

  @override
  String get pleaseEnterAWalletName => 'Introduce un nombre para la cartera';

  @override
  String get pleaseEnterAnAddress => 'Introduce una dirección.';

  @override
  String get pleaseSetUpYourPinFirst => 'Primero configura tu PIN';

  @override
  String get popular => 'Populares';

  @override
  String get preferences => 'Preferencias';

  @override
  String get preimage => 'Preimagen';

  @override
  String get private => 'Privado';

  @override
  String get receiveBitcoin => 'Recibir Bitcoin';

  @override
  String get refunding => 'Reembolsando';

  @override
  String get refundingDeposit => 'Reembolsando depósito';

  @override
  String get rename => 'Renombrar';

  @override
  String get renameWallet => 'Renombrar cartera';

  @override
  String get requirements => 'Requisitos:';

  @override
  String get scan => 'Escanear';

  @override
  String get scanSignedQr => 'Escanear QR firmado';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get selectADateRange => 'Selecciona un rango de fechas.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Selecciona la palabra correcta para cada posición';

  @override
  String get sells => 'Ventas';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'La transacción firmada no coincide con la original. Envío cancelado por seguridad.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Muestra este código QR a tu dispositivo de firma y deja que escanee todos los fotogramas.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Firma la transacción con tu herramienta o dispositivo externo.';

  @override
  String get sparkTransfer => 'Transferencia Spark';

  @override
  String get split => 'Dividir';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Toca abajo para conectar. Si hace falta, se te pedirá que abras la app Bitcoin.';

  @override
  String get technicalDetails => 'Detalles técnicos';

  @override
  String get timestamp => 'Fecha y hora';

  @override
  String get total => 'Total';

  @override
  String get totalFee => 'Comisión total';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount disponibles';
  }

  @override
  String get trackAddress => 'Seguir dirección';

  @override
  String get trading => 'Invertir';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Enciende tu Jade y activa el Bluetooth.';

  @override
  String get txId => 'ID de Tx';

  @override
  String get unclaimedDeposit => 'Depósito sin reclamar';

  @override
  String get verifyYourBackup => 'Verifica tu copia de seguridad';

  @override
  String get verifyOnJade => 'Verificar en Jade';

  @override
  String get verifyOnLedger => 'Verificar en Ledger';

  @override
  String get verifying => 'Verificando...';

  @override
  String get viewInMempool => 'Ver en Mempool';

  @override
  String get viewOnSparkScan => 'Ver en Spark Scan';

  @override
  String get volume => 'Volumen';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Cartera creada';

  @override
  String get walletName => 'Nombre de la cartera';

  @override
  String get watchOnly => 'Solo lectura';

  @override
  String get withdraw => 'Retirar';

  @override
  String get youReceive => 'Recibes';

  @override
  String get youSend => 'Envías';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predicciones';

  @override
  String get enterPinToContinue => 'Introduce el PIN para continuar';

  @override
  String get verifyYourIdentity => 'Verifica tu identidad';

  @override
  String get restoreSecretsTitle => 'Restaura tus carteras en este móvil';

  @override
  String get restoreSecretsBody =>
      'Por tu seguridad, la clave de tu cartera se queda en tu móvil anterior, así que no se ha transferido con tus datos. Restaura cada cartera para seguir aquí.';

  @override
  String get restoreNeedsRecovery => 'Requiere recuperación';

  @override
  String get restoreWalletRestored => 'Restaurada';

  @override
  String get restoreEnterPhrase => 'Introduce la frase de recuperación';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Estas palabras coinciden con $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Estas palabras son de otra cartera. Revísalas e inténtalo de nuevo.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName no tiene ninguna comprobación guardada. Estas palabras tienen $amount en la red Bitcoin. ¿Usarlas para esta cartera?';
  }

  @override
  String get restoreBalanceUnknown => 'un importe desconocido';

  @override
  String get restoreAddAsNewWallet => 'Añadir como cartera nueva';

  @override
  String get restoreUseLegacyCopy => 'Usar copia de recuperación guardada';

  @override
  String restoreUsePasskey(String account) {
    return 'Usar tu $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute no ha podido restaurar esta cartera con tu $account. Inténtalo de nuevo.';
  }

  @override
  String get restoreUsePhraseInstead => 'Usar tus 12 palabras';

  @override
  String get restoreStartFresh => 'Empezar de cero';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Escribe $word para eliminar todas las carteras de este móvil.';
  }

  @override
  String get restoreStartFreshWord => 'ELIMINAR';

  @override
  String get restoreWalletsAction => 'Restaurar carteras';

  @override
  String get seedUnavailableBanner =>
      'Esta cartera debe restaurarse en este móvil.';

  @override
  String get seedUnavailableAction => 'Restaurar';

  @override
  String get storageUnavailableTitle =>
      'Kute no puede acceder ahora al almacenamiento seguro de tu móvil.';

  @override
  String get storageUnavailableBody =>
      'Tus carteras están a salvo. Inténtalo de nuevo en un momento.';

  @override
  String get storageUnavailableRetry => 'Reintentar';

  @override
  String get pinSheetLocked =>
      'Demasiados PIN incorrectos. Kute está bloqueado por ahora.';

  @override
  String get changePinBlocked =>
      'Kute no puede cambiar tu PIN mientras no se pueda leer una cartera. Inténtalo más tarde.';

  @override
  String get backupDoneDeviceBound =>
      'Tus 12 palabras sirven para restaurar esta cartera en un móvil nuevo. Las copias de seguridad y transferencias del móvil no incluyen la clave de tu cartera.';

  @override
  String get walletsShowQr => 'Mostrar código QR';

  @override
  String get seedHiddenWhileRecording =>
      'Tu frase de recuperación se oculta mientras se graba la pantalla.';

  @override
  String get seedScreenshotWarning =>
      'Has hecho una captura de tu frase de recuperación. Bórrala de tus fotos para proteger tu cartera.';

  @override
  String lockedForTime(String time) {
    return 'Bloqueado durante $time';
  }

  @override
  String get customFee => 'Comisión personalizada';

  @override
  String get setLabel => 'Fijar';

  @override
  String get standard => 'Estándar';

  @override
  String get sendRouteDetails => 'Detalles de la ruta';

  @override
  String get sendRouteDetailsSubtitle => 'Quién mueve el dinero y adónde va';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset en $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      '¿De qué red es esta dirección?';

  @override
  String get sendTapToChoose => 'Toca para elegir';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Esta cartera solo puede enviar Bitcoin.';

  @override
  String get sendWhereTo => '¿A dónde?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Comisión de red $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Este código solo se puede pagar desde tu cartera de gastos.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Esta dirección es de otra red. Elige cuál a continuación.';

  @override
  String get hwUnsignedTransactionCopied => 'Transacción sin firmar copiada';

  @override
  String get hwApproveOnLedger => 'Aprueba en tu Ledger';

  @override
  String get hwApproveOnJade => 'Aprueba en tu Jade';

  @override
  String get hwOtherWaysToSign => 'Otras formas de firmar';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Guarda el archivo de la transacción sin firmar en tu tarjeta SD o en el almacenamiento del dispositivo.';

  @override
  String get hwSaveUnsignedTransaction => 'Guardar transacción sin firmar';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Copia la transacción sin firmar y pégala en tu herramienta de firma.';

  @override
  String get hwCopyUnsignedTransaction => 'Copiar transacción sin firmar';

  @override
  String get hwNerdFormat => 'Formato';

  @override
  String get hwNerdSize => 'Tamaño';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Huella de la cartera';

  @override
  String get hwNerdUnsignedTransaction => 'Transacción sin firmar';

  @override
  String get qrHavingTroubleScanning => '¿Problemas para escanear?';

  @override
  String get qrCouldNotBuild =>
      'No se ha podido generar el código QR de esta transacción.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Esta transacción es demasiado grande para un solo código QR. Cambia a Animado y tu dispositivo de firma escaneará los $count fotogramas por sí solo.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Esta transacción es demasiado grande para un solo código QR. Usa Animado.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'A continuación, la apruebas en tu dispositivo';

  @override
  String get sendPreparingTransaction => 'Preparando la transacción…';

  @override
  String get sendDetectedLightningPayment => 'Pago Lightning';

  @override
  String get sendDetectedLightningAddress => 'Dirección Lightning';

  @override
  String get sendVerifiedByBranta => 'Verificado por Branta';

  @override
  String get sendBrantaTampered =>
      'Branta indica que esta dirección fue sustituida. Compruébala con el destinatario antes de enviar.';

  @override
  String get sendDetectedBitcoinAddress => 'Dirección Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Dirección de la cartera de gastos';

  @override
  String get sendDetectedEthereumStyleAddress => 'Dirección tipo Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Dirección Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet ya aparece con tus otras carteras.';
  }

  @override
  String get sendCouldNotSend =>
      'No se ha podido enviar. No ha salido nada de tu cartera.';

  @override
  String get sendCouldNotComplete =>
      'No se ha podido completar el envío. Revisa tu actividad antes de volver a intentarlo.';

  @override
  String get sendCouldNotEstimateFee =>
      'No se ha podido estimar la comisión. Inténtalo de nuevo.';

  @override
  String get sendCouldNotPrepare =>
      'No se ha podido preparar este pago. Revisa el importe y la dirección e inténtalo de nuevo.';

  @override
  String get scanCouldNotRead =>
      'No se ha podido leer ese código. Inténtalo de nuevo.';

  @override
  String get scanSecretRefused =>
      'Este código parece una frase de recuperación o una clave privada, no una dirección. Mantenlo en privado.';

  @override
  String get walletImportCouldNotImport =>
      'No se ha podido importar esta cartera. Inténtalo de nuevo.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'No se ha podido reclamar esta retirada. Inténtalo de nuevo.';

  @override
  String get hwCouldNotReadSignedFile =>
      'No se ha podido leer ese archivo. Elige el archivo de la transacción firmada e inténtalo de nuevo.';

  @override
  String get hwCouldNotSignWithJade =>
      'No se ha podido firmar con tu Jade. Revisa el dispositivo e inténtalo de nuevo.';

  @override
  String get jadeErrorWrongDevice =>
      'Este Jade no es el vinculado a esta cartera. No se ha firmado nada. Conecta el Jade vinculado o vuelve a vincular este actualizando la huella maestra de la cartera.';

  @override
  String get medium => 'Media';

  @override
  String get claimFeeWarning =>
      'La comisión supera la mitad del valor del depósito';

  @override
  String get claimFeeExceedsDeposit =>
      'La comisión supera el valor del depósito';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Sube';

  @override
  String get downLabel => 'Baja';

  @override
  String get backUpBannerTitle => 'Haz una copia de tu cartera';

  @override
  String get backUpBannerSubtitle => 'Por si pierdes el móvil';

  @override
  String get backUpBannerAction => 'Hacer copia';

  @override
  String get cancelOrder => 'Cancelar orden';

  @override
  String get requestRefund => 'Solicitar reembolso';

  @override
  String get unspent => 'SIN GASTAR';

  @override
  String get scanQrCode => 'Escanear código QR';

  @override
  String get importFile => 'Importar archivo';

  @override
  String get confirmImport => 'Confirmar importación';

  @override
  String get openBitcoinApp => 'Abrir app Bitcoin';

  @override
  String get addWallet => 'Añadir cuenta';

  @override
  String get recoveryPhrase => 'Frase de recuperación';

  @override
  String get qrError => 'Error de QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Método';

  @override
  String get payout => 'Pago';

  @override
  String get maxSlippage => 'Deslizamiento máx.';

  @override
  String get tapToRetry => 'Toca para reintentar';

  @override
  String get resolved => 'Resuelto';

  @override
  String get bid => 'Compra';

  @override
  String get ask => 'Venta';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Error: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Tu Ledger está conectado, pero la app Bitcoin aún no está abierta.\\n\\nAbre la app Bitcoin en tu Ledger y toca Reintentar.';

  @override
  String get selectWalletType => 'Elige el tipo de cartera';

  @override
  String get chooseDeviceForXpub => 'Elige el dispositivo que generó esta xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Conectar con $device por Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Escanea el QR de una dirección Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Busca la dirección Bitcoin que quieres seguir.';

  @override
  String get tapToScanQrCode => 'Toca abajo para escanear el código QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Pegar una dirección Bitcoin del portapapeles';

  @override
  String get searchPredictions => 'Buscar predicciones...';

  @override
  String get labelOptional => 'Etiqueta (opcional)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Conectar Jade';

  @override
  String get connectLedger => 'Conectar Ledger';

  @override
  String get target => 'Objetivo';

  @override
  String get attention => 'Atención';

  @override
  String get sdCard => 'Tarjeta SD';

  @override
  String get utxoDust => 'Polvo';

  @override
  String get coinMapAgeTitle => 'Antigüedad';

  @override
  String get coinMapAgeDay => 'Menos de un día';

  @override
  String get coinMapAgeMonth => 'Menos de un mes';

  @override
  String get coinMapAgeYear => 'Menos de un año';

  @override
  String get coinMapAgeOlder => 'Más de un año';

  @override
  String coinMapDustLegend(String sats) {
    return 'Polvo por debajo de $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Monedas de polvo';

  @override
  String get coinMapSmallCoins => 'Monedas pequeñas';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count m';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count a';
  }

  @override
  String get pinsDoNotMatchRetry => 'No coincide. Vuelve a introducirlo.';

  @override
  String get referrerFriendInvitedYou => 'Te ha invitado un amigo';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Invita a $count amigos más para ganar un $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Vuelve a conectar tu dispositivo';

  @override
  String get restoreAddAddressAgainRow => 'Vuelve a añadir la dirección';

  @override
  String get restoreImportWalletAgainRow => 'Vuelve a importar la cartera';

  @override
  String removeWalletTitle(String name) {
    return '¿Quitar $name de este móvil?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Tus bitcoins se quedan en tu dispositivo. Puedes volver a añadirlo cuando quieras.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute deja de mostrar esta cartera. No se gasta ni se mueve nada.';

  @override
  String get removeWalletTrackedBody =>
      'Kute deja de seguir esta dirección. No se gasta ni se mueve nada.';

  @override
  String get removeWalletHotBody =>
      'Solo podrás recuperarla con su frase de recuperación. Asegúrate de tenerla apuntada.';

  @override
  String get removeWalletPasskeyBody =>
      'Puedes volver a añadirla más tarde con la cuenta con la que la creaste.';

  @override
  String get removeWalletAction => 'Quitar';

  @override
  String get forgotPinTitle => '¿Has olvidado tu PIN?';

  @override
  String get forgotPinBody =>
      'Vuelve a añadirla con tu llave de acceso o tus 12 palabras.';

  @override
  String get forgotPinAction => 'Quitar y empezar de cero';

  @override
  String get walletTypeHardware => 'Cartera hardware';

  @override
  String get walletTypeViewOnly => 'Solo lectura';

  @override
  String get walletTypeTracked => 'Dirección seguida';

  @override
  String get walletTypeBitcoin => 'Cartera Bitcoin';

  @override
  String get walletTypeKute => 'Cartera Kute';

  @override
  String get walletPublicKey => 'Clave pública de la cartera';

  @override
  String get walletPublicKeyShowFull => 'Mostrar clave completa';

  @override
  String get sparkRecoveryNote =>
      'Spark es una capa rápida sobre Bitcoin donde Kute guarda tu saldo. Solo tú lo controlas. Una cartera Bitcoin normal no mostrará este saldo con estas palabras. Para recuperarlo, restáuralas en una cartera compatible con Spark, como Kute, Wallet of Satoshi o Glow de Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nunca compartas estas palabras. Quien las tenga puede llevarse todo lo que hay en esta cartera.';

  @override
  String get viewOnlyWalletTitle => 'Cartera de solo lectura';

  @override
  String get seedWordsViewOnlyNote =>
      'Esta cartera es de solo lectura. Sus claves no están en este móvil, así que no hay frase de recuperación que mostrar.';

  @override
  String get exportCollectingActivity => 'Recopilando tu actividad';

  @override
  String get exportBuildingReport => 'Generando tu informe';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Información de soporte y opciones técnicas';

  @override
  String get settingsServerDefault => 'Predeterminado';

  @override
  String get settingsServerCustom => 'Personalizado';

  @override
  String get settingsServerCustomSubtitle => 'Tu propio servidor';

  @override
  String get settingsMoreServers => 'Más servidores';

  @override
  String get settingsServerAddress => 'Dirección del servidor';

  @override
  String get settingsServerAddressExample =>
      'Por ejemplo electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Introduce una dirección de servidor como electrum.example.com:50002 o una dirección https.';

  @override
  String get importScanQrDescription =>
      'Escanea el código QR que muestra tu dispositivo';

  @override
  String get importFileDescription =>
      'Carga el archivo que exportó tu dispositivo';

  @override
  String get importPasteDescription => 'Pega la clave aquí';

  @override
  String get importPasteHint => 'Pega la clave pública de tu dispositivo';

  @override
  String get importKeyLooksGood => 'Todo correcto';

  @override
  String get importCustomPath => 'Personalizada';

  @override
  String get importWhereIsQr => '¿Dónde encuentro el código QR?';

  @override
  String get scannerKeepInFrame => 'Mantén el código dentro del marco';

  @override
  String get trackAddressPasteHint => 'Pega una dirección Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Puedes seguir esta dirección, pero no puedes enviar desde ella.';

  @override
  String get trackAddressHeroTitle => 'Sigue una dirección Bitcoin';

  @override
  String get trackAddressHeroSubtitle =>
      'Consulta su saldo y su actividad en Kute.';

  @override
  String get settingsBackupAndRecovery => 'Copia de seguridad y recuperación';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Ver tu frase de recuperación';

  @override
  String get recoveryPhraseCopied =>
      'Frase de recuperación copiada. El portapapeles se borra en 60 segundos.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'No se ha podido mostrar la frase de recuperación de $walletName. Inténtalo de nuevo.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'No se ha podido cargar tu frase de recuperación. Inténtalo de nuevo.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Introduce tu PIN para ver la frase de recuperación';

  @override
  String get recoveryPhraseInvalid =>
      'Estas palabras no forman una frase de recuperación válida. Revisa cada palabra e inténtalo de nuevo.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Introduce tu frase de recuperación para recuperar tu cartera.';

  @override
  String get recoveryPhraseSectionLabel => 'Frase de recuperación';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'No se ha encontrado tu cartera. Inténtalo de nuevo o inicia sesión con tus 12 palabras.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'No se ha podido abrir esa cartera. Inténtalo de nuevo o inicia sesión con tus 12 palabras.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'No se ha encontrado ninguna cartera. Inicia sesión con tus 12 palabras.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Desbloquear con $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Configura tu cartera';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute usa $method para proteger tu cartera. No tienes que apuntar nada.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Usar $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Tu acceso se guarda con tu $account. Conserva esa cuenta y podrás volver a entrar desde un móvil nuevo.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'cuenta de Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'cuenta de Google';

  @override
  String get passkeyChoiceCancelled =>
      'Configuración cancelada. No se ha creado nada.';

  @override
  String get passkeyBackupSyncing => 'Sincronizando tu copia de seguridad…';

  @override
  String get passkeyFinishBackupTitle => 'Termina de guardar esta cartera';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Guarda el nombre, nunca tus claves';

  @override
  String get passkeyFinishBackupBody =>
      'Confirma con tu passkey para guardar el nombre de esta cartera y que un móvil nuevo la encuentre. Tus claves nunca se comparten.';

  @override
  String get passkeyFinishBackupFailed =>
      'No se pudo guardar el nombre de esta cartera. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get passkeyCreateNewTitle => 'No se encontró ninguna passkey';

  @override
  String passkeyCreateNewBody(String method) {
    return 'No se creó nada. ¿Crear una nueva passkey para esta billetera con $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Crear una nueva passkey';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'No se ha podido configurar $method. Tu cartera se ha creado con palabras de recuperación.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'huella dactilar';

  @override
  String get biometricFaceUnlock => 'desbloqueo facial';

  @override
  String get confirmationAddressTracked => 'Dirección añadida';

  @override
  String get errorCopyCreateWallet =>
      'No se ha podido crear tu cartera. Inténtalo de nuevo.';

  @override
  String get errorCopySetPin =>
      'No se ha podido guardar tu PIN. Inténtalo de nuevo.';

  @override
  String get errorCopyUnlock =>
      'No se ha podido desbloquear Kute. Inténtalo de nuevo.';

  @override
  String get errorCopyRecoverWallet =>
      'No se ha podido recuperar esta cartera. Revisa las palabras e inténtalo de nuevo.';

  @override
  String get errorCopyImportWallet =>
      'No se ha podido añadir esta cartera. Inténtalo de nuevo.';

  @override
  String get errorCopyTrackAddress =>
      'No se ha podido añadir esta dirección. Inténtalo de nuevo.';

  @override
  String get errorCopyReadFile =>
      'No se ha podido leer ese archivo. Inténtalo de nuevo.';

  @override
  String get errorCopyExport =>
      'No se ha podido generar tu informe. Inténtalo de nuevo.';

  @override
  String get errorCopyChangePin =>
      'No se ha podido actualizar tu PIN. Inténtalo de nuevo.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute no ha podido guardar esta cartera en este móvil. No se ha borrado nada. Inténtalo de nuevo.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Esta ruta no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get pleaseSetUpPINFirst => 'Primero configura tu PIN';

  @override
  String connectingToDevice(String device) {
    return 'Conectando con $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'No se han podido obtener los datos de la cartera.';

  @override
  String get enterPINOnJadeDevice => 'Introduce tu PIN en el Jade...';

  @override
  String get orderCancelled => 'Orden cancelada';

  @override
  String get cannotSellTokenUnavailable =>
      'No se puede vender: ID del token no disponible';

  @override
  String soldShares(String shares, String outcome) {
    return 'Has vendido $shares participaciones de $outcome';
  }

  @override
  String get loadingAccount => 'Cargando tu cuenta...';

  @override
  String get outcomeNotAvailable =>
      'Este resultado aún no está disponible para operar.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Orden enviada: $shares participaciones de $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Operar está restringido en la región en la que parece estar tu conexión a internet. Si no es donde estás, revisa la configuración de tu VPN.';

  @override
  String get ohlcOpen => 'Apertura: ';

  @override
  String get ohlcHigh => 'Máximo: ';

  @override
  String get ohlcLow => 'Mínimo: ';

  @override
  String get ohlcClose => 'Cierre: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Cuéntanos un poco sobre ti';

  @override
  String get betaSurveySubtitle =>
      'Nos ayuda a adaptar Kute a personas como tú. Totalmente opcional.';

  @override
  String get betaSurveyGender => 'GÉNERO';

  @override
  String get betaSurveyMale => 'Hombre';

  @override
  String get betaSurveyFemale => 'Mujer';

  @override
  String get betaSurveyAge => 'FRANJA DE EDAD';

  @override
  String get betaSurveyContinue => 'Continuar';

  @override
  String get betaSurveySkip => 'Saltar este paso';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'El mínimo es $amount por pedido.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'El máximo es $amount por pedido.';
  }

  @override
  String get cashAppWaitingPayment => 'Esperando tu pago';

  @override
  String get cashAppScanInvoice =>
      'O escanea la factura con cualquier cartera Lightning.';

  @override
  String get cashAppCopyInvoice => 'Copiar factura';

  @override
  String get cashAppInvoiceCopied => 'Factura copiada';

  @override
  String get cashAppWaitingForApp => 'Esperando a Cash App';

  @override
  String get cashAppOpenAgain => 'Volver a abrir Cash App';

  @override
  String get cashAppRefundNote =>
      'Si ya has pagado, se te reembolsará el importe.';

  @override
  String get cashAppPaymentWindowEnded => 'Ha terminado el plazo de pago';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Ha terminado el plazo de pago. Comprobando el estado final.';

  @override
  String get cashAppCheckStatus => 'Comprobar estado';

  @override
  String get cashAppCreateNewPurchase => 'Crear nueva compra';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'La compra anterior sigue en Actividad. Cualquier pago ya enviado se seguirá registrando.';

  @override
  String get cashAppCancelPurchase => 'Cancelar compra';

  @override
  String get cashAppCancelPurchaseTitle => '¿Cancelar esta compra?';

  @override
  String get cashAppCancelPurchaseBody =>
      'La factura se elimina de Actividad y ya no se espera nada de ella. Cancela solo si no has enviado el pago en Cash App. Un pago ya enviado llegará igualmente.';

  @override
  String get cashAppKeepPurchase => 'Mantener';

  @override
  String get cashAppPurchaseCancelled => 'Compra cancelada';

  @override
  String get cashAppInvoice => 'Factura de Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin comprado';

  @override
  String get cashAppDollarsPurchased => 'Dólares comprados';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'No se ha podido obtener una dirección de recepción para $name. Inténtalo de nuevo.';
  }

  @override
  String get openCashApp => 'Abrir Cash App';

  @override
  String get purchaseProcessing => 'Procesando tu compra...';

  @override
  String get purchaseFailed => 'La compra ha fallado';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get shareLink => 'Compartir';

  @override
  String get deletePayLink => 'Eliminar';

  @override
  String get receiveInto => 'Recibir en';

  @override
  String get receiveScanOrShareSubtitle =>
      'Escanea o comparte este código para cobrar.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sincronizando tu cartera. La dirección aparecerá en un momento.';

  @override
  String get receiveBeneficiary => 'Beneficiario';

  @override
  String get receiveFailedToGetRate =>
      'No se ha podido obtener el tipo de cambio';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Error de red. Toca para reintentar.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Tu cuenta de Predicciones aún se está configurando. Inténtalo de nuevo en un momento.';

  @override
  String get receiveConnectionFailed => 'Error de conexión.';

  @override
  String get receiveAuthenticationFailed => 'Error de autenticación.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'No se ha podido verificar la dirección en el Jade.';

  @override
  String get receivePickANewHandle =>
      'Elige un nuevo alias que la gente usará para pagarte.';

  @override
  String get receiveQrFormatUnified => 'Unificado';

  @override
  String get receiveQrFormatBitcoinOnly => 'Solo Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Solo Lightning';

  @override
  String get receiveQrCodeLabel => 'Código QR';

  @override
  String get receiveCopyAndPaste => 'Copiar y pegar';

  @override
  String get receiveSigningCancelledOrFailed =>
      'La firma se ha cancelado o ha fallado.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Comprueba que estos datos coinciden con lo que muestra tu dispositivo.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Enviando $amount $unit de Bitcoin a $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      '¿Usas QR PIN? Desbloquea tu Jade aquí primero';

  @override
  String get receiveConnecting => 'Conectando...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Comprueba la dirección y el importe en la pantalla de tu Jade antes de confirmar.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Comprueba la dirección y el importe en la pantalla de tu Ledger antes de confirmar.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Esta solicitud de retirada no tiene saldo disponible.';

  @override
  String get receiveLightningWithdrawal => 'Retirada Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Este enlace de retirada ya se ha usado.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Este enlace de retirada ha caducado.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'No se ha podido contactar con el servicio de retirada. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'No se ha encontrado ningún código QR en esa imagen.';

  @override
  String get receiveCameraUnavailable => 'Cámara no disponible';

  @override
  String get receiveProcessing => 'Procesando...';

  @override
  String get receiveGallery => 'Galería';

  @override
  String get walletsSpendingAccountSection => 'Cuenta de gastos';

  @override
  String get walletsHardwareWalletsSection => 'Carteras físicas';

  @override
  String get walletsWatchAnAddressSection => 'Seguir una dirección';

  @override
  String get walletsBank => 'Banco';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Conexiones bancarias. Próximamente.';

  @override
  String get walletsExchange => 'Exchange';

  @override
  String get walletsExchangeImportComingSoon =>
      'Importar desde exchanges. Próximamente.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Próximamente.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Próximamente.';

  @override
  String get walletsSoon => 'Pronto';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'No hemos podido conectar con tu $device.';
  }

  @override
  String get walletsConnectionFailed => 'Error de conexión';

  @override
  String get walletsAuthenticationFailed => 'Error de autenticación';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Desbloquea tu Jade y ve a Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      '¿Usas QR PIN? Desbloquea tu Jade aquí primero';

  @override
  String get walletsJadeQrAppearScan =>
      'Aparecerá un código QR en la pantalla del Jade. Toca abajo para escanearlo.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'En tu $device, ve a Export Xpub y muestra el código QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Toca abajo para escanear el código QR de tu dispositivo.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Enciende tu Jade y asegúrate de que el Bluetooth está activado.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Toca abajo para conectar. Introduce tu PIN cuando el Jade te lo pida.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Cierra Ledger Live por completo en tu ordenador y en tu móvil.';

  @override
  String get walletsTurnOnUnlockLedger => 'Enciende y desbloquea tu Ledger.';

  @override
  String get walletsAdvanced => 'Avanzado';

  @override
  String get walletsAddressType => 'Tipo de dirección';

  @override
  String get walletsAddressTypeHelper =>
      'La mayoría de las carteras modernas usan Native SegWit. Cámbialo solo si tu dispositivo te lo indica.';

  @override
  String get walletsDerivationPath => 'Ruta de derivación';

  @override
  String get walletsUsingCustomPathWarning =>
      'Usando una ruta personalizada. Asegúrate de que coincide con tu cartera física.';

  @override
  String get walletsConnect => 'Conectar';

  @override
  String get walletsImportXpubExplainer =>
      'Conecta tu dispositivo para importar su clave pública. Kute puede mostrar saldos y recibir fondos mientras tus claves se quedan en el dispositivo.';

  @override
  String get walletsInvalidKeyHint =>
      'Esto aún no parece una clave pública válida';

  @override
  String get walletsInvalidAddressHint =>
      'Esto aún no parece una dirección Bitcoin válida';

  @override
  String get walletsOtherWaysToImport => 'Otras formas de importar';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Enciende tu Jade y desbloquéalo con tu PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Asegúrate de que el Bluetooth está activado en ambos dispositivos.';

  @override
  String get walletsFixKeepJadeClose => 'Mantén el Jade cerca de tu móvil.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Cierra Ledger Live en tu ordenador y en tu móvil.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Desbloquea tu Ledger y abre la app Bitcoin.';

  @override
  String get walletsTryAgain => 'Reintentar';

  @override
  String get walletsSupportedModels => 'Modelos compatibles';

  @override
  String walletsExportWalletToFile(String device) {
    return 'En tu $device, exporta tu cartera a un archivo (tarjeta SD o almacenamiento).';
  }

  @override
  String get walletsTapToImportFile => 'Toca abajo para importar el archivo.';

  @override
  String get walletsTrackedAddress => 'Dirección seguida';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'No hay ninguna frase de recuperación guardada para esta cartera.';

  @override
  String get walletsNoAddressStored =>
      'No hay ninguna dirección guardada para esta cartera.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Se puede compartir. Quien la tenga puede ver el saldo y el historial de esta cartera, pero no gastar.';

  @override
  String get walletsNoXpubStored =>
      'No hay ninguna xpub guardada para esta cartera.';

  @override
  String get walletsXpubSafeToShare =>
      'Se puede compartir con apps de solo lectura. No da acceso para gastar.';

  @override
  String get accountName => 'Nombre de la cuenta';

  @override
  String get walletsCheckingYourDevice => 'Comprobando tu dispositivo…';

  @override
  String get walletsNotAvailableOnDevice =>
      'No disponible en este dispositivo.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'No hay ninguna frase de recuperación que gestionar.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'En su lugar, apuntarás una frase de recuperación de 12 palabras.';

  @override
  String get walletsShown12WordsWarning =>
      'Verás una frase de recuperación de 12 palabras. Quien la tenga puede acceder a tu cartera. Apúntala en un lugar seguro.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Comparte tu código y gana hasta un $rate de lo que Kute gana con los amigos que invites.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Comparte tu código y gana una parte de lo que Kute gana con los amigos que invites.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Uso Kute. Únete con mi enlace y consigue un $discount de descuento en las comisiones de Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Uso Kute. Únete con mi enlace: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Uso Kute. Únete con mi código $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Uso Kute. Únete con mi código $code y consigue un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Confirma la invitación de tu amigo para conseguir un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Confirma la invitación de tu amigo.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Si te ha invitado un amigo, introduce su código para conseguir un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Si te ha invitado un amigo, introduce su código.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Invita a amigos y gana una parte de lo que Kute gana con ellos.';

  @override
  String get accountCouldntLoadEarnData =>
      'No se han podido cargar tus datos de Ganar';

  @override
  String get accountTryAgain => 'Reintentar';

  @override
  String get accountCopyLink => 'Copiar enlace';

  @override
  String get accountLinkCopied => 'Enlace copiado';

  @override
  String get accountCodeCopied => 'Código copiado';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Uso Kute. Únete con mi enlace y consigue un $discount de descuento en las comisiones de Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Uso Kute. Únete con mi código $code y consigue un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String get accountPendingPayout => 'Pago pendiente';

  @override
  String get accountPaidToDate => 'Pagado hasta la fecha';

  @override
  String get accountEarnings => 'Ganancias';

  @override
  String get accountNotEnoughDataYet => 'Aún no hay suficientes datos';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate con $count amigos';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Tus amigos tienen un $discount de descuento en las comisiones de Kute mientras estén contigo.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Gana un $rate de las comisiones de tus amigos';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Ellos tienen un $discount de descuento en las comisiones de Kute';
  }

  @override
  String get referralShareInvite => 'Compartir invitación';

  @override
  String get referralFriendsJoined => 'Amigos registrados';

  @override
  String get referralYourRate => 'Tu porcentaje';

  @override
  String get referralTopRate => 'Tienes el porcentaje máximo';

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
  String get referralStepShare => 'Comparte tu enlace';

  @override
  String get referralStepShareLine => 'Envía tu enlace o código a tus amigos.';

  @override
  String get referralStepJoin => 'Se registran y operan';

  @override
  String referralStepEarn(String rate) {
    return 'Ganas un $rate de sus comisiones';
  }

  @override
  String get accountPayments => 'Pagos';

  @override
  String get accountYourFriends => 'Tus amigos';

  @override
  String accountUserNumber(int number) {
    return 'Usuario n.º $number';
  }

  @override
  String get accountGotAFriendsCode => '¿Tienes el código de un amigo?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Introdúcelo para que tu amigo reciba el crédito y consigue un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Introdúcelo para que tu amigo reciba el crédito.';

  @override
  String get accountCodeHint => 'CÓDIGO';

  @override
  String get accountApplyCode => 'Aplicar código';

  @override
  String accountCodeApplied(String discount) {
    return 'Código aplicado. Ahora tienes un $discount de descuento en las comisiones de Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Código aplicado.';

  @override
  String get accountCodeDoesntExist => 'Ese código no existe.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Ya tienes un código de amigo configurado.';

  @override
  String get accountCodeEntryClosed =>
      'Ya no se pueden introducir códigos pasados 7 días.';

  @override
  String get accountCantUseOwnCode => 'No puedes usar tu propio código.';

  @override
  String get accountSomethingWentWrong =>
      'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String get accountFollowSystemTheme => 'Usar el tema del sistema';

  @override
  String get accountThemeMatchesDevice => 'El tema coincide con tu dispositivo';

  @override
  String get accountPreparingExport => 'Preparando la exportación...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Cargando $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Cartera $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'No se ha podido contactar con $input. Revisa el host y el puerto, o elige un servidor predefinido.';
  }

  @override
  String get accountWallet => 'Cartera';

  @override
  String get accountHardwareWallets => 'Carteras físicas';

  @override
  String get accountWatchOnly => 'Solo lectura';

  @override
  String get accountOpenPositions => 'Posiciones abiertas';

  @override
  String get accountSpendableBalance => 'Saldo disponible';

  @override
  String get betCouldNotLoadTopic =>
      'No se ha podido cargar este tema. Desliza para reintentar.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Ahora mismo no hay mercados abiertos en este tema.';

  @override
  String betMinimumBetIs(String amount) {
    return 'El mínimo es $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Límite';

  @override
  String get betLimitPrice => 'Precio límite';

  @override
  String betMarketPrice(String price) {
    return 'Mercado $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Puede ejecutarse al momento a tu precio o mejor. Las participaciones no ejecutadas quedan en Órdenes abiertas hasta que se ejecuten o se cancelen.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Poner $amount con límite a $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Poner $amount en $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Poner $amount';
  }

  @override
  String get betPredictionPlaced => 'Predicción realizada';

  @override
  String get betCouldNotPlacePrediction =>
      'No se ha podido realizar la predicción';

  @override
  String get betFundsSafeRetryOrClose =>
      'Tus fondos están a salvo. Reintenta o cierra. No hay nada bloqueado.';

  @override
  String get betPlacingOrder => 'Enviando orden';

  @override
  String get betSendingBitcoin => 'Enviando bitcoin';

  @override
  String get betContactingPolymarket => 'Contactando con Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Cambia a tu cartera de gastos';

  @override
  String get betAddSpendingWallet => 'Añade una cartera de gastos';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Las predicciones se hacen desde tu cartera de gastos. Tu cuenta actual es solo de firma y no puede enviar órdenes.';

  @override
  String get betNeedSpendingWallet =>
      'Necesitas una cartera de gastos para hacer predicciones. Las cuentas físicas, de solo lectura y seguidas no pueden firmar órdenes.';

  @override
  String get betSwitchWallet => 'Cambiar de cartera';

  @override
  String get betCreateSpendingWallet => 'Crear cartera de gastos';

  @override
  String betYesPrice(String price) {
    return 'Sí $price';
  }

  @override
  String betNoPrice(String price) {
    return 'No $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Enviando orden...';

  @override
  String get betCurrentValue => 'Valor actual';

  @override
  String betPercentChance(String percent) {
    return '$percent% de probabilidad';
  }

  @override
  String get betShares => 'Participaciones';

  @override
  String get betInvested => 'Invertido';

  @override
  String betEndsDate(String date) {
    return 'Termina el $date';
  }

  @override
  String get betNoHistoryYet => 'Aún no hay historial';

  @override
  String get betClosingConditions => 'Condiciones de cierre';

  @override
  String get betMarketCategory => 'Mercado';

  @override
  String get betLiveUpper => 'EN DIRECTO';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Termina en';

  @override
  String get betYesChance => 'Probabilidad de Sí';

  @override
  String get betAwaitingLiquidity => 'Aún no está abierto';

  @override
  String get betNoPricesYet => 'Aún no hay precios';

  @override
  String get betTapMarketToPredict => 'Toca un mercado para predecir';

  @override
  String get betMarketsSuffix => 'mercados';

  @override
  String get betNo => 'No';

  @override
  String get betDraw => 'Empate';

  @override
  String get bet24hVolume => 'Volumen 24 h';

  @override
  String get betTotalVolume => 'Volumen total';

  @override
  String get betLiquidity => 'Liquidez';

  @override
  String get betMarketInfo => 'Info del mercado';

  @override
  String get betLivestream => 'Directo';

  @override
  String get betAbout => 'Acerca de';

  @override
  String get betResolution => 'Resolución';

  @override
  String get betMarketCreated => 'Mercado creado';

  @override
  String get betTradingIsOpen => 'Se puede operar';

  @override
  String get betTradingActive => 'Operaciones activas';

  @override
  String get betBuyAndSellShares => 'Compra y vende participaciones';

  @override
  String get betMarketCloses => 'Cierre del mercado';

  @override
  String get betDateTbd => 'Fecha por confirmar';

  @override
  String get betWinnersPaid => 'Los ganadores cobran 1,00 \$ por participación';

  @override
  String get betGroupMoneyline => 'Ganador';

  @override
  String get betGroupSpread => 'Hándicap';

  @override
  String get betGroupTotals => 'Más/Menos';

  @override
  String get betGroupProps => 'Otras predicciones';

  @override
  String get betGroupOther => 'Otros';

  @override
  String betLimitSellPlaced(String price) {
    return 'Venta con límite enviada a $price. Sigue las participaciones no ejecutadas en Órdenes abiertas.';
  }

  @override
  String get betPositionSold => 'Posición vendida';

  @override
  String get betCouldNotSell => 'No se ha podido vender';

  @override
  String get betSharesSafeRetryOrClose =>
      'Tus participaciones están a salvo. Reintenta o cierra. No hay nada bloqueado.';

  @override
  String get betSellAt => 'Vender a';

  @override
  String betSharesCount(String count) {
    return '$count participaciones';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Media $avg  ·  Ahora $now';
  }

  @override
  String get betSellingEllipsis => 'Vendiendo...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Vender a $price · límite';
  }

  @override
  String get betPlaceLimit => 'Fijar un precio límite';

  @override
  String get sellNow => 'Vender ahora';

  @override
  String get betPositionCleared => 'Posición eliminada';

  @override
  String get predictDustSellError =>
      'Ya nadie compra este resultado. Cotiza prácticamente a 0 \$, así que estas participaciones no se pueden vender. Cuando el mercado se resuelva, podrás eliminar la posición.';

  @override
  String get betAlreadyClaimedRefreshing => 'Ya reclamado. Actualizando…';

  @override
  String get betClaimNothingHeld =>
      'Ya vendida o reclamada. No queda nada por reclamar en esta predicción.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket aún está registrando este resultado. Tus $amount estarán listos para reclamar en unos minutos.';
  }

  @override
  String get betNoPayout => 'Sin pago';

  @override
  String betClaimAmount(String amount) {
    return 'Reclamar $amount';
  }

  @override
  String get betClearPosition => 'Eliminar posición';

  @override
  String get betOpenOrders => 'Órdenes abiertas';

  @override
  String get betLoadingEllipsis => 'Cargando…';

  @override
  String get betNoRestingOrders =>
      'No hay órdenes pendientes.\nLas órdenes con límite que hagas aparecerán aquí.';

  @override
  String get betCouldNotCancel =>
      'No se ha podido cancelar. Inténtalo de nuevo.';

  @override
  String get betBuyUpper => 'COMPRA';

  @override
  String get betSellUpper => 'VENTA';

  @override
  String get betOrder => 'Orden';

  @override
  String get betLimitPending => 'Límite · pendiente';

  @override
  String betExecutesAt(String price) {
    return 'Se ejecuta a $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Compra cuando el precio baje a $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Compra cuando el precio llegue a $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Vende cuando el precio suba a $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Vende cuando el precio llegue a $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Comprar $count participaciones · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Vender $count participaciones · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% ejecutado, casado en parte';
  }

  @override
  String get betRestingBuyNote =>
      'Pendiente en el libro. No aparecerá en tus posiciones hasta que se ejecute.';

  @override
  String get betRestingSellNote =>
      'Pendiente en el libro. Tus participaciones quedan retenidas hasta que se ejecute.';

  @override
  String get betRoutingToBitcoinWallet => 'Enviando a tu cartera Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'TERMINA $time';
  }

  @override
  String get depositToPickerTitle => 'Depositar en';

  @override
  String get depositPickHowYouWantToPay => 'Elige cómo quieres pagar.';

  @override
  String get homeNavConversionStarted => 'Conversión iniciada';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Dirección Bitcoin, Lightning o Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Desde tu Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Dirección no identificada';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Elige una red en la lista para continuar';

  @override
  String get sendOtherCrypto => 'Otras criptos';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => '¿A dónde debe llegar el dinero?';

  @override
  String get sendWalletChangedMidPrepare =>
      'La cartera ha cambiado durante la preparación. Toca Reintentar para rehacerla con la cartera actual.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Este importe está por debajo del mínimo de la red para una transacción on-chain. Prueba con un importe mayor o elige una comisión más baja.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'No tienes saldo suficiente para cubrir el importe más la comisión de red. Reduce el importe o toca 100% para enviarlo todo.';

  @override
  String get sendFeeChangedTryAgain =>
      'La comisión de red ha cambiado desde que la revisaste. No ha salido nada de tu cartera. Inténtalo de nuevo para ver el nuevo importe.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'La dirección de destino no es válida.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Esta cartera envía Bitcoin on-chain. Cambia a tu cartera de gastos para pagar por Lightning.';

  @override
  String get sendFromPickerTitle => 'Enviar desde';

  @override
  String get sendHowMuchBitcoin => '¿Cuánto Bitcoin?';

  @override
  String get sendHowMuch => '¿Cuánto?';

  @override
  String get sendWhereShouldItLand => '¿A dónde debe llegar?';

  @override
  String get sendReview => 'Revisar';

  @override
  String get sendConfirmTheDetails => 'Confirma los datos.';

  @override
  String get sendSign => 'Firmar';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Firma la transacción en tu dispositivo.';

  @override
  String get sendCalculatingEllipsis => 'Calculando…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Cotización en vivo · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Cotización en vivo · $provider · comisión de $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Disponible · $balance';
  }

  @override
  String get sendEstimatedTime => 'Tiempo estimado';

  @override
  String get sendNetworkSpeed => 'Velocidad de red';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Necesitas ₿$needed · tienes ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Importe demasiado pequeño para un envío on-chain. Aumenta el importe.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'El importe está por debajo del mínimo de la red. Aumenta el importe.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'La dirección de destino no es válida.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Comisión de enrutamiento';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Esta solicitud de pago solo admite Lightning. Cambia a una cartera compatible con Lightning para pagar.';

  @override
  String get sendPasteBitcoinAddress => 'Pegar dirección Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Pega una dirección o @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Esta cartera envía Bitcoin on-chain. Cambia a tu cartera de gastos para pagar por Lightning.';

  @override
  String get sendSendingEllipsis => 'Enviando…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Los fondos salen de tu cartera al instante';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Creando la transacción sin firmar…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'No se ha podido preparar la transacción';

  @override
  String get sendUnknownError => 'Error desconocido';

  @override
  String get sendSendFailed => 'El envío ha fallado';

  @override
  String get sendReadyToSend => 'Listo para enviar';

  @override
  String get sendSteps => 'Pasos';

  @override
  String get sendProgress => 'Progreso';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'No cierres la app mientras termina.';

  @override
  String get activityTracked => 'Seguida';

  @override
  String get activitySignerDevices => 'Dispositivos de firma';

  @override
  String get activityNoAccountsMatchAction =>
      'Ninguna cuenta es compatible con esta acción.';

  @override
  String get activityUtxos => 'Monedas';

  @override
  String get activityBitcoinWaiting => 'Bitcoin en espera';

  @override
  String get activityTapToAddToWallet => 'Toca para añadir a la cartera';

  @override
  String get activityDepositWaiting => 'Depósito en espera';

  @override
  String get activityTapToAddToBalance => 'Toca para añadirlo a tu saldo';

  @override
  String get activityAddingToBalance => 'Añadiéndose a tu saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'Confirmando · $current de 3';
  }

  @override
  String get depositStatusWaitingFee => 'Esperando una comisión más baja';

  @override
  String get depositStatusFailed => 'Aún no se pudo añadir';

  @override
  String get depositAutoAfterConfirmations =>
      'Se añade automáticamente, a menudo en minutos y como muy tarde tras 3 confirmaciones. Desde la primera confirmación quizá puedas reclamarlo antes, con una comisión.';

  @override
  String get activityClaimNowAvailable => 'Ya puedes reclamarlo';

  @override
  String get depositReasonFeeHigh =>
      'La comisión para añadirlo ahora mismo es inusualmente alta. Se añade automáticamente cuando baje, o puedes reclamarlo ahora.';

  @override
  String get depositReasonFailed =>
      'Aún no se pudo añadir. Inténtalo de nuevo.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Reclamar ahora · comisión de $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Comisión por reclamar ahora';

  @override
  String get depositWaitForLowerFee => 'Esperar una comisión más baja';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount está esperando a añadirse a tu saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Confirma una comisión de hasta $fee';
  }

  @override
  String get depositClaimFailedTitle => 'No se pudo añadir tu bitcoin';

  @override
  String get activityAddToWallet => 'Añadir a la cartera';

  @override
  String get activityArriving => 'Llegando';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current de 3 confirmaciones';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current de 3 confirmaciones. Tu bitcoin se podrá usar a la tercera, a menudo antes.';
  }

  @override
  String get activityFeeLimit => 'Límite de comisión';

  @override
  String activityUpToAmount(String amount) {
    return 'Hasta $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Se calcula al añadirlo';

  @override
  String get activityBitcoinAdded => 'Bitcoin añadido a tu cartera';

  @override
  String get activityBitcoinAddedPending =>
      'Puede tardar unos minutos en aparecer en tu saldo.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Añadir este bitcoin requiere una comisión de red de $amount, por encima de tu límite. Sube el límite en Avanzado e inténtalo de nuevo.';
  }

  @override
  String get receiveMoreOptions => 'Más opciones';

  @override
  String get investingTrailingStop => 'Stop dinámico';

  @override
  String get receiveCreateRequest => 'Crear solicitud';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Envía USDC en Polygon. Se convierte a bitcoin cuando llega.';

  @override
  String get receiveSendUsdcOnPolygon => 'Envía USDC en Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'También se acepta USDC puenteado (USDC.e).';

  @override
  String get activityChangeOutput => 'Cambio';

  @override
  String get activityNetworkFee => 'Comisión de red';

  @override
  String get activityOtherOutputs => 'Otros';

  @override
  String get activityNeedsAttention => 'Requiere atención';

  @override
  String get activityStatusCode => 'Código de estado';

  @override
  String get activityNoLongerTracked => 'Ya no se sigue';

  @override
  String get activityLegacyOrderNote =>
      'Kute ya no admite este proveedor, así que esta orden no se actualiza. Los datos muestran el último estado que vio Kute.';

  @override
  String get activityTrackExchange => 'Seguir este intercambio';

  @override
  String get activityViewOnBlockchain => 'Ver en la blockchain';

  @override
  String get searchIdlePrompt => 'Busca transacciones, Predicciones e Invertir';

  @override
  String get searchInvestingMarket => 'Mercado de Invertir';

  @override
  String get searchCryptoMarkets => 'Mercados cripto';

  @override
  String get activitySender => 'Remitente';

  @override
  String get depositAddFailed =>
      'No se ha podido añadir este bitcoin a tu cartera. Inténtalo de nuevo.';

  @override
  String get receiveRequestFailed =>
      'No se ha podido crear la solicitud de pago. Inténtalo de nuevo.';

  @override
  String get receiveDepositAddressFailed =>
      'No se ha podido crear una dirección de depósito. Inténtalo de nuevo.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Otras monedas solo pueden llegar a tu cartera de gastos. Cambia a ella e inténtalo de nuevo.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Esta moneda y red aún no están disponibles para depósitos. Elige otra.';

  @override
  String get activityStables => 'Estables';

  @override
  String get activityBitcoinWallet => 'Cartera Bitcoin';

  @override
  String get activityNoBalancesYet => 'Aún no hay saldos';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monedas',
      one: '1 moneda',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'línea en vivo';

  @override
  String get activityToday => 'Hoy';

  @override
  String get activityYesterday => 'Ayer';

  @override
  String activityRowBought(String name) {
    return 'Comprado · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Vendido · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Ganada · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Perdida · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Predicción · $name';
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
    return 'Reducida · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Liquidada · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'a $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'de $name';
  }

  @override
  String get activityRowDeposit => 'Depósito';

  @override
  String get activityRowWithdraw => 'Retiro';

  @override
  String get activityNoTransactionsYet => 'Aún no hay transacciones';

  @override
  String get activityDollar => 'Dólar';

  @override
  String get activityBlock => 'Bloque';

  @override
  String get activityTxHash => 'Hash de la tx';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Esperando depósito';

  @override
  String get activityDepositReceived => 'Depósito recibido';

  @override
  String get activityApproved => 'Aprobado';

  @override
  String get activityProcessingEllipsis => 'Procesando…';

  @override
  String get usdAccountTab => 'Dólares';

  @override
  String activityFromAmount(String amount) {
    return 'desde $amount';
  }

  @override
  String get activityUnclaimed => 'Sin reclamar';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Tu cartera';

  @override
  String get activityReference => 'Referencia';

  @override
  String get activityDepositNetwork => 'Red de depósito';

  @override
  String get activityReceiveNetwork => 'Red de recepción';

  @override
  String get activityWithdrawalAddress => 'Dirección de retirada';

  @override
  String get activityExchangeId => 'ID del intercambio';

  @override
  String get activityInvoicePaidByCashApp => 'Factura pagada con Cash App';

  @override
  String get activityDeliveredTo => 'Entregado a';

  @override
  String get activityRefundAddress => 'Dirección de reembolso';

  @override
  String get predictionsCryptoMarkets => 'Mercados cripto';

  @override
  String get activitySettling => 'Liquidando';

  @override
  String get activitySettled => 'Liquidada';

  @override
  String activityAmountProfit(String amount) {
    return '$amount de beneficio';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount de pérdida';
  }

  @override
  String get activitySharesLowercase => 'participaciones';

  @override
  String get activityTrade => 'Operación';

  @override
  String get activityOutcome => 'Resultado';

  @override
  String get activityBacked => 'Predicho';

  @override
  String get activityProfit => 'Beneficio';

  @override
  String get activityLoss => 'Pérdida';

  @override
  String get activityValueThen => 'Valor entonces';

  @override
  String get activityChangeSince => 'Cambio desde entonces';

  @override
  String get activityNerdData => 'Datos técnicos';

  @override
  String activityInputIndex(String index) {
    return 'Entrada n.º $index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Salida n.º $index';
  }

  @override
  String get activityOnChainDeposit => 'Depósito on-chain';

  @override
  String get predictOrderBookUnavailable => 'Libro de órdenes no disponible';

  @override
  String predictTradeYes(String price) {
    return 'Operar Sí $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Operar No $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Noticias';

  @override
  String get predictEndDate => 'Fecha de fin';

  @override
  String get predictTbd => 'Por confirmar';

  @override
  String get predictPayoutPerShare => '1,00 \$ / participación';

  @override
  String get predictJustNow => 'ahora mismo';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'hace $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'hace $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'hace $days d';
  }

  @override
  String get predictNoCommentsYet => 'Aún no hay comentarios';

  @override
  String get predictAnonymousUser => 'Anónimo';

  @override
  String get betPlacedJustNow => 'hecha ahora mismo';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'hecha hace $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'hecha hace $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'hecha hace $days d';
  }

  @override
  String get polyChartBought => 'Comprado';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change en $span';
  }

  @override
  String get betTbd => 'Por confirmar';

  @override
  String get betClosed => 'Cerrado';

  @override
  String get betNow => 'Ahora';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'La cartera de Predicciones aún no está lista. Inténtalo de nuevo en un momento.';

  @override
  String get homeNavPredictionsBalance => 'Saldo de Predicciones';

  @override
  String get homeNavMasterFingerprint => 'Huella maestra';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Pega la huella de 8 caracteres de tu cartera física. La encontrarás en los ajustes o en el menú de identidad de tu dispositivo.';

  @override
  String get homeNavDerivationPath => 'Ruta de derivación';

  @override
  String get homeNavEnter8HexCharacters =>
      'Introduce 8 caracteres hexadecimales';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Deben ser exactamente 8 caracteres hexadecimales (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Cuenta bancaria';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Predicciones no disponible aquí';

  @override
  String get hwScanningForDevices => 'Buscando dispositivos...';

  @override
  String get hwNoDevicesFound => 'No se han encontrado dispositivos';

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
    return 'Buscando dispositivos $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'No se han encontrado dispositivos $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Asegúrate de que tu Jade está encendido y con el Bluetooth activado.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Asegúrate de que tu Ledger está desbloqueado y con el Bluetooth activado.';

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
  String get qrSingleCode => 'Un solo código QR';

  @override
  String qrDensityBytes(int bytes) {
    return 'Densidad: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count códigos QR';
  }

  @override
  String get milestones => 'Hitos';

  @override
  String get milestoneFirstSatTitle => 'Tu primer sat';

  @override
  String get milestoneFirstSatSubtitle => 'Has recibido tu primer bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Tu saldo ha superado los 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Tu saldo ha superado los 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Primer pago Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Has pagado por Lightning por primera vez.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Primer depósito en ahorros';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Has hecho tu primer depósito en ahorros.';

  @override
  String get milestoneFirstPredictionTitle => 'Primera predicción';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Has hecho tu primera predicción.';

  @override
  String get milestoneFirstWinTitle => 'Primera predicción ganadora';

  @override
  String get milestoneFirstWinSubtitle => 'Tu primera predicción ha pagado.';

  @override
  String get accountYourCode => 'Tu código';

  @override
  String get revealYourRecoveryPhrase => 'Mostrar tu frase de recuperación';

  @override
  String get recoveryPhraseTitle => 'Frase de recuperación';

  @override
  String get writeTheseDown => 'Apúntalas';

  @override
  String wordsInOrderWarning(int count) {
    return '$count palabras en orden. Quien las tenga controla tu cartera.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'He apuntado mi frase de recuperación.';

  @override
  String get selectWallet => 'Elegir cartera';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'No se ha podido cargar tu frase de recuperación.';

  @override
  String get settingsSupportAndFeedback => 'Ayuda y comentarios';

  @override
  String get settingsRateTheApp => 'Valora la app';

  @override
  String get settingsLeaveAReview => 'Deja una reseña';

  @override
  String get getHelpFromKuteTeam => 'Pide ayuda al equipo de Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Desbloquear con Face ID o Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Compartir datos de uso';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Ayuda a mejorar Kute con datos sobre cómo usas la app';

  @override
  String get settingsPickLightOrDarkBelow => 'Elige claro u oscuro abajo';

  @override
  String get settingsReferralProgram => 'Programa de referidos';

  @override
  String get hubReferrals => 'Referidos';

  @override
  String get hubReferralsSubtitle => 'Invita a amigos';

  @override
  String get hubSupportSubtitle => 'Pide ayuda';

  @override
  String get hubSettingsSubtitle => 'Seguridad y más';

  @override
  String get settingsEarnAShareOfFees =>
      'Gana una parte de lo que Kute gana con tus amigos';

  @override
  String get settingsExportTransactions => 'Exportar transacciones';

  @override
  String get settingsGeneratingReport => 'Generando informe';

  @override
  String get settingsDone => 'Hecho';

  @override
  String get autoLock => 'Bloqueo automático';

  @override
  String get autoLockImmediately => 'Inmediatamente';

  @override
  String get autoLockAfterOneMinute => 'Tras 1 minuto';

  @override
  String get autoLockAfterFiveMinutes => 'Tras 5 minutos';

  @override
  String get changePinEnterCurrent => 'Introduce tu PIN actual';

  @override
  String get changePinCreateNew => 'Crea un PIN de 6 dígitos';

  @override
  String get changePinConfirmNew => 'Confirma tu PIN de 6 dígitos';

  @override
  String get settingsCustomElectrumNode => 'Servidor Bitcoin personalizado';

  @override
  String get maximumClaimFee => 'Comisión máxima de reclamación';

  @override
  String get maximumClaimFeeExplanation =>
      'Fija lo máximo que permites que cueste esta reclamación, en sats. Es un límite de comisión, no una velocidad de confirmación. Si la comisión necesaria es mayor, la reclamación se detendrá.';

  @override
  String get depositActionWalletChanged =>
      'La cartera ha cambiado. Vuelve a abrir el depósito para continuar.';

  @override
  String get depositActionBusy => 'Este depósito ya tiene una acción en curso.';

  @override
  String get depositActionWalletUnavailable =>
      'La cartera no está lista. Desbloquea la app, espera un momento e inténtalo de nuevo.';

  @override
  String get depositActionInvalidDeposit =>
      'No se ha podido leer este depósito. Actualiza e inténtalo de nuevo.';

  @override
  String get depositActionImmature =>
      'Este depósito aún está esperando confirmaciones.';

  @override
  String get depositActionRefundInProgress =>
      'Este depósito ya tiene un reembolso en curso.';

  @override
  String get depositActionInvalidFee =>
      'La comisión máxima de reclamación debe ser mayor que cero y menor que el depósito.';

  @override
  String get depositAlreadyReceived =>
      'Este depósito ya se ha recibido. Actualizando tu saldo.';

  @override
  String get depositNoLongerPending =>
      'Este depósito ya no está pendiente. Actualizando su estado.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Sugerida a partir de la última cotización de $sats sats, con algo de margen.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'La última cotización de reclamación fue de $sats sats, lo que consumiría este depósito. Puedes esperar a que bajen las comisiones o reembolsarlo.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Es posible que tu reclamación se haya enviado. Comprobando el estado del depósito.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin enviado';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Para $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Copia de seguridad hecha';

  @override
  String get confirmationPinUpdated => 'PIN actualizado';

  @override
  String get confirmationWalletRecovered => 'Cartera recuperada';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Enviado a $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Movido a $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Intercambiado a $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Orden ejecutada';

  @override
  String get confirmationWinningsClaimed => 'Ganancias reclamadas';

  @override
  String get guardQuoteRejected =>
      'No hemos podido verificar esta transferencia, así que no se ha enviado nada. Inténtalo de nuevo.';

  @override
  String get guardAmountTooSmall =>
      'Esta transferencia perdería demasiado en comisiones, así que no se ha enviado nada. Prueba con un importe mayor.';

  @override
  String get guardQuoteExpired =>
      'Este precio ha caducado. Revisa el importe actualizado y vuelve a confirmar.';

  @override
  String get guardDepositTermsRejected =>
      'Los depósitos en Invertir no están disponibles ahora mismo. No se ha enviado nada.';

  @override
  String get guardWithdrawDestinationRejected =>
      'No se ha podido verificar esta dirección de retirada, así que no se ha retirado nada.';

  @override
  String get investingAccountNotReady =>
      'Tu cuenta de Invertir aún no está lista. Abre Invertir una vez e inténtalo de nuevo.';

  @override
  String get invalidRecipientNothingSent =>
      'Dirección del destinatario no válida. No se ha enviado nada.';

  @override
  String get walletSessionUnavailable =>
      'No hemos podido verificar tu cartera ahora mismo, así que no se ha enviado nada. Inténtalo de nuevo en un momento.';

  @override
  String get ledgerErrorLocked =>
      'Tu Ledger está bloqueado. Desbloquéalo e inténtalo de nuevo.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Abre la app $app en tu Ledger e inténtalo de nuevo.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Instala la app $app en tu Ledger con Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Actualiza la app $app en tu Ledger con Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Has rechazado la solicitud en tu Ledger. No se ha enviado nada.';

  @override
  String get ledgerErrorDataRejected =>
      'Tu Ledger ha rechazado estos datos. Revisa el tipo de dirección de la cartera o los ajustes de la app en tu Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Esta solicitud es demasiado grande para tu Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Tu Ledger se ha desconectado antes de aprobar. No se ha enviado nada.';

  @override
  String get ledgerErrorWrongDevice =>
      'Este Ledger no corresponde a esta cuenta.';

  @override
  String get ledgerErrorWrongSigner =>
      'La firma de tu Ledger no corresponde a esta cuenta. No se ha enviado nada.';

  @override
  String get ledgerErrorTimeout =>
      'Tu Ledger no ha respondido a tiempo. Inténtalo de nuevo.';

  @override
  String get ledgerErrorBusy =>
      'Tu Ledger aún está procesando otra solicitud. Termínala primero.';

  @override
  String get ledgerErrorPermission =>
      'Permite el acceso Bluetooth a Kute en Ajustes para conectar tu Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Algo ha salido mal con tu Ledger. Inténtalo de nuevo.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Algo ha salido mal con tu Ledger (código $code). Inténtalo de nuevo.';
  }

  @override
  String get ledgerTransportLabel => 'Conectar con';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Asegúrate de que tu Ledger está desbloqueado y conectado con un cable USB.';

  @override
  String get ledgerVenueIconsLabel => 'Funciona con Hyperliquid y Polymarket';

  @override
  String get ledgerConnectTitle => 'Conectar Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Invertir';

  @override
  String get ledgerTabInvestingSemantics => 'Invertir, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predicciones';

  @override
  String get ledgerTabPredictionsSemantics => 'Predicciones, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Usar este Ledger para invertir';

  @override
  String get ledgerPartialLoad => 'Algunos saldos no se han podido cargar';

  @override
  String get ledgerRetry => 'Reintentar';

  @override
  String get ledgerBalanceUnavailable => 'No disponible';

  @override
  String get ledgerInvestCta => 'Conecta el Ledger para invertir';

  @override
  String get ledgerSetupTurnOnCta => 'Activar inversión';

  @override
  String get ledgerSetupTurnedOnTitle => 'Inversión activada';

  @override
  String get ledgerSetupBodyPlain =>
      'Tu Ledger también puede guardar tus cuentas de Invertir y Predicciones. Confírmalo una vez en el dispositivo. Después, cada inversión y predicción necesitará tu aprobación allí.';

  @override
  String get ledgerSetupStepCheck => 'Comprobar este Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Confirmar en el Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Confirma una vez en tu Ledger para ver Invertir y Predicciones aquí. Cada acción seguirá necesitando tu aprobación en el dispositivo.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Primero activa la inversión para este Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Mueve dinero entre el efectivo y tu saldo de inversión.';

  @override
  String get ledgerTransferToInvesting => 'Al saldo de inversión';

  @override
  String get ledgerTransferToCash => 'A efectivo';

  @override
  String get ledgerHlCash => 'Efectivo';

  @override
  String get ledgerHlInvestingBalance => 'Saldo de inversión';

  @override
  String get ledgerActivityMergedShares => 'Participaciones fusionadas';

  @override
  String get ledgerActivitySplitShares => 'Participaciones divididas';

  @override
  String get ledgerFeeFree => 'Gratis';

  @override
  String get ledgerFeeRelayerNote =>
      'El relayer de Kute paga la comisión de red de Polygon. No se descuenta nada de este importe.';

  @override
  String get ledgerHowThisWorks => 'Cómo funciona';

  @override
  String get ledgerFundIntroLine =>
      'Apruebas dos veces en tu Ledger. Los fondos están listos cuando la red confirma, normalmente en menos de una hora.';

  @override
  String get ledgerPmFundIntroLine =>
      'Apruebas dos veces en tu Ledger ahora y una vez más cuando llegue el bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Confirmas la dirección de recepción y la retirada en tu Ledger. El bitcoin llega cuando la red confirma.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Confirma tu dirección Bitcoin de recepción y la retirada en tu Ledger. Sacar dinero de tu saldo de inversión puede requerir una confirmación más.';

  @override
  String get ledgerFundArrivalPlain =>
      'El bitcoin llega a tu Ledger cuando la red confirma.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'El dinero llega como efectivo a tu cuenta de Invertir. Moverlo a tu saldo de inversión es un paso aparte.';

  @override
  String get ledgerArrivesAfterNetwork => 'Llega cuando la red confirma.';

  @override
  String get ledgerSubmitPendingPlain => 'Enviado. Aún lo estamos confirmando.';

  @override
  String get ledgerFundReviewProvider => 'Proveedor';

  @override
  String get ledgerPmFundGasTitlePlain =>
      'Las comisiones de red están cubiertas';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute paga la comisión de red de este paso. La comisión de conversión aparece en la cotización antes de que apruebes.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute paga la comisión de red de este paso.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'El bitcoin llega cuando la red confirma. Puede tardar hasta una hora.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Enviado. Llega cuando la red confirma.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Código de Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avanzado';

  @override
  String get ledgerActivityEmpty => 'Aún no hay actividad';

  @override
  String get ledgerSetupStepSave => 'Guardar la cuenta';

  @override
  String get ledgerSetupCompareAddress =>
      'Compara esta dirección con la de la pantalla de tu Ledger. Aprueba en el dispositivo solo si coinciden.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Las comprobaciones de Bitcoin antes y después confirman que el mismo Ledger y la misma passphrase guardan ambas cuentas.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Posiciones';

  @override
  String get ledgerInvestingEmpty => 'Aún no hay inversiones';

  @override
  String get ledgerSideBuy => 'Compra';

  @override
  String get ledgerSideSell => 'Venta';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size a $price';
  }

  @override
  String get ledgerClaimCta => 'Conecta el Ledger para reclamar';

  @override
  String get ledgerSellCta => 'Conecta el Ledger para vender';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Kute aún no admite esta cuenta de Predicciones. Puedes verla aquí, pero no operar con ella.';

  @override
  String get ledgerPmClaimable => 'Lista para reclamar';

  @override
  String get polyAwaitingResult => 'Terminada · Resultado en unos minutos';

  @override
  String get polyAwaitingWon => 'Has ganado';

  @override
  String get polyAwaitingLost => 'Terminada · Perdida';

  @override
  String get polyAwaitingResultSoon => 'Terminada · Esperando el resultado';

  @override
  String get polyAwaitingWonSoon => 'Has ganado';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Terminada · Resultado en unos $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Terminada · Resultado en unas $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Terminada · Resultado en menos de un minuto';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Has ganado · Lista para reclamar en unos $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Has ganado · Lista para reclamar en unas $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Has ganado · Lista para reclamar en menos de un minuto';

  @override
  String get ledgerSetupTitle => 'Invierte con tu Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Reintentar';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Mantener solo Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Conectando con tu Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Abre la app Bitcoin en tu Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Comprobando la cuenta';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Abre la app Ethereum en tu Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Comprueba la dirección en tu Ledger y aprueba';

  @override
  String get ledgerSetupStepSaving => 'Guardando';

  @override
  String get ledgerAppAuthReason =>
      'Confirma que eres tú para aprobar con tu Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Conecta tu Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Elige cómo se conecta tu Ledger a este móvil.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Cable USB';

  @override
  String get ledgerApprovalScanningTitle => 'Buscando tu Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Enciende tu Ledger, desbloquéalo y mantenlo cerca de tu móvil.';

  @override
  String get ledgerApprovalNoDevices => 'Aún no se ha encontrado ningún Ledger';

  @override
  String get ledgerApprovalScanAgain => 'Buscar de nuevo';

  @override
  String get ledgerApprovalConnectingTitle => 'Conectando';

  @override
  String get ledgerApprovalConnectingBody =>
      'Mantén tu Ledger desbloqueado y cerca.';

  @override
  String get ledgerUnlockStep => 'Desbloquea tu Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Introduce tu PIN en el Ledger y toca Reintentar.';

  @override
  String get ledgerOpenAppStep => 'Abre la app Ethereum en tu Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Confirma en tu Ledger si te pide abrir la app.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Abre la app Ethereum en tu Ledger y toca Reintentar.';

  @override
  String get ledgerInstallAppStep =>
      'Instala la app Ethereum en tu Ledger con Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Actualiza la app Ethereum en tu Ledger con Ledger Live';

  @override
  String get ledgerAppStoreRetryBody => 'Cuando termine, toca Reintentar.';

  @override
  String get ledgerCheckingAccountStep => 'Comprobando la cuenta';

  @override
  String get ledgerCheckingAccountBody =>
      'Comprobando que este Ledger corresponde a esta cuenta.';

  @override
  String get ledgerReviewTitle => 'Revisar';

  @override
  String get ledgerReviewBody =>
      'Revisa los datos. No pasa nada hasta que apruebes en tu Ledger.';

  @override
  String get ledgerReadableNote =>
      'Tu Ledger muestra estos datos. Comprueba que coinciden antes de aprobar.';

  @override
  String get ledgerOpaqueNote =>
      'Tu Ledger muestra un código, no los datos. Revisa los datos aquí antes de aprobar.';

  @override
  String get ledgerApproveStep => 'Aprobar en el Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Revisa la solicitud en tu Ledger y apruébala allí.';

  @override
  String get ledgerSubmittingStep => 'Enviando';

  @override
  String get ledgerSubmittingBody =>
      'Tu Ledger ha aprobado. Enviando la solicitud.';

  @override
  String get ledgerPendingStatus => 'Enviado. Esperando confirmación.';

  @override
  String get ledgerPendingBody =>
      'Puedes cerrar esto. Seguimos comprobando y nunca lo enviamos dos veces.';

  @override
  String get ledgerCheckStatus => 'Comprobar estado';

  @override
  String get ledgerApprovalFailedTitle => 'No completado';

  @override
  String get ledgerApproveAgain => 'Aprobar de nuevo';

  @override
  String get ledgerApprovalClose => 'Cerrar';

  @override
  String get ledgerRejectedAfterSignature =>
      'Has rechazado una solicitud en tu Ledger. Revisa tu actividad antes de volver a intentarlo.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Tu Ledger se ha desconectado después de aprobar. Revisa tu actividad antes de volver a intentarlo.';

  @override
  String get ledgerErrorCheckActivity =>
      'Algo ha salido mal después de que tu Ledger aprobara. Revisa tu actividad antes de volver a intentarlo.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Confirma que eres tú para continuar.';

  @override
  String get ledgerErrorActionBlocked =>
      'Esta acción aún no está disponible para cuentas Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Invertir está restringido en la región en la que parece estar tu conexión a internet. Si no es donde estás, revisa la configuración de tu VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Invertir no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Kute aún no admite esta cuenta de predicciones.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Los datos han cambiado. Revísalos de nuevo antes de aprobar.';

  @override
  String get ledgerErrorNonceRejected =>
      'La solicitud ha caducado antes de aceptarse. Aprueba de nuevo para reintentar.';

  @override
  String get ledgerErrorVenueRejected =>
      'La solicitud no se ha aceptado. No ha cambiado nada en tu cuenta.';

  @override
  String get ledgerPriceUnavailable => 'Precio no disponible';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Disponible: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Acción';

  @override
  String get ledgerSummaryAmount => 'Importe';

  @override
  String get ledgerSummaryMarket => 'Mercado';

  @override
  String get ledgerSummaryOutcome => 'Resultado';

  @override
  String get ledgerSummaryShares => 'Participaciones';

  @override
  String get ledgerSummaryMinProceeds => 'Recibes como mínimo';

  @override
  String get ledgerSummaryDestination => 'Destino';

  @override
  String get ledgerSummaryFrom => 'Desde';

  @override
  String get ledgerSummaryTo => 'A';

  @override
  String get ledgerSummarySide => 'Lado';

  @override
  String get ledgerSummarySize => 'Tamaño';

  @override
  String get ledgerSummaryLeverage => 'Apalancamiento';

  @override
  String get ledgerSummaryPriceType => 'Precio';

  @override
  String get ledgerSummaryLimitPrice => 'Peor precio';

  @override
  String get ledgerSummaryFeeRate => 'Tasa de comisión';

  @override
  String get ledgerSummaryBuilder => 'Destinatario de la comisión';

  @override
  String get ledgerSellSlippageNote =>
      'Vende ya al mejor precio disponible, como máximo un 5% por debajo de la oferta de compra actual.';

  @override
  String get ledgerSellTooSmall =>
      'Este importe es demasiado pequeño para vender.';

  @override
  String get ledgerSold => 'Vendido';

  @override
  String get ledgerClaimTitle => 'Reclamar ganancias';

  @override
  String get ledgerClaimSubtitle => 'Cada reclamación se aprueba en tu Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Las reclamaciones se aprueban de mercado en mercado.';

  @override
  String get ledgerClaimNotReady =>
      'Este resultado aún no es definitivo. Inténtalo de nuevo más tarde.';

  @override
  String get ledgerClaimRowSubmitted => 'Enviada';

  @override
  String get ledgerClaimRowPending => 'En espera';

  @override
  String get ledgerClaimSubmitted =>
      'Reclamación enviada. Los fondos llegan cuando la red confirma.';

  @override
  String get ledgerWithdrawTitle => 'Retirar a Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Envía el efectivo de tus predicciones a tu cuenta Bitcoin del Ledger.';

  @override
  String get ledgerWithdrawDestination => 'Tu cuenta Bitcoin del Ledger';

  @override
  String get ledgerWithdrawCta => 'Conecta el Ledger para retirar';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Primero haz que estos fondos se puedan retirar. Es una aprobación aparte en tu Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Hacer los fondos retirables';

  @override
  String get ledgerWithdrawNotEnough =>
      'No hay suficiente efectivo en esta cuenta para este importe.';

  @override
  String get ledgerUnwrapSummary => 'Hacer los fondos retirables';

  @override
  String get ledgerUnwrapDone => 'Los fondos están listos para retirar';

  @override
  String get ledgerTransferTitle => 'Mover fondos';

  @override
  String get ledgerMoveCta => 'Conecta el Ledger para mover';

  @override
  String get ledgerTransferDone => 'Fondos movidos';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Invertir con un Ledger aún no está disponible. Tu Ledger mostraría un código en lugar de los datos, así que lo mantenemos desactivado por ahora.';

  @override
  String get depositToTrade => 'Deposita para invertir';

  @override
  String get depositToPredict => 'Deposita para predecir';

  @override
  String slipDepositIncoming(String amount) {
    return 'Depósito en camino · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Tu dinero está en camino. Este botón se activa cuando llegue.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tu otra orden aún se está colocando. Podrás colocar esta cuando termine.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tu otra predicción aún se está colocando. Podrás colocar esta cuando termine.';

  @override
  String get slipDepositAddMore => 'Añadir más';

  @override
  String get slipDepositFailedNote =>
      'Tu depósito no se completó. Puedes depositar de nuevo.';

  @override
  String get ledgerOrderStepsNote =>
      'Tu Ledger puede pedir hasta tres aprobaciones: una aprobación única de la comisión, el apalancamiento y la orden.';

  @override
  String get ledgerOrderMarketPrice => 'Mercado';

  @override
  String get ledgerOrderTooSmall =>
      'Este importe está por debajo del tamaño mínimo de orden.';

  @override
  String get ledgerOrderFilled => 'Ejecutada';

  @override
  String get ledgerOrderPlaced => 'Orden enviada';

  @override
  String get ledgerOrderCancelled => 'Orden cancelada';

  @override
  String get ledgerCancelOrderSummary => 'Cancelar orden';

  @override
  String get ledgerCancelOrderCta => 'Conecta el Ledger para cancelar';

  @override
  String get ledgerVerifyAddressTitle => 'Comprueba la dirección en tu Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Tu bitcoin va a esta dirección de $name. Aprueba en tu Ledger solo si muestra la misma dirección.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Dirección de entrega';

  @override
  String get ledgerVerifyAddressButton => 'Verificar en el Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Mira tu Ledger. Aprueba solo si la dirección coincide.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'La dirección de tu Ledger no coincide. No se ha comprado nada.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Esta cuenta Ledger no puede mostrar su dirección. No se ha comprado nada.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Confirma la dirección en tu Ledger para comprar con Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Esta transferencia no está disponible ahora mismo. No se ha enviado nada.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'El mínimo para esta transferencia es $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'El máximo para esta transferencia es $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Este importe está por debajo del mínimo para esta transferencia.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Este importe supera el máximo para esta transferencia.';

  @override
  String get routeAmountLiquidity =>
      'Este importe supera lo que la ruta admite ahora mismo. Prueba con un importe menor.';

  @override
  String get settlementExpiredNothingSent =>
      'Este precio ha caducado antes de enviar nada. No ha salido nada de tu cuenta.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'El precio ha caducado mientras aprobabas en tu Ledger. No se ha enviado nada. Revisa el nuevo precio y vuelve a aprobar.';

  @override
  String get settlementRegistering => 'Enviado. Registrando tu transferencia.';

  @override
  String get settlementFundingUnknownBody =>
      'No hemos podido confirmar si tu transferencia ha salido. Lo estamos comprobando y no la volveremos a enviar.';

  @override
  String get withdrawalStillSettlingBody =>
      'Tu retirada se ha enviado y aún se está liquidando. La estamos siguiendo y no la volveremos a enviar.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Una retirada anterior aún se está liquidando, así que no se ha enviado nada nuevo. Inténtalo de nuevo cuando termine.';

  @override
  String get settlementBlockedPending =>
      'Aún se está comprobando una transferencia anterior en esta ruta. Inténtalo de nuevo cuando se resuelva.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'El precio ha cambiado antes de enviar nada. No ha salido nada de tu cuenta. Vuelve a confirmar para continuar.';

  @override
  String get ledgerFundInvestingTitle => 'Añadir Bitcoin a Invertir';

  @override
  String get ledgerFundInvestingSubtitle => 'Desde tu Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Tu Ledger te pedirá confirmar $count veces: primero la dirección de reembolso y luego la transacción de Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Los fondos no se pueden usar hasta que la red Bitcoin confirme la transacción. Puede tardar una hora o más.';

  @override
  String get ledgerFundAmountLabel => 'Importe a enviar';

  @override
  String get ledgerFundConnectCta => 'Conecta el Ledger para invertir';

  @override
  String get ledgerFundApproveCta => 'Aprobar en el Ledger';

  @override
  String get ledgerFundStepConnect => 'Conecta tu Ledger y abre la app Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Comprueba la dirección de reembolso en tu Ledger y apruébala';

  @override
  String get ledgerFundStepQuote => 'Obteniendo un precio';

  @override
  String get ledgerFundStepPrepare => 'Preparando la transacción';

  @override
  String get ledgerFundStepSign =>
      'Comprueba el importe y la dirección en tu Ledger y aprueba';

  @override
  String get ledgerFundStepBroadcast => 'Enviando a la red Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Dirección de reembolso';

  @override
  String get ledgerFundReviewExpires => 'Precio válido durante';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Comprueba que la dirección y el importe de tu Ledger coinciden con esta pantalla antes de aprobar.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin enviado';

  @override
  String get ledgerFundSentDetail => 'Esperando confirmaciones.';

  @override
  String get ledgerFundInvalidAmount => 'Introduce un importe válido.';

  @override
  String get ledgerFundGenericError =>
      'Algo ha salido mal. No se ha enviado nada. Inténtalo de nuevo.';

  @override
  String get ledgerFundQuoteFailed =>
      'No hemos podido obtener un precio. No se ha enviado nada. Inténtalo de nuevo.';

  @override
  String get ledgerFundBuildFailed =>
      'No hemos podido preparar esta transacción. No se ha enviado nada.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'La transacción firmada no coincide con lo que revisaste. No se ha enviado nada.';

  @override
  String get ledgerFundAddressMismatch =>
      'La dirección de tu Ledger no corresponde a esta cuenta. No se ha enviado nada.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Vuelve a importar este Ledger antes de mover fondos con él.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Esta transferencia no está disponible ahora mismo. No se ha enviado nada.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'No hemos podido confirmar si se ha enviado. Revisa tu cuenta Ledger antes de volver a intentarlo.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Retirar a Bitcoin del Ledger';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Las retiradas a tu Ledger aún no están disponibles.';

  @override
  String get ledgerWithdrawAmountLabel => 'Importe a retirar';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'No se ha podido cargar tu saldo.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Es más de lo que tienes disponible.';

  @override
  String get ledgerWithdrawConnectCta => 'Conecta el Ledger para retirar';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Comprueba la dirección de recepción en tu Ledger y apruébala';

  @override
  String get ledgerWithdrawStepSend => 'Aprueba la transferencia en tu Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Retiras';

  @override
  String get ledgerWithdrawReviewReceive => 'Recibes aproximadamente';

  @override
  String get ledgerWithdrawReviewTo => 'A tu Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Retirada enviada';

  @override
  String get ledgerPmFundExplainerTitle => 'Añadir bitcoin a Predicciones';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Antes de empezar, así funciona con tu Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprobaciones en tu Ledger',
      one: '1 aprobación en tu Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Primero apruebas la transacción de bitcoin. Cuando llegue, apruebas una vez más para que los fondos estén disponibles.';

  @override
  String get ledgerPmFundConfirmationsTitle =>
      'Bitcoin necesita confirmaciones';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Tu bitcoin llega cuando la red lo confirma. Normalmente tarda entre 10 y 60 minutos.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Los fondos no se pueden usar al momento';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Hasta que los hagas disponibles en tu Ledger, los fondos no se pueden usar para predicciones.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Crear mi cuenta de predicciones';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Este Ledger aún no tiene cuenta de predicciones. Kute crea una vinculada a tu Ledger. No hace falta ninguna aprobación ni comisión.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Marca la casilla de arriba para continuar.';

  @override
  String get ledgerPmExplainerContinue => 'Continuar';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Retirar a tu Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Tu efectivo disponible se convierte a bitcoin y se envía a una dirección del Ledger que confirmas en el dispositivo.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Las retiradas a tu Ledger aún no están disponibles.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Las predicciones abiertas se quedan';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Solo se puede retirar el efectivo disponible. Vende o reclama primero una predicción para incluirla.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tienes $count predicciones abiertas. No se pueden retirar. Véndelas o reclámalas primero.',
      one:
          'Tienes 1 predicción abierta. No se puede retirar. Véndela o reclámala primero.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aprobaciones en tu Ledger',
      one: '1 aprobación en tu Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Si parte de tu efectivo está en uso en predicciones, primero apruebas liberarlo. Después apruebas la transferencia.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Tu Ledger muestra un código';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Llega tras las confirmaciones';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin enviado';

  @override
  String get ledgerPmFundSentDetail => 'Esperando confirmaciones.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Conversión enviada';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Tus fondos estarán disponibles cuando la red confirme.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Retirada enviada';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Llega cuando Orchestra y la red confirmen.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Tu Ledger te pide aprobar dos veces ahora: la dirección de reembolso y luego la transacción de bitcoin. Cuando llegue el bitcoin, apruebas una vez más para que los fondos estén disponibles.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Los fondos no se pueden usar para predicciones hasta que el bitcoin se confirme y los hagas disponibles.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Primero se crea tu cuenta de predicciones. No hace falta ninguna aprobación ni comisión.';

  @override
  String get ledgerPmFundConnectCta => 'Conecta el Ledger para continuar';

  @override
  String get ledgerPmFundStepPlan => 'Comprobando tu cuenta de predicciones';

  @override
  String get ledgerPmFundStepQuote =>
      'Comprueba la dirección de reembolso en tu Ledger y apruébala. Después obtenemos un precio.';

  @override
  String get ledgerPmFundReviewAccount => 'Cuenta de predicciones';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Cuando llegue el bitcoin, haz que los fondos estén disponibles en Predicciones con una aprobación más en el Ledger.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Esta cuenta de predicciones no puede recibir fondos de tu Ledger. No se ha enviado nada.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Primero confirma la creación de tu cuenta de predicciones. No se ha enviado nada.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Tu cuenta de predicciones aún se está creando. Inténtalo de nuevo en un minuto. No se ha enviado nada.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Una dirección no corresponde a este Ledger. No se ha enviado nada.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'No hemos podido leer tu cuenta de predicciones. No se ha enviado nada. Inténtalo de nuevo.';

  @override
  String get ledgerPmMakeAvailableCta => 'Hacer disponibles los fondos';

  @override
  String get ledgerPmMakeAvailableTitle => 'Hacer disponibles los fondos';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Usa para predicciones los fondos que han llegado';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Han llegado fondos que aún no se pueden usar para predicciones.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Tu bitcoin ha llegado a tu cuenta de predicciones. Un paso más lo convierte en el efectivo que usan las predicciones.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Tu Ledger te pide aprobar una vez. Muestra un código, no los datos, así que revisa primero el importe aquí.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Importe a hacer disponible';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'No hay fondos recibidos pendientes de hacer disponibles.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Aún estamos comprobando esta conversión. No tienes que volver a aprobarla.';

  @override
  String get settlementOpenLedgerAccount => 'Abrir cuenta Ledger';

  @override
  String get routePausedBody =>
      'Esta acción está en pausa por ahora. Tus saldos y transferencias pendientes no se ven afectados.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID no está disponible ahora mismo. Introduce tu PIN de Kute para continuar.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Tu huella dactilar no está disponible ahora mismo. Introduce tu PIN de Kute para continuar.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID ha cambiado en este móvil. Introduce tu PIN de Kute para continuar.';

  @override
  String get stepUpDetailsChanged =>
      'El importe, el precio o el destino han cambiado después de confirmar. Revisa los datos y vuelve a confirmar.';

  @override
  String get stepUpReviewAgain => 'Revisar de nuevo';

  @override
  String stepUpReasonSend(String amount) {
    return 'Confirma el envío de $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Confirma una predicción de $amount';
  }

  @override
  String get stepUpReasonSell => 'Confirma la venta de tu posición';

  @override
  String stepUpReasonOrder(String market) {
    return 'Confirma tu orden de $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Confirma tu depósito de $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Confirma tu retirada de $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Mostrar tu frase de recuperación';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Cambiar a $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Eliminar esta cartera';

  @override
  String get stepUpReasonBiometrics => 'Cambiar el desbloqueo biométrico';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Esta cartera no tiene copia de seguridad';

  @override
  String get removeWalletNotBackedUpBody =>
      'Si la eliminas sin tus 12 palabras, no podrás recuperarla.';

  @override
  String get removeWalletBackUpFirst => 'Hacer copia primero';

  @override
  String get removeWalletAnyway => 'Eliminar igualmente';

  @override
  String get pendingIntentExpired =>
      'Tu orden en cola ha caducado. Vuelve a confirmarla para enviarla.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Confirma tus $count órdenes de cartera',
      one: 'Confirma tu orden de cartera',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Tu aprobación ha caducado. Vuelve a enviar esta orden.';

  @override
  String get stepUpApprovalExpired =>
      'Tu aprobación ha caducado. Vuelve a confirmar para continuar.';

  @override
  String get feeUiEstimatedFee => 'Comisión estimada';

  @override
  String get feeUiYouReceiveAtLeast => 'Recibes como mínimo';

  @override
  String get feeUiShownBeforeYouConfirm => 'Se muestra antes de confirmar';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Incluida en el importe que recibes';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimación. Las comisiones exactas se muestran antes de confirmar.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Se descuenta del importe que envías.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Comisión de Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Incluye tu descuento de amigo del $discount.';
  }

  @override
  String get feeUiUnavailable => 'No disponible';

  @override
  String get feeUiEnterAnAmount => 'Introduce un importe';

  @override
  String get feeUiCalculating => 'Calculando…';

  @override
  String get feeUiUnavailableRetry => 'No disponible · Reintentar';

  @override
  String get feeUiTotalUnavailable => 'Total no disponible';

  @override
  String get feeUiExchangeFeeEstimate => 'Comisión de cambio estimada';

  @override
  String get feeUiKuteFee => 'Comisión de Kute';

  @override
  String get feeUiPolymarketFee => 'Comisión de Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Importe estimado tras comisiones';

  @override
  String get feeUiConversionFeeEstimate => 'Comisión de conversión estimada';

  @override
  String get feeUiBridgeWithdrawalFee => 'Comisión de retirada del puente';

  @override
  String get feeUiNetworkFee => 'Comisión de red';

  @override
  String get feeUiBitcoinNetworkFee => 'Comisión de la red Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Se muestra en el Ledger antes de firmar';

  @override
  String get feeUiCoveredByRelayer => 'La cubre el relayer';

  @override
  String get feeUiPaidFee => 'Comisión pagada';

  @override
  String get feeUiFeeRebate => 'Reembolso de comisión';

  @override
  String get feeUiPaidTradingFee => 'Comisión de operación pagada';

  @override
  String get feeUiNotReportedInActivity => 'No figura en la actividad';

  @override
  String get feeUiProviderQuote => 'Cotización del proveedor';

  @override
  String get feeUiEntryHistoryUnavailable =>
      'Historial de entrada no disponible';

  @override
  String get feeUiEntryCapitalUnavailable => 'Capital de entrada no disponible';

  @override
  String get feeUiAvailableAfterSelling => 'Disponible tras vender';

  @override
  String get feeUiVsHoldingBitcoin => 'frente a mantener Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Posición frente a mantener Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimación · precios diarios de Bitcoin · antes de comisiones';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Posición actual · precios diarios de Bitcoin en la entrada · antes de comisiones';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Por delante de mantener Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Por detrás de mantener Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Incluida en la conversión. También pueden aplicarse comisiones de red y el diferencial del tipo de cambio.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Si se ejecuta como taker. Las comisiones maker pueden ser menores.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'La comisión final depende del precio de ejecución.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Sobre el valor ejecutado. Las comisiones finales pueden variar. Los reembolsos no se descuentan.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'La comisión de la plataforma varía según el mercado. La comisión de Kute se muestra abajo.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Incluye cualquier comisión de builder de Kute.';

  @override
  String get feeUiTransferFee => 'Comisión de transferencia';

  @override
  String get feeUiNotQuotedByVenue => 'La plataforma no la indica';

  @override
  String get coinLabelHint => 'Ponle un nombre';

  @override
  String get coinBlockHeight => 'Altura de bloque';

  @override
  String get coinsEmptyHint =>
      'Las monedas aparecerán aquí cuando esta cartera se haya sincronizado.';

  @override
  String get coinLabelsLocal =>
      'Las etiquetas se quedan en este dispositivo. Tu frase de recuperación no las restaura.';

  @override
  String get coinLabelInheritedHint =>
      'Déjalo en blanco para usar la etiqueta de la transacción.';

  @override
  String get coinLabelSaveFailed =>
      'No se ha podido guardar la etiqueta. Inténtalo de nuevo.';

  @override
  String get coinAddTransactionLabel => 'Etiquetar transacción';

  @override
  String get coinTransactionLabel => 'Etiqueta de la transacción';

  @override
  String get coinDetails => 'Detalles de la moneda';

  @override
  String get coinAddLabel => 'Etiquetar moneda';

  @override
  String get coinLabel => 'Etiqueta de la moneda';

  @override
  String get coinOutput => 'Salida';

  @override
  String get coinSelection => 'Selección de monedas';

  @override
  String get coinSelectionAutomatic => 'Automática';

  @override
  String get coinSelectionHelp =>
      'Elige las monedas que quieres gastar. Deja todas sin marcar para una selección automática.';

  @override
  String get coinSelectionInsufficient =>
      'Las monedas seleccionadas deben cubrir el pago y la comisión de red.';

  @override
  String get feeUiAddFundsToContinue => 'Añade fondos para continuar';

  @override
  String get feeUiPriceUnavailable => 'Precio no disponible';

  @override
  String get feeUiEstimateUnavailable => 'Estimación no disponible';

  @override
  String get feeUiVariesByMarket => 'Varía según el mercado';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Disponible tras configurar la cuenta';

  @override
  String get feeUiChooseALargerAmount => 'Elige un importe mayor';

  @override
  String get feeUiShownInCashApp => 'Se muestra en Cash App';

  @override
  String get feeUiInsufficientBalance => 'Saldo insuficiente';

  @override
  String get feeUiUpdatingBalance => 'Actualizando saldo';

  @override
  String get feeUiBalanceUnavailable => 'Saldo no disponible';

  @override
  String get walletImportedConfirmation => 'Cartera importada';

  @override
  String get errorCopyGeneric => 'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String get errorCopyOffline =>
      'Parece que no tienes conexión. Revísala e inténtalo de nuevo.';

  @override
  String get errorCopyTimeout => 'Ha tardado demasiado. Inténtalo de nuevo.';

  @override
  String get errorCopyLocked => 'Desbloquea Kute primero e inténtalo de nuevo.';

  @override
  String get errorCopyBusy =>
      'Tu cartera aún se está sincronizando. Inténtalo de nuevo en un momento.';

  @override
  String get errorCopyInsufficientFunds =>
      'No hay fondos suficientes para cubrir este importe y la comisión de red.';

  @override
  String get errorCopyInvalidInput =>
      'Revisa lo que has introducido e inténtalo de nuevo.';

  @override
  String get sendAmountUnitTitle => 'Importe en';

  @override
  String get sendAmountUnitSubtitle =>
      'Elige la unidad en la que quieres escribir el importe.';

  @override
  String get sendUnitSats => 'Bitcoin, en sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dólar estadounidense';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Real brasileño';

  @override
  String get currencyNameGbp => 'Libra esterlina';

  @override
  String get currencyNameChf => 'Franco suizo';

  @override
  String get chartToolTrendLine => 'Línea de tendencia';

  @override
  String get chartToolLevel => 'Nivel horizontal';

  @override
  String get chartToolRay => 'Rayo';

  @override
  String get chartToolRectangle => 'Rectángulo';

  @override
  String get chartToolFibonacci => 'Retroceso de Fibonacci';

  @override
  String get chartToolText => 'Nota de texto';

  @override
  String get chartToolHorizontalRay => 'Rayo horizontal';

  @override
  String get chartToolVerticalLine => 'Línea vertical';

  @override
  String get chartToolExtendedLine => 'Línea extendida';

  @override
  String get chartToolParallelChannel => 'Canal paralelo';

  @override
  String get chartToolLongPosition => 'Posición larga';

  @override
  String get chartToolShortPosition => 'Posición corta';

  @override
  String get chartToolPriceRange => 'Rango de precios';

  @override
  String get chartToolDateRange => 'Rango de fechas';

  @override
  String get chartToolDateAndPriceRange => 'Rango de fechas y precios';

  @override
  String get chartToolsButton => 'Herramientas';

  @override
  String get chartStyleTitle => 'Estilo del gráfico';

  @override
  String get hlAdvancedChart => 'Gráfico avanzado';

  @override
  String get optionAdvancedChartSub => 'Dibujos e indicadores';

  @override
  String get optionAboutMarketSub => 'Estadísticas y libro de órdenes';

  @override
  String get optionAddMarginSub => 'Más lejos de la liquidación';

  @override
  String get optionPositionDetailsSub => 'Tamaño, entrada y financiación';

  @override
  String optionEndsOn(String date) {
    return 'Termina el $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Terminó el $date';
  }

  @override
  String get optionHowItResolves => 'Cómo se resuelve';

  @override
  String get optionViewMarketSub => 'Gráfico y probabilidades';

  @override
  String get optionPredictionDetailsSub => 'Participaciones y precio pagado';

  @override
  String get optionProtectSellSub => 'Vende a tu precio';

  @override
  String get chartStyleCandles => 'Velas';

  @override
  String get chartStyleHollow => 'Velas huecas';

  @override
  String get chartStyleBars => 'Barras';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Línea';

  @override
  String get chartStyleArea => 'Área';

  @override
  String get chartStyleBaseline => 'Línea base';

  @override
  String get chartToolGroupLines => 'Líneas';

  @override
  String get chartToolGroupShapes => 'Formas';

  @override
  String get chartToolGroupPositions => 'Posiciones';

  @override
  String get chartToolGroupMeasure => 'Medir';

  @override
  String get chartToolGroupNotes => 'Notas';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Toca el gráfico para colocar: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Arrastra en el gráfico para dibujar: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Arrastra un punto para ajustar y la línea para moverla.';

  @override
  String get chartHintPickTool =>
      'Elige una herramienta o toca un dibujo para editarlo.';

  @override
  String get chartMoveOrderTitle => 'Mover orden';

  @override
  String get chartMoveOrderCta => 'Mover orden';

  @override
  String chartOrderMoved(String price) {
    return 'Orden movida a $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'No se ha podido mover la orden. Sigue donde estaba.';

  @override
  String get chartUndo => 'Deshacer';

  @override
  String get chartRedo => 'Rehacer';

  @override
  String get chartDelete => 'Eliminar dibujo';

  @override
  String get chartMagnet => 'Ajustar a precios de vela';

  @override
  String get chartNoteHint => 'Añade una nota a este gráfico';

  @override
  String get chartEditNote => 'Editar nota';

  @override
  String get chartNeutralColor => 'Color neutro';

  @override
  String get chartUpColor => 'Verde';

  @override
  String get chartDownColor => 'Rojo';

  @override
  String get chartHighlightColor => 'Ámbar';

  @override
  String get chartVolume => 'Volumen';

  @override
  String get chartLogScale => 'Escala logarítmica';

  @override
  String get chartVwapWindow => 'VWAP de las velas mostradas';

  @override
  String get chartIndicators => 'Indicadores';

  @override
  String get chartInterval => 'Intervalo';

  @override
  String get chartIntervalMinute => '1 minuto';

  @override
  String get chartIntervalMinuteHint => 'Movimientos en vivo';

  @override
  String get chartIntervalFiveMinutes => '5 minutos';

  @override
  String get chartIntervalFiveMinutesHint => 'Oscilaciones de hoy';

  @override
  String get chartIntervalFifteenMinutes => '15 minutos';

  @override
  String get chartIntervalFifteenMinutesHint => 'El último día';

  @override
  String get chartIntervalHour => '1 hora';

  @override
  String get chartIntervalHourHint => 'Los últimos días';

  @override
  String get chartIntervalFourHours => '4 horas';

  @override
  String get chartIntervalFourHoursHint => 'Las últimas semanas';

  @override
  String get chartIntervalDay => '1 día';

  @override
  String get chartIntervalDayHint => 'Los últimos meses';

  @override
  String get chartIntervalWeek => '1 semana';

  @override
  String get chartIntervalWeekHint => 'A largo plazo';

  @override
  String get chartSelectTool => 'Seleccionar y editar dibujos';

  @override
  String get chartStopDrawing => 'Dejar de dibujar';

  @override
  String get chartRemoveAllTitle => 'Eliminar todos los dibujos';

  @override
  String get chartRemoveAllBody =>
      'Se eliminan todos los dibujos de este gráfico. Deshacer los recupera mientras el gráfico siga abierto.';

  @override
  String get chartRemoveAllCta => 'Eliminar todo';

  @override
  String get portfolioPerformanceUnavailable => 'Rendimiento no disponible';

  @override
  String get portfolioStatRealized => 'Ganancias realizadas';

  @override
  String get portfolioStatAmountPredicted => 'Importe en predicciones';

  @override
  String get portfolioStatCount => 'Predicciones';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares participaciones a $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Revisar predicción';

  @override
  String get ledgerBetMaxSpend => 'Gasto máximo';

  @override
  String get ledgerBetMinShares =>
      'Participaciones mínimas antes de comisiones';

  @override
  String get ledgerBetWorstPrice => 'Precio máximo';

  @override
  String get ledgerBetVerifyCash =>
      'Conecta el Ledger para verificar tu saldo de Predicciones y tus órdenes abiertas.';

  @override
  String get ledgerBetCashUnavailable =>
      'No se han podido verificar tu saldo de Predicciones ni tus órdenes abiertas. Inténtalo de nuevo.';

  @override
  String get ledgerBetInsufficientCash =>
      'Esta predicción supera tu efectivo disponible. Deposita o haz disponibles primero los fondos recibidos.';

  @override
  String get ledgerBetPending =>
      'Aún se está confirmando una predicción anterior. Comprueba su estado antes de hacer otra.';

  @override
  String get ledgerBetSubmitted => 'Predicción enviada';

  @override
  String get ledgerBetDetailsChanged =>
      'Los datos del mercado o de la cuenta han cambiado. Vuelve a revisar la predicción.';

  @override
  String get ledgerBetUnavailable =>
      'Esta cuenta Ledger aún no puede hacer predicciones.';

  @override
  String get ledgerBetCheckStatus => 'Comprobar estado de la predicción';

  @override
  String get chartPriceDelayed => 'Precio con retraso';

  @override
  String get chartMaxLeverage => 'Apalancamiento máximo';

  @override
  String get chartInstrument => 'Instrumento';

  @override
  String get chartYourInvestment => 'Tu inversión';

  @override
  String get chartBoughtAt => 'Comprado a';

  @override
  String get chartSoldAt => 'Vendido a';

  @override
  String get chartManage => 'Gestionar';

  @override
  String get chartPositionSize => 'Tamaño de la posición';

  @override
  String get chartLeverage => 'Apalancamiento';

  @override
  String get chartLiquidationPrice => 'Precio de liquidación';

  @override
  String get chartYouHold => 'Tienes';

  @override
  String polyPosIfReaches(String side) {
    return 'Si $side llega a';
  }

  @override
  String get polyPosWorthNow => 'Vale ahora';

  @override
  String get polyPosWorthThen => 'Valdría';

  @override
  String get polyPosNow => 'Ahora';

  @override
  String polyPosIfWins(String side) {
    return 'Si gana $side';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Poner una venta al $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'desde que compraste a $price';
  }

  @override
  String get polyPosDragHint => 'Arrastra la aguja para ver cuánto valdría';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent desde $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tu promedio $price';
  }

  @override
  String get chartNoData => 'No hay datos del gráfico';

  @override
  String get ledgerBetPrepared =>
      'Gasto activado. Revisa tu predicción para continuar.';

  @override
  String get moveAddPredictions => 'Añadir a Predicciones';

  @override
  String get moveAddInvesting => 'Añadir a Invertir';

  @override
  String get moveWithdrawPredictions => 'Retirar de Predicciones';

  @override
  String get moveWithdrawInvesting => 'Retirar de Invertir';

  @override
  String get moveBuyBitcoin => 'Comprar bitcoin';

  @override
  String get dollarDeposit => 'Depósito en Dólares';

  @override
  String get dollarWithdrawal => 'Retirada de dólares';

  @override
  String get moveSellBitcoin => 'Vender bitcoin';

  @override
  String get moveTransfer => 'Mover dinero';

  @override
  String get moveVerb => 'Mover';

  @override
  String get moveToBitcoin => 'Pasar a Bitcoin';

  @override
  String get moveAdd => 'Añadir';

  @override
  String get moveWithdraw => 'Retirar';

  @override
  String get moveBuy => 'Comprar';

  @override
  String get moveSell => 'Vender';

  @override
  String get moveFailure =>
      'No se ha podido completar el movimiento. Comprueba su estado antes de volver a intentarlo.';

  @override
  String get moveInvestingBalance => 'Tu saldo de Invertir';

  @override
  String moveAmountArrived(String amount) {
    return '$amount ha llegado a tu cuenta de gastos';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount enviado a $name. Esperando confirmación.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones',
      one: '1 transacción',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Permitir gasto en predicciones';

  @override
  String get ledgerSummaryContracts => 'Contratos autorizados';

  @override
  String get ledgerPmEnableShareTrading => 'Permitir vender y cobrar';

  @override
  String get feeBitcoinNetwork => 'Red Bitcoin';

  @override
  String get feeLightningNetwork => 'Pago Lightning';

  @override
  String get feePredictions => 'Operaciones de predicciones';

  @override
  String get feeConversion => 'Conversión de moneda';

  @override
  String get feeApp => 'Comisión de la app';

  @override
  String get feeNoHistory => 'No hay comisiones en este periodo';

  @override
  String get feeTotalPaid => 'Comisiones totales';

  @override
  String feeShareOfTotal(String share) {
    return '$share% del total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones',
      one: '1 transacción',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Últimos $count minutos';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Por debajo del tamaño mínimo de orden.';

  @override
  String investingMinimumOrder(String amount) {
    return 'El mínimo es $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Cada orden debe ser de al menos $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return 'Se descontarán $amount de tu saldo de Invertir.';
  }

  @override
  String get investingThinMarket =>
      'Este mercado tiene poca liquidez ahora mismo. Puedes obtener un precio peor que el mostrado.';

  @override
  String get investingFeeApprovalFailed =>
      'La aprobación de la comisión no se ha completado. Inténtalo de nuevo.';

  @override
  String get investingFeeSettingsUnavailable =>
      'No se ha podido verificar la configuración de comisiones de Invertir. Inténtalo de nuevo.';

  @override
  String get investingViewOrders => 'Ver órdenes';

  @override
  String get investingViewPositions => 'Ver posiciones';

  @override
  String get investingBought => 'Comprado';

  @override
  String get investingSold => 'Vendido';

  @override
  String get investingBalanceUpdating =>
      'Tu saldo se actualizará en un momento.';

  @override
  String get investingNoFillConfirmed => 'Ninguna ejecución confirmada';

  @override
  String get investingPartiallyClosed => 'Cerrada en parte';

  @override
  String get investingPositionClosed => 'Posición cerrada';

  @override
  String get investingAmountClosed => 'Importe cerrado';

  @override
  String get investingExitPrice => 'Precio de salida';

  @override
  String get investingProfitBeforeCosts =>
      'Beneficio / pérdida (antes de comisiones y financiación)';

  @override
  String get investingStillOpen => 'Sigue abierta';

  @override
  String get investingOrderAccepted => 'Orden enviada';

  @override
  String get investingCloseOrderAccepted => 'Orden de cierre enviada';

  @override
  String get investingOrderPendingFill =>
      'Tu orden se ha aceptado. Puede ejecutarse con el tiempo. Puedes revisarla o cancelarla en Invertir.';

  @override
  String get investingCurrentPrice => 'Precio actual';

  @override
  String get investingInsufficientBalance =>
      'No tienes saldo suficiente para esta operación.';

  @override
  String get investingTradeRejected =>
      'La plataforma ha rechazado esta solicitud. Revisa tus órdenes antes de volver a intentarlo.';

  @override
  String get investingSubmissionUnknown =>
      'La plataforma no ha confirmado el resultado. Revisa tus órdenes y tu saldo antes de volver a intentarlo.';

  @override
  String get betConfirmingWithVenue => 'Confirmando con Polymarket…';

  @override
  String get investingConfirmingWithExchange =>
      'Confirmando con la plataforma…';

  @override
  String get investingOrderNotPlaced =>
      'Esta orden no se completó. No se realizó nada.';

  @override
  String get investingApprovalExpired =>
      'La aprobación ha caducado. Revisa la operación y vuelve a aprobarla.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute limita el apalancamiento a ${max}x en tu región.';
  }

  @override
  String get investingMarginMode => 'Modo de margen';

  @override
  String get investingCrossMargin => 'Saldo compartido';

  @override
  String get investingIsolatedMargin => 'Saldo separado';

  @override
  String get investingReturnOnInvestment => 'Rentabilidad';

  @override
  String get investingCollateral => 'Garantía';

  @override
  String get investingFundingPaid => 'Financiación pagada';

  @override
  String get investingFundingReceived => 'Financiación recibida';

  @override
  String get investingDepositsUnavailable =>
      'Los depósitos en Invertir no están disponibles temporalmente';

  @override
  String get investingWithdrawalsUnavailable =>
      'Las retiradas de Invertir no están disponibles temporalmente';

  @override
  String get betReceiptCost => 'Coste';

  @override
  String get betReceiptPayout => 'Pago si ganas';

  @override
  String get betReceiptUpdating =>
      'Los importes finales se están actualizando.';

  @override
  String get betViewPrediction => 'Ver predicción';

  @override
  String get betSaleProceeds => 'Importe antes de comisiones';

  @override
  String get betSaleReturn =>
      'Beneficio / pérdida estimado antes de comisiones';

  @override
  String get betAddFundsToPredict => 'Añade fondos para predecir';

  @override
  String get betMarketNotReady =>
      'Este mercado aún no está abierto. Inténtalo de nuevo en un momento.';

  @override
  String get betSaleNoBuyers =>
      'Ahora mismo nadie compra este resultado. Puedes esperar o quedarte con tus participaciones.';

  @override
  String get betSaleTooThin =>
      'No hay suficientes compradores a este precio. Prueba con un importe menor o espera.';

  @override
  String get betSaleBalanceChanged =>
      'Tus participaciones disponibles han cambiado. Actualiza tu posición y vuelve a revisarla.';

  @override
  String get betMarketEndedReview =>
      'Este mercado ha terminado. Actualiza tu posición para ver las acciones disponibles.';

  @override
  String get betApprovalRefresh =>
      'No se ha podido verificar tu aprobación. Vuelve a revisar la acción.';

  @override
  String get betActionNotCompleted =>
      'Esta acción no se ha completado. Revisa tu saldo y tu actividad antes de volver a intentarlo.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Cripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Acciones';

  @override
  String get investingCommodities => 'Materias primas';

  @override
  String get investingIndices => 'Índices';

  @override
  String get investingPrelaunch => 'Prelanzamiento';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Poca liquidez';

  @override
  String get investingStats => 'Estadísticas';

  @override
  String investingAboutMarket(String name) {
    return 'Sobre $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Mantener esto cuesta unos $amount al día al tipo actual.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Al tipo actual, esta posición cobra unos $amount al día, y eso puede convertirse en un coste.';
  }

  @override
  String get investingCancelled => 'Orden cancelada';

  @override
  String get investingAllCancelled => 'Órdenes canceladas';

  @override
  String get investingRecurringStopped => 'Orden detenida';

  @override
  String get investingCancelUnconfirmed =>
      'La cancelación no está confirmada. Revisa tus órdenes abiertas antes de volver a intentarlo.';

  @override
  String get investingOrderType => 'Tipo de orden';

  @override
  String get investingReference => 'Referencia de la orden';

  @override
  String get investingCloseRemainderNote =>
      'Tu saldo se actualizará en un momento. Revisa tus órdenes abiertas por si queda alguna orden de cierre.';

  @override
  String get betSalePending => 'Estado de la venta pendiente';

  @override
  String get betSalePendingDetail =>
      'Aún no hay ninguna ejecución confirmada. Revisa tus posiciones y órdenes abiertas antes de volver a intentarlo.';

  @override
  String get betClaimUpdating =>
      'Reclamación confirmada. El importe abonado se está actualizando.';

  @override
  String get betClaimAdded => 'Añadido a tu saldo de Predicciones.';

  @override
  String get investingCancellationIncomplete =>
      'No se han podido identificar algunas órdenes. No se ha cancelado nada. Actualiza tus órdenes e inténtalo de nuevo.';

  @override
  String get investingOrderCount => 'Órdenes';

  @override
  String get investingCancellationDetails =>
      'Los importes ya ejecutados se quedan en tu cuenta.';

  @override
  String get betPreviousOrderChecked =>
      'Orden anterior comprobada. Revisa tus órdenes y tu saldo antes de continuar.';

  @override
  String get walletPortfolioAction => 'Cartera de inversión';

  @override
  String get seeFullPortfolioAndActivity =>
      'Ver toda la cartera y la actividad';

  @override
  String get walletActionsWalletChanged =>
      'La cartera ha cambiado. Vuelve a abrir el menú de acciones para continuar.';

  @override
  String get ledgerBuilderReviewEach =>
      'Revisa cada predicción en tu Ledger. La configuración o un envío dudoso pausan la cartera de inversión.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Conecta tu Ledger para verificar los fondos disponibles.';

  @override
  String get builderRunPaused =>
      'Cartera de inversión en pausa. Revisa el estado de arriba antes de continuar.';

  @override
  String get builderRunReviewRemaining => 'Revisar las predicciones restantes';

  @override
  String get builderRunSummary => 'Envíos de la cartera de inversión';

  @override
  String get builderOrderStatusPending =>
      'Estado de la orden pendiente. Compruébalo antes de continuar.';

  @override
  String get investingTwapPending =>
      'Puede que tu orden temporizada anterior ya esté en marcha. Las nuevas órdenes temporizadas están bloqueadas hasta conocer su estado. Revisa tu cuenta de Hyperliquid antes de continuar.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'La orden temporizada anterior se aceptó. No se ha enviado ninguna orden nueva. Revisa tu cuenta antes de enviar otra.';

  @override
  String get investingTwapPreviouslyRejected =>
      'La orden temporizada anterior no se aceptó. No se ha enviado ninguna orden nueva. Revisa la orden antes de volver a intentarlo.';

  @override
  String get investingTwapPreviouslyExpired =>
      'El plazo de la orden temporizada anterior ha terminado y su resultado nunca se confirmó. No se ha enviado ninguna orden nueva. Revisa las ejecuciones en tu cuenta de Hyperliquid antes de enviar otra.';

  @override
  String get investingTotal => 'Total de Invertir';

  @override
  String get predictionsTotal => 'Total de Predicciones';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount en órdenes abiertas';
  }

  @override
  String get portfolioTabOpen => 'Abiertas';

  @override
  String get portfolioTabOrders => 'Órdenes';

  @override
  String get portfolioTabStatistics => 'Estadísticas';

  @override
  String get portfolioBalanceDollars => 'Dólares';

  @override
  String get portfolioRebalance => 'Reequilibrar';

  @override
  String get portfolioRebalanceMoving => 'Moviendo a USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Moviendo a USDB… tarda unos minutos';

  @override
  String get portfolioRebalanceHeldOrders => 'Retenido por órdenes abiertas';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Reservado como margen para posiciones abiertas';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Por debajo del mínimo para mover';

  @override
  String get portfolioRebalanceNotNow =>
      'No se pudo mover ahora. Toca Reequilibrar para intentarlo de nuevo.';

  @override
  String get sendMoreThanAvailable => 'Es más de lo que tienes disponible.';

  @override
  String get receiveRequestAmount => 'Pedir importe';

  @override
  String get sendRecentRecipients => 'Recientes';

  @override
  String get sendClipboardAddressFound =>
      'Hay una dirección en el portapapeles. ¿La usas?';

  @override
  String get useIt => 'Usar';

  @override
  String get sendFailedTitle => 'Pago no enviado';

  @override
  String get scannerCameraAccessOff =>
      'El acceso a la cámara está desactivado. Abre Ajustes para permitirlo.';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get sendChooseAccountFirst =>
      'Elige una cuenta disponible antes de enviar.';

  @override
  String get sendWaitForFee =>
      'Espera a la comisión de red y luego revisa el pago.';

  @override
  String get sendFeeEstimateFailed =>
      'No se ha podido estimar la comisión de red.';

  @override
  String get lightningInvoiceMemo => 'Pago a un usuario de Kute';

  @override
  String get sendEstimatedNetworkFee => 'Comisión de red estimada';

  @override
  String get searchInvestmentsHint => 'Buscar inversiones';

  @override
  String get searchPredictionsHint => 'Buscar predicciones';

  @override
  String get assetDollars => 'Dólares';

  @override
  String get moveSourceDollarsSubtitle => 'Paga con tu saldo en Dólares';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Mantén $device cerca y desbloqueado.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Desbloquea tu Jade';

  @override
  String get hwSignUnlockJadeBody => 'Introduce tu PIN en el dispositivo.';

  @override
  String get hwSignReadyTitle => 'Listo para enviar';

  @override
  String get hwSignReadyBody =>
      'Tu dispositivo lo ha firmado. No sale nada de tu cartera hasta que lo envíes.';

  @override
  String get hwSignSendingTitle => 'Enviando tu pago';

  @override
  String get hwSignSendingBody => 'Tarda unos segundos. Mantén la app abierta.';

  @override
  String get usdSendTitle => 'Enviar dólares';

  @override
  String get usdSendPickCoin =>
      'Elige qué recibe. Tus dólares se convierten al salir.';

  @override
  String get usdSendAddressHint => 'Pega la dirección del destinatario';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'No es una dirección de $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Los destinos aún se están cargando. Inténtalo de nuevo en un momento.';

  @override
  String get usdSendDestinationsUnavailable =>
      'No hay destinos disponibles ahora mismo. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String usdSendMinimum(String amount) {
    return 'Lo mínimo que puedes enviar es $amount.';
  }

  @override
  String get usdSendNotEnough => 'No tienes tantos dólares.';

  @override
  String get usdSendFailed =>
      'No se ha podido enviar. Tus dólares no se han movido.';

  @override
  String get receiveOneOffTag => 'un pago';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Caduca en $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Los depósitos tardíos pueden recibir otro precio.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      '¿Moneda o red incorrecta? Tu dinero podría perderse.';

  @override
  String get receiveOneOffNewAddress => 'Obtener una dirección nueva';

  @override
  String get usdFlowStepCoin => 'Elige una moneda';

  @override
  String get usdSendAmountSubtitle => '¿Cuántos dólares envías?';

  @override
  String get usdReceiveTitle => 'Recibir dólares';

  @override
  String get usdReceivePickCoin => 'Elige qué te envían. Llega a tus dólares.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Las monedas aún se están cargando. Inténtalo de nuevo en un momento.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'No hay monedas disponibles ahora mismo. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get usdReceiveShareStep => 'Comparte esto';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Envía solo $asset en $network a esta dirección.';
  }

  @override
  String get usdReceiveCreating => 'Configurando tu dirección.';

  @override
  String get receiveAlsoAccepts => 'También acepta';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Las monedas aún se están cargando. Inténtalo de nuevo en un momento.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Elige qué te envían. Llega como bitcoin.';

  @override
  String get receivePickNetwork => '¿Qué red?';

  @override
  String get betAdvancedSale => 'Venta avanzada';

  @override
  String get betSaleStatusChecked => 'Estado de la venta comprobado';

  @override
  String get betSaleStatusCheckedDetail =>
      'Revisa tus posiciones y órdenes abiertas para ver cómo ha quedado la venta.';

  @override
  String get betSoldConfirming => 'Vendido · confirmando';

  @override
  String get betSaleNotMatched =>
      'No quedaban compradores a tu precio, así que no se vendió nada. Tus participaciones están a salvo.';

  @override
  String get betSaleFailedOnChain =>
      'La venta se emparejó, pero no se completó en la red. Tus participaciones siguen siendo tuyas.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Vendidas $sold de $total participaciones a $price. $remaining participaciones siguen a la venta a tu precio.';
  }

  @override
  String get betSaleSettlingNote =>
      'Liquidándose en la red. Tu saldo se actualizará en un momento.';

  @override
  String get betPlacingPrediction => 'Realizando predicción…';

  @override
  String get betMatchedConfirming => 'Emparejada · confirmando';

  @override
  String get betSettingUpWallet => 'Configurando tu billetera de predicciones…';

  @override
  String get betSetupSlow =>
      'Tu cuenta de Predicciones aún se está configurando. Puede tardar un minuto. Inténtalo de nuevo en breve.';

  @override
  String get betSetupFailed =>
      'Tu cuenta de Predicciones no pudo terminar de configurarse. Tu dinero está a salvo. Inténtalo de nuevo.';

  @override
  String get betVenueBalanceRefused =>
      'No hay suficiente saldo o autorización para este mercado. Tu dinero está a salvo. Prueba con un importe menor.';

  @override
  String get betVenueSettling =>
      'Polymarket aún está liquidando una operación anterior en tu saldo. Tu dinero está a salvo. Inténtalo de nuevo en un momento.';

  @override
  String get betDepositStillConverting =>
      'Tu depósito aún se está preparando para usarse. Inténtalo de nuevo en un momento.';

  @override
  String get betPreviousStillPlacing =>
      'Tu última predicción aún se está colocando. Comprueba su estado en un momento.';

  @override
  String get betApprovingSpend => 'Aprobando…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Compradas $bought de $total participaciones a $price. No había más vendedores a tu precio, así que el resto no se compró.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Vendidas $sold de $total participaciones a $price. No había más compradores a tu precio, así que el resto no se vendió.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Compradas $bought de $total participaciones a $price. El resto espera a tu precio en Órdenes abiertas.';
  }

  @override
  String get betBuyNotMatched =>
      'No quedaban vendedores a tu precio, así que no se compró nada. No se ha gastado tu dinero.';

  @override
  String get betBuyFailedOnChain =>
      'La predicción se emparejó, pero no se completó en la red. No se ha gastado tu dinero.';

  @override
  String get sendAlsoSendsTo => 'También envía a';

  @override
  String get ledgerSellOrderType => 'Tipo de orden';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Estas condiciones son fijas. Tu Ledger revisa y firma exactamente esta orden.';

  @override
  String get betSharesToSell => 'Participaciones a vender';

  @override
  String get betPricePerShare => 'Precio por participación';

  @override
  String get betOrderDuration => 'Duración';

  @override
  String get betUntilCanceled => 'Hasta cancelar';

  @override
  String get advancedFillsNow => 'Se ejecuta ya';

  @override
  String get advancedRests => 'Espera en el libro';

  @override
  String get betLimitOrderFilled => 'Orden límite ejecutada';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Compradas $shares participaciones de $outcome a $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Elige un precio en pasos de $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Elige un precio de $low a $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'La orden más pequeña aquí es de $count participaciones.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count participaciones en órdenes abiertas';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Solo $count participaciones están libres para vender. El resto está en tus órdenes abiertas.';
  }

  @override
  String get ordersCancelAllTitle => '¿Cancelar todas las órdenes?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esto elimina $count órdenes abiertas:',
      one: 'Esto elimina 1 orden abierta:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Mantener órdenes';

  @override
  String get betOrderTypeRow => 'Tipo de orden';

  @override
  String get betReservedRow => 'Reservado';

  @override
  String get betProceedsToPredictions => 'A Predicciones';

  @override
  String get betYourPosition => 'Tu posición';

  @override
  String get betAdvancedSaleSellingAll => 'Vendiendo toda tu posición';

  @override
  String get moveWithdrawDestinationHint =>
      'Elige qué llega a tu cuenta de gastos.';

  @override
  String get moveDestDollarsSubtitle => 'A tu saldo en Dólares';

  @override
  String get moveConversionOngoing => 'Conversión en curso';

  @override
  String get quotedReceiveExpired =>
      'Esta dirección ha caducado. No envíes otro pago. Revisa Actividad si ya has pagado.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Recibirás aproximadamente $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tu cuenta ha cambiado. Cierra esto y empieza de nuevo.';

  @override
  String get onetimeRefundAddressTitle => 'Dirección de devolución';

  @override
  String get optionalLabel => 'Opcional';

  @override
  String get quotedReceiveReturnsTo => 'Se devuelve a';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Devuelto a $address en $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Confirma la retirada de $amount, con hasta $fee de comisión de red. Cargo máximo: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'No se ha podido comprobar la comisión de activación de red. Inténtalo de nuevo.';

  @override
  String get errorCopyActivationFeeChanged =>
      'La comisión de activación de red ha cambiado. Vuelve a revisar esta retirada.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Deja 1 USDC disponible para la comisión de activación de red e inténtalo de nuevo.';

  @override
  String get salProgressPreparing => 'Preparando tu respuesta…';

  @override
  String get salProgressReading => 'Leyendo tu pregunta…';

  @override
  String get salProgressConnecting => 'Atando cabos…';

  @override
  String get salProgressWriting => 'Poniéndolo en palabras…';

  @override
  String get salProgressChecking => 'Comprobando los datos…';

  @override
  String get receiveOwnRefundAddress =>
      'Usa una dirección de tu propia cartera que no requiera memo ni etiqueta para los reembolsos.';

  @override
  String get standingDepositsRefund => 'Solicitar reembolso';

  @override
  String get standingDepositsRefundRequested =>
      'Reembolso solicitado. Aún no se ha enviado.';

  @override
  String get standingDepositsRefundNote =>
      'Devuelve este depósito a una dirección que controles en la red de origen. Pueden aplicarse comisiones de red.';

  @override
  String get standingDepositsOperatorRefund =>
      'Este depósito necesita la ayuda del proveedor para devolverse.';

  @override
  String get standingDepositsUnknownRefund =>
      'Se está comprobando el estado del reembolso. No envíes otra solicitud.';

  @override
  String get activityNeedsReturn => 'Requiere devolución';

  @override
  String get activityReturnRequested => 'Devolución solicitada';

  @override
  String get betOrderAcceptedPendingFill =>
      'Orden aceptada. Revisa tus posiciones y órdenes abiertas para ver la ejecución.';

  @override
  String get betAccountUnavailable =>
      'No se ha podido verificar tu cuenta de Predicciones. Actualiza Predicciones e inténtalo de nuevo.';

  @override
  String get betConnectionUnavailable =>
      'No se ha podido contactar con Polymarket. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get betConnectionSlowNotSent =>
      'Tu conexión es lenta y esta orden no se ha enviado.';

  @override
  String get betFeesUnavailable =>
      'No se han podido verificar las comisiones de operación. Actualiza la estimación e inténtalo de nuevo.';

  @override
  String get betMarketUnavailable =>
      'Este mercado no está listo para aceptar esta orden. Actualiza el mercado e inténtalo de nuevo.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket ha rechazado el formato de la orden. No se ha enviado ninguna orden.';

  @override
  String get betBuyLiquidityUnavailable =>
      'No hay suficientes participaciones disponibles a este precio. Prueba con un importe menor o espera.';

  @override
  String get betSideMismatchStopped =>
      'La orden no coincidía con el lado que elegiste, así que no se colocó nada. Revisa tu elección e inténtalo de nuevo.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Ahora se pueden comprar hasta $amount a este precio. No se compró nada. Prueba con esa cantidad o menos.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'El precio subió a $price, por encima de tu límite de $limit, así que no se compró nada. Inténtalo de nuevo al nuevo precio.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Hasta $price por acción';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Reintentar a $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'El precio bajó a $price, por debajo de tu límite de $limit, así que no se vendió nada. Inténtalo de nuevo al nuevo precio.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Invertir y Predicciones';

  @override
  String get walletsEvmKey => 'Clave de Invertir y Predicciones';

  @override
  String get walletsInvestingAccount => 'Cuenta de Invertir';

  @override
  String get walletsInvestingAccountNote =>
      'Tus fondos de Invertir en Hyperliquid están en esta dirección. Es la dirección de tu clave de Invertir y Predicciones. Se puede compartir. No da acceso a tus fondos.';

  @override
  String get walletsPredictionsWallet => 'Cartera de Predicciones';

  @override
  String get walletsPredictionsWalletNote =>
      'Tus fondos de Predicciones están en esta cartera inteligente en Polymarket, controlada por tu clave de Invertir y Predicciones. Se puede compartir. No da acceso a tus fondos.';

  @override
  String get walletsEvmNotSetUp => 'Aún no configurada';

  @override
  String get walletsEvmFormatStandard => 'Formato estándar';

  @override
  String get walletsEvmFormatLegacy => 'Formato anterior';

  @override
  String get walletsPrivateKey => 'Clave privada';

  @override
  String get walletsPrivateKeyWarning =>
      'Quien tenga esta clave controla tus fondos de Invertir y Predicciones. No la compartas nunca.';

  @override
  String get walletsShowPrivateKey => 'Mostrar clave';

  @override
  String get walletsPrivateKeyCopied =>
      'Clave copiada. El portapapeles se borra en 60 segundos.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'No se ha podido leer esta clave. Inténtalo de nuevo.';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsNotificationsOn => 'Activadas';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Desactivadas · Toca para activar';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Desactivadas · Actívalas en los Ajustes del dispositivo';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Activa las notificaciones de Kute en la app Ajustes de tu dispositivo.';

  @override
  String get buyUnavailableTitle => 'Compra no disponible';

  @override
  String get buyUnavailableBody =>
      'No hay proveedores de compra disponibles en este momento.';

  @override
  String get capabilityComingSoon => 'Próximamente.';

  @override
  String get capabilityRegionRestricted =>
      'Esta función está restringida en la región en la que parece estar tu conexión a internet. Si no es donde estás, revisa la configuración de tu VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Actualiza Kute a la última versión para usar esta función.';

  @override
  String get capabilityDeviceRestricted =>
      'Esta función no está disponible en este dispositivo.';

  @override
  String get capabilityAccountRestricted =>
      'Esta función aún no está disponible para tu cuenta.';

  @override
  String get capabilityCountryUnknown =>
      'No se ha podido verificar tu región con Kute. Inténtalo de nuevo.';

  @override
  String get capabilityPolicyUnavailable =>
      'No se ha podido comprobar la disponibilidad con Kute. Inténtalo de nuevo.';

  @override
  String get capabilityOfflineGrace =>
      'No se puede conectar con Kute ahora mismo. Esto sigue disponible según tu última comprobación.';

  @override
  String get capabilityUnavailable =>
      'Esta función no está disponible en Kute en este momento.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'El apalancamiento superior a ${maxLeverage}x no está disponible en tu región.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider está restringido en la región en la que parece estar tu conexión a internet. Si no es donde estás, revisa la configuración de tu VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'No se ha podido verificar la disponibilidad con $provider. Inténtalo de nuevo.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Operar no está disponible en tu región.';

  @override
  String get gateNotAvailableFromConnection =>
      'No disponible desde esta conexión';

  @override
  String get gatePredictionsUnavailable => 'Predicciones no disponible';

  @override
  String get gateInvestingUnavailable => 'Invertir no disponible';

  @override
  String get capabilityRegionTitle => 'No disponible en tu región';

  @override
  String get capabilityNotAvailableNow => 'No disponible en este momento';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'No disponible en $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Si no es donde estás, revisa la configuración de tu VPN.';

  @override
  String get checkConnection => 'Comprobar conexión';

  @override
  String get gateUnavailableTitle => 'No disponible';

  @override
  String get ledgerInvestingUnavailable =>
      'Invertir con Ledger no está disponible en este momento.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predicciones con Ledger no está disponible en este momento.';

  @override
  String get salActionUnavailable => 'Esa acción no está disponible.';

  @override
  String get salPredictionMarketUnavailable =>
      'Este mercado de predicciones no está disponible.';

  @override
  String get salMarketUnavailable => 'Este mercado no está disponible.';

  @override
  String get salOpenFromOrder =>
      'Abre Preguntar a Sal desde la orden para usar ese control.';

  @override
  String get salCouldNotOpenMarket =>
      'No se ha podido abrir ese mercado. Inténtalo de nuevo.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Formato de dirección no compatible o no válido';

  @override
  String get errorCopyDepositTermsChanged =>
      'Las condiciones del depósito han cambiado. Inténtalo de nuevo.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Las condiciones del depósito reutilizable han cambiado. Usa una dirección de depósito de un solo uso.';

  @override
  String get errorCopyFeesUnavailable =>
      'No se han podido cargar las comisiones. Inténtalo de nuevo.';

  @override
  String get errorCopyWalletNameLength =>
      'Introduce un nombre de cartera de hasta 60 caracteres.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Elige un tipo de dirección Bitcoin compatible.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Introduce una frase de recuperación de 12 palabras válida.';

  @override
  String get feeUiEstimatedFees => 'Comisiones estimadas';

  @override
  String get feeUiNetworkActivation => 'Activación de red';

  @override
  String get feeUiNetworkActivationUpTo => 'Activación de red (hasta)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Configuración de comisiones no disponible';

  @override
  String get fillExecutionPrice => 'Precio de ejecución';

  @override
  String get fillDirection => 'Dirección';

  @override
  String get fillId => 'ID de ejecución';

  @override
  String get ledgerTotalWithdrawal => 'Retirada total';

  @override
  String get hlFillLiquidated => 'Posición liquidada';

  @override
  String get hlFillBoughtAsset => 'Activo comprado';

  @override
  String get hlFillSoldAsset => 'Activo vendido';

  @override
  String get hlFillOpened => 'Posición abierta';

  @override
  String get hlFillClosed => 'Posición cerrada';

  @override
  String get hlFillReversed => 'Posición invertida';

  @override
  String get hlFillAdded => 'Añadido a la posición';

  @override
  String get hlFillReduced => 'Posición reducida';

  @override
  String get hlFillTradeFilled => 'Operación ejecutada';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificaciones nuevas',
      one: '1 notificación nueva',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Tus notificaciones';

  @override
  String get notificationsLoadFailedRetry =>
      'No se han podido cargar las notificaciones. Reintentar';

  @override
  String get notificationsEmpty =>
      'Aquí aparecen las predicciones liquidadas y las operaciones cerradas.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'No se han podido actualizar las operaciones. Reintentar';

  @override
  String poweredByProvider(String provider) {
    return 'Con tecnología de $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Estamos trabajando para traer $title a Kute. ¡Muy pronto!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount llegando · depósito en proceso';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount saliendo · retirada en proceso';
  }

  @override
  String get btcPredictPriceToBeat => 'Precio a superar';

  @override
  String get liveBadge => 'En directo';

  @override
  String get addWalletCreateNew => 'Crear cartera nueva';

  @override
  String get addWalletCreateNewSubtitle =>
      'Configuración al instante para el día a día.';

  @override
  String get addWalletRecover => 'Recuperar cartera';

  @override
  String get addWalletRecoverSubtitle =>
      'Restaura con 12/24 palabras de recuperación.';

  @override
  String get addWalletSeedSignerSubtitle => 'Firmador aislado hecho por ti';

  @override
  String get addWalletKruxSubtitle => 'Firmador aislado de código abierto';

  @override
  String get addWalletOther => 'Otra cartera';

  @override
  String get addWalletOtherSubtitle => 'Código QR, archivo o pegar';

  @override
  String get addWalletTrackSubtitle =>
      'Sigue cualquier dirección Bitcoin (solo lectura).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importar $device';
  }

  @override
  String get addWalletImportWallet => 'Importar cartera';

  @override
  String get btcSetupSubtitle =>
      'Crea una cartera nueva o restaura una que ya tengas.';

  @override
  String get btcSetupCreateSubtitle =>
      'Una cartera aparte con una nueva frase de recuperación de 12 palabras.';

  @override
  String get btcSetupRecoverTitle => 'Recuperar con 12 palabras';

  @override
  String get btcSetupRecoverSubtitle =>
      'Restaura tu cartera Bitcoin con su frase de recuperación.';

  @override
  String get btcSetupUnlockFirst =>
      'Desbloquea Kute antes de añadir una cartera.';

  @override
  String get btcSetupCreateFailed =>
      'No se ha podido crear la cartera Bitcoin. Revisa el nombre e inténtalo de nuevo.';

  @override
  String get btcSetupCreateTitle => 'Crear cartera Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Envía y recibe Bitcoin con una frase de recuperación de 12 palabras aparte.';

  @override
  String get btcSetupBackupTitle => 'Guarda tus 12 palabras';

  @override
  String get btcSetupBackupBody =>
      'Apúntalas en un lugar seguro. Las necesitas para recuperar esta cartera.';

  @override
  String get btcSetupCreateOrRecover => 'Crear o recuperar con 12 palabras';

  @override
  String get kuteTagline01 =>
      'El sistema de siempre no se hizo para ti. Así que hemos creado uno nuevo.';

  @override
  String get kuteTagline02 =>
      'Hicieron el dinero complicado. Nosotros lo hemos hecho sencillo.';

  @override
  String get kuteTagline03 => 'No necesitas permiso para crear patrimonio.';

  @override
  String get kuteTagline04 => 'Tu dinero. Tu futuro. Tus reglas.';

  @override
  String get kuteTagline05 => 'Ten un poco hoy. Sé dueño de tu futuro mañana.';

  @override
  String get kuteTagline06 =>
      'Deja de alquilar tu futuro. Empieza a ser su dueño.';

  @override
  String get kuteTagline07 => 'El futuro es de quienes lo construyen.';

  @override
  String get kuteTagline08 => 'No vas tarde. Solo estás empezando.';

  @override
  String get kuteTagline09 => 'Lo grande empieza pequeño.';

  @override
  String get kuteTagline10 => 'Lo más difícil es empezar. Y ya lo has hecho.';

  @override
  String get kuteTagline11 =>
      'Los días mejores no llegan solos. Los estás construyendo tú.';

  @override
  String get kuteTagline12 =>
      'El mejor momento para empezar fue ayer. El segundo mejor es ahora.';

  @override
  String get splashTagline => 'El cambio empieza por ti';

  @override
  String get shareCodeTitle => 'Invita a amigos y ganad juntos';

  @override
  String get shareCodeStartUsing => 'Empieza a usar Kute';

  @override
  String get shareCodeSettingUp => 'Preparando tu código…';

  @override
  String get shareCodeTimedOut =>
      'Tu código se está creando. Lo encontrarás cuando quieras en Ajustes → Programa de referidos.';

  @override
  String get referrerCaptureInvalid =>
      'No hemos podido verificar tu código de invitación. Introdúcelo a mano si tienes uno.';

  @override
  String get referrerCodeNotFound =>
      'No hemos encontrado ese código. Compruébalo con tu amigo.';

  @override
  String get referrerCodeNetwork =>
      'No se ha podido verificar el código. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Invitación de socio $tier';
  }

  @override
  String get referrerGotCode => '¿Tienes el código de un amigo?';

  @override
  String get referrerCodeAdded => 'Código añadido';

  @override
  String get referrerAddLater =>
      'También puedes añadirlo más tarde en Ajustes → Programa de referidos (en un plazo de 7 días).';

  @override
  String get referrerSkip => 'Saltar, no tengo código';

  @override
  String get recoverBtcFailed =>
      'No se ha podido recuperar la cartera Bitcoin. Revisa las 12 palabras e inténtalo de nuevo.';

  @override
  String get recoverOriginalAddressType => 'Tipo de dirección original';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Elige el tipo que usaba la cartera que estás restaurando.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Las direcciones empiezan por $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Creada el $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Encontrada en este dispositivo. Comprueba que el saldo es correcto antes de restaurar.';

  @override
  String get recoverOlderVersionSection =>
      'De una versión anterior en este teléfono';

  @override
  String get recoverOlderVersionWallet => 'Billetera de una versión anterior';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Se abre con el PIN que usaba esa versión';

  @override
  String get recoverOlderVersionIcloud => 'Guardada en el llavero de iCloud';

  @override
  String get recoverOlderVersionEnterPin =>
      'Introduce el PIN que usaba esa versión';

  @override
  String get recoverOlderVersionFailed => 'No se pudo restaurar esta copia.';

  @override
  String get restoreRescueOfferBody =>
      'Aún hay copias de tus billeteras de una versión anterior de Kute en este teléfono. ¿Usarlas en lugar de empezar de cero?';

  @override
  String get restoreRescueOfferConfirm => 'Usar las copias guardadas';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Confirma para abrir $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Crear cartera nueva';

  @override
  String get btcSetupWalletNameHint => 'Nombre de la cartera';

  @override
  String get salControlUnavailable =>
      'Ese control no está disponible en esta pantalla.';

  @override
  String get salChatWith => 'Habla con Sal';

  @override
  String get salUnavailable => 'Sal no está disponible ahora mismo.';

  @override
  String get salDisclaimer =>
      'Información factual generada por IA. No es asesoramiento de inversión.';

  @override
  String get salAskQuestionHint => 'Haz una pregunta';

  @override
  String get salStopResponse => 'Detener respuesta';

  @override
  String get salSendQuestion => 'Enviar pregunta';

  @override
  String get salPrivateDetailsRemoved => 'Datos privados eliminados';

  @override
  String get salPrivateInputBlocked =>
      'Elimina los datos privados, como direcciones de cartera, frases de recuperación, correos electrónicos o importes de tus cuentas, y haz una pregunta general.';

  @override
  String get salAlreadyAccepted =>
      'Esta pregunta ya se había aceptado. No ha consumido otra pregunta de tu cupo diario.';

  @override
  String get salResponseStopped => 'Respuesta detenida.';

  @override
  String get salResponseStoppedEarly => 'Respuesta detenida antes de terminar.';

  @override
  String get salResetNextDaily => 'en el próximo reinicio diario';

  @override
  String salResetAt(String time, String day, String month) {
    return 'a las $time del $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Has usado las preguntas de hoy. Tu cupo se reinicia $reset. Puedes seguir buscando mercados.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'en unos $minutes minutos';
  }

  @override
  String get salRetryInAMinute => 'en un minuto aproximadamente';

  @override
  String get salRetryInAMoment => 'en un momento';

  @override
  String salRateLimited(String when) {
    return 'Has llegado a tu límite de preguntas por ahora. Vuelve a preguntar $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Lo siento, ahora mismo no he podido preparar la respuesta. ¿Puedes reformularla?';

  @override
  String get salStubReceiveLightning =>
      'En Kute, toca Recibir y elige la cartera de gastos. Puedes compartir su dirección Lightning o su QR. Para pedir un importe concreto, abre “Más opciones”, elige “Pedir un importe concreto”, introduce el importe y toca “Crear solicitud”. Comparte la solicitud o el QR con quien te paga. Una cuenta Bitcoin normal, física o de solo lectura recibe on-chain. Elige la cartera de gastos para recibir por Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'En Kute, toca Recibir y elige la cuenta que debe recibir el Bitcoin. Comparte su dirección Bitcoin o su QR con quien te paga. La cartera de gastos también admite Lightning. Una cuenta Bitcoin normal recibe directamente on-chain.';

  @override
  String get salStubSendBuy =>
      'En Kute, toca Recibir para obtener Bitcoin desde otra cartera. Para comprar, toca Compra en Inicio y sigue el proceso de compra con Cash App. Para enviar, toca Enviar, elige la cuenta de origen, introduce el importe y escanea o pega el destinatario en “Enviar a”. Revisa el destino y la comisión y confirma el pago. Las cuentas Bitcoin normales envían on-chain. La cartera de gastos también admite Lightning. Abrir una posición de Invertir sobre bitcoin no pone Bitcoin en una cartera.';

  @override
  String get salStubWallets =>
      'Kute tiene una cartera de gastos para Bitcoin y Lightning. En Añadir cuenta, “Cartera Bitcoin” crea una cuenta on-chain aparte con una nueva frase de recuperación de 12 palabras, o recupera una frase existente. Su copia de seguridad aparece por separado en Frases. Las cuentas de solo lectura siguen Bitcoin sin guardar claves de firma. Mantén en privado todas las palabras de recuperación e introdúcelas solo en la pantalla de recuperación de la cartera, nunca en Sal.';

  @override
  String get salStubLimitOrder =>
      'Una orden con límite fija el precio máximo que pagarás al comprar o el mínimo que aceptarás al vender. Puede ejecutarse en parte o quedarse sin ejecutar si el mercado no llega a ese precio.';

  @override
  String get salStubLeverage =>
      'El apalancamiento crea una exposición mayor que el margen que respalda una posición. Amplifica las ganancias y las pérdidas. Puede producirse una liquidación cuando el margen ya no cumple el requisito de mantenimiento del mercado.';

  @override
  String get salStubFunding =>
      'Los contratos perpetuos no tienen vencimiento. Los pagos de financiación entre posiciones long y short ayudan a mantener el precio del contrato cerca de su precio de referencia. El tipo y quién paga pueden cambiar.';

  @override
  String get salStubRecoveryPhrase =>
      'Una frase de recuperación puede restaurar el acceso a una cartera. Quien la tenga podría controlar la cartera. Mantenla en privado y no la pegues nunca en Sal ni en un chat de soporte.';

  @override
  String get salStubApy =>
      'La TAE describe una rentabilidad anualizada que incluye la capitalización. Un tipo mostrado puede cambiar y no garantiza rentabilidades futuras.';

  @override
  String get salStubPredictionMarket =>
      'Un mercado de predicciones negocia contratos vinculados a un evento concreto. Las reglas de resolución publicadas del mercado determinan el resultado. Los precios reflejan la actividad de negociación y no garantizan el resultado.';

  @override
  String get salStubStocksPerps =>
      'Una acción representa la propiedad de una parte de una empresa. Un contrato perpetuo es un derivado sin vencimiento y puede conllevar riesgo de financiación y de liquidación. Un perpetuo vinculado a una acción no da la propiedad de las acciones de la empresa.';

  @override
  String get salStubOffline =>
      'Sal no puede obtener información pública actualizada ahora mismo. Inténtalo de nuevo en breve. Puedes seguir haciendo preguntas generales sobre tipos de orden, apalancamiento o mercados de predicciones.';

  @override
  String get salStubLiveUnavailable =>
      'La información en directo no está disponible.';

  @override
  String searchNoResultsFor(String query) {
    return 'No hay resultados para “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Escribe para buscar mercados';

  @override
  String get searchMarketsHint => 'Buscar mercados';

  @override
  String get searchYourWallet => 'Busca en tu cartera';

  @override
  String get searchNoMatchingActivity => 'No hay actividad que coincida';

  @override
  String searchYourPosition(String outcome) {
    return 'Tu posición · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formas más de operar $ticker',
      one: '1 forma más de operar $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Buscando mercados…';

  @override
  String get searchFilterAll => 'Todo';

  @override
  String get searchSearching => 'Buscando…';

  @override
  String get salViewMarket => 'Ver mercado';

  @override
  String get salPredictionsMarket => 'Mercado de Predicciones';

  @override
  String get salMarket => 'Mercado';

  @override
  String get salStockLinkedInvestingMarket =>
      'Mercado de Invertir vinculado a acciones';

  @override
  String get salCryptoInvestingMarket => 'Mercado cripto de Invertir';

  @override
  String get salSpotMarket => 'Mercado spot';

  @override
  String get salStockLinkedSpotMarket => 'Mercado spot vinculado a acciones';

  @override
  String get salInvestingMarket => 'Mercado de Invertir';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Actividad pública';

  @override
  String get salMarkPrice => 'Precio de marca';

  @override
  String get salResolutionRules => 'Reglas de resolución';

  @override
  String get salStockLinkedDisclaimer =>
      'Producto vinculado a acciones, no propiedad de las acciones subyacentes.';

  @override
  String salAsOf(String date) {
    return 'A fecha de $date';
  }

  @override
  String get salShowLess => 'Ver menos';

  @override
  String salShowMore(int count) {
    return 'Ver $count más';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transacción: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Publicado: $date';
  }

  @override
  String get salCouldNotOpenSource => 'No se ha podido abrir esta fuente.';

  @override
  String get tnPredictionWon => 'Predicción ganada';

  @override
  String get tnPredictionLost => 'Predicción perdida';

  @override
  String get tnPredictionSettled => 'Predicción liquidada';

  @override
  String get tnPredictionBought => 'Predicción comprada';

  @override
  String get tnPredictionSold => 'Predicción vendida';

  @override
  String get tnTradeClosedProfit => 'Operación cerrada con beneficio';

  @override
  String get tnTradeClosed => 'Operación cerrada';

  @override
  String get tnClosingFill => 'Ejecución de cierre';

  @override
  String get tnSettlementPayout => 'Pago de liquidación';

  @override
  String get tnPositionCostBasis => 'Coste de la posición';

  @override
  String get tnReturnLessCost => 'Retorno menos el coste';

  @override
  String get tnProfitDetails => 'Detalles del beneficio';

  @override
  String get tnFeesMayAffect =>
      'Otras comisiones pueden afectar al beneficio neto';

  @override
  String get tnResult => 'Resultado';

  @override
  String get tnCheckClaimStatus =>
      'Abre Posiciones para comprobar el estado de la reclamación';

  @override
  String get tnNetProfit => 'Beneficio neto';

  @override
  String get tnTradingPnl => 'Ganancias de operaciones';

  @override
  String get tnAllTradingFees => 'Todas las comisiones de operación';

  @override
  String get tnFunding => 'Financiación recibida / pagada';

  @override
  String get tnIncludes => 'Incluye';

  @override
  String get tnIncludesAllCloses =>
      'Apertura, cierres parciales y cierre final';

  @override
  String get tnClosedPnlExchange => 'Ganancias cerradas (plataforma)';

  @override
  String get tnFillFee => 'Comisión de ejecución';

  @override
  String get tnFilledSize => 'Tamaño ejecutado';

  @override
  String get tnFillPrice => 'Precio de ejecución';

  @override
  String get tnAccounting => 'Contabilidad';

  @override
  String get tnSeeTradeHistory =>
      'Consulta el historial de operaciones para ver todas las comisiones y la financiación';

  @override
  String get tnClaimCredited => 'Reclamación abonada';

  @override
  String get tnAverageFillPrice => 'Precio medio de ejecución';

  @override
  String get tnTransaction => 'Transacción';

  @override
  String get tnFullPosition => 'Posición completa';

  @override
  String get tnPrediction => 'Predicción';

  @override
  String txValueAtTx(String value, String change) {
    return 'Valor en la tx: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Retirada on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Desconocido';

  @override
  String get openInvestPlacementFailed => 'No se ha podido enviar';

  @override
  String get openInvestUpdatingPosition => 'Actualizando posición…';

  @override
  String get openInvestOpenPredictions => 'Predicciones abiertas';

  @override
  String get openInvestPositionsUnavailable => 'Posiciones no disponibles';

  @override
  String get openInvestNoOpenPredictions => 'No hay predicciones abiertas';

  @override
  String get openInvestNoOpenInvestments => 'No hay inversiones abiertas';

  @override
  String openInvestHeld(String amount) {
    return '$amount en cartera';
  }

  @override
  String get walletNotFound => 'Cartera no encontrada';

  @override
  String get settingsSupportInfo => 'Info de soporte';

  @override
  String get settingsAppVersion => 'Versión de la app';

  @override
  String get settingsAffiliateId => 'Número de usuario';

  @override
  String get settingsAffiliateIdNotRegistered => 'Aún no registrado';

  @override
  String get feeVendorLightningRouting => 'Enrutamiento Lightning';

  @override
  String liveSince(String time) {
    return 'desde $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Permiso de Bluetooth denegado. Actívalo en Ajustes.';

  @override
  String get jadeBluetoothOff =>
      'El Bluetooth no está disponible. Actívalo e inténtalo de nuevo.';

  @override
  String get jadeScanFailed =>
      'La búsqueda por Bluetooth ha fallado. Inténtalo de nuevo.';

  @override
  String get jadeDisconnected =>
      'El Jade se ha desconectado. Vuelve a conectarlo e inténtalo de nuevo.';

  @override
  String get jadePinAuthFailed =>
      'La autenticación con PIN ha fallado. Inténtalo de nuevo.';

  @override
  String get jadeNotConnected => 'Jade no conectado o no autenticado';

  @override
  String get jadeCancelledOnDevice =>
      'La operación se ha cancelado en el Jade.';

  @override
  String get jadeBadParams =>
      'Se han enviado parámetros no válidos al Jade. Inténtalo de nuevo.';

  @override
  String get jadeCommunicationError =>
      'Error de comunicación con el Jade. Vuelve a conectarlo.';

  @override
  String get jadeLocked => 'El Jade no está desbloqueado. Introduce tu PIN.';

  @override
  String get jadeWrongPin =>
      'PIN incorrecto. Atención: 3 intentos fallidos restablecerán el dispositivo.';

  @override
  String get jadeNotAJade =>
      'El dispositivo no es un Blockstream Jade. Revisa tu dispositivo.';

  @override
  String get jadeNotFound =>
      'No se ha encontrado ningún Jade. Comprueba que:\n1. El Jade está encendido\n2. El Bluetooth está activado en el Jade y en tu móvil\n\nConsejo: también puedes usar el modo QR para escanear tu xpub.';

  @override
  String get jadePinServerUnreachable =>
      'No se puede contactar con el servidor de PIN. Revisa tu conexión a internet o usa el modo QR.';

  @override
  String get jadePinServerEmpty =>
      'El servidor de PIN ha devuelto una respuesta vacía. Revisa tu conexión a internet o prueba el modo QR.';

  @override
  String get jadePinServerBlockstream =>
      'No se puede contactar con el servidor de PIN de Blockstream. Revisa tu conexión a internet o usa el modo QR.';

  @override
  String get betConfirmedAppearing =>
      'Confirmada. Apareciendo en tus predicciones…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Tu depósito ha llegado. Los precios han cambiado desde que confirmaste. Vuelve a abrir la orden para enviarla.';

  @override
  String get hlFundsTimeout =>
      'Los fondos no han llegado a tiempo. Inténtalo de nuevo.';

  @override
  String get betAutofireFundsTimeout =>
      'Tus fondos están a salvo en tu saldo de Polymarket, pero la predicción no se ha podido hacer automáticamente. Abre Predicciones y toca para hacerla de nuevo. Debería ser instantáneo.';

  @override
  String get betAutofireBookUnavailable =>
      'No se ha podido contactar con Polymarket para hacer la predicción. Tus fondos están a salvo en tu saldo de Polymarket. Inténtalo de nuevo.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Los depósitos en Invertir no están disponibles temporalmente.';

  @override
  String get movePredictionsWalletNotReady =>
      'La cartera de Predicciones aún no está lista.';

  @override
  String get predictionsUnreachableNothingSent =>
      'No se pudo conectar con Predicciones ahora mismo. No se envió nada. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get moveDepositRouteUnavailable =>
      'Esta vía de depósito no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get moveWalletNotReady =>
      'La cartera aún no está lista. Inténtalo de nuevo en un momento.';

  @override
  String get moveSelectCurrency => 'Elegir moneda';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Abre Predicciones y elige Hacer disponibles los fondos para confirmarlo en tu Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Coste de conversión estimado';

  @override
  String get moveNotQuoted => 'Sin cotización';

  @override
  String get moveCashAppMayCharge =>
      'Cash App puede cobrar comisiones adicionales.';

  @override
  String get moveAvailableCaption => 'disponible';

  @override
  String moveFeeAbout(String amount) {
    return 'Comisión de unos $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount desde $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount a $destination';
  }

  @override
  String get moveBankComingSoon =>
      'Las transferencias bancarias llegarán pronto.';

  @override
  String get moveShownBeforeSigning => 'Se muestra antes de firmar';

  @override
  String get movePurchaseFee => 'Comisión de compra';

  @override
  String get moveAddFunds => 'Añadir fondos';

  @override
  String get moveHintAWallet => 'una cartera';

  @override
  String moveHintTwo(String first, String second) {
    return '$first o $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Elige de dónde sale el dinero: $list.';
  }

  @override
  String get moveBuyFrom => 'Comprar desde';

  @override
  String get moveMoveFrom => 'Mover desde';

  @override
  String get moveMoveTo => 'Mover a';

  @override
  String get moveSelectedBadge => 'ELEGIDA';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Ronda en directo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset sube o baja $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Objetivo $price';
  }

  @override
  String get predictPastRounds => 'Rondas anteriores';

  @override
  String get predictNoOpenMarketsCategory =>
      'Ahora mismo no hay mercados abiertos en esta categoría';

  @override
  String predictSharesCount(String count) {
    return '$count participaciones';
  }

  @override
  String predictStartsIn(String time) {
    return 'Empieza en $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'En directo · Termina en $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Termina en $time';
  }

  @override
  String get predictYesChance => 'Probabilidad de Sí';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome va en cabeza';
  }

  @override
  String get betSlipBalanceUpdating => 'Actualizando saldo…';

  @override
  String betSlipAvailableAmount(String amount) {
    return '$amount disponibles';
  }

  @override
  String get betSlipAdvancedTitle => 'Predicción avanzada';

  @override
  String betSlipLimitAt(String price) {
    return 'Límite · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Espera a tu precio hasta que se ejecute o la canceles. Puede que nunca se ejecute.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Se ejecuta al momento al precio de mercado actual, pagando hasta un $slippage% más si el precio se mueve antes de completarse.';
  }

  @override
  String get slipExpertSettings => 'Ajustes expertos';

  @override
  String get betSlipEstimatedShares => 'Participaciones estimadas';

  @override
  String get betSlipFromPredictions => 'Desde Predicciones';

  @override
  String marketCardStartsIn(String time) {
    return 'Empieza en $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Empieza el $date';
  }

  @override
  String get marketCardSoon => 'pronto';

  @override
  String get pmOrdersConnectLedger =>
      'Conecta las operaciones de Predicciones para este Ledger para cargar las órdenes.';

  @override
  String get pmOrdersCancelAllFailed =>
      'No se han podido cancelar todas las órdenes. Inténtalo de nuevo.';

  @override
  String get ordersCancelAll => 'Cancelar todas';

  @override
  String get betHistoryTitle => 'Historial de predicciones';

  @override
  String get betHistoryEmpty => 'Aún no hay predicciones';

  @override
  String get betHistoryEmptyBody =>
      'Aquí aparecerán tus predicciones hechas, ganadas y perdidas.';

  @override
  String groupNoMatchesIn(String title) {
    return 'No hay resultados en $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Buscar en $title';
  }

  @override
  String get clearRulesTitle => 'Reglas del mercado';

  @override
  String get clearRulesUnavailable =>
      'Ahora mismo no se han podido cargar las reglas de resolución completas. Aun así, puedes eliminar esta posición.';

  @override
  String get marketResolved => 'Mercado resuelto';

  @override
  String get slipDependsOnPosition => 'Depende de tu posición abierta';

  @override
  String get slipEnterLimitPrice => 'Introduce un precio límite.';

  @override
  String get slipEnterStartEndPrices =>
      'Introduce los precios inicial y final.';

  @override
  String get slipScaleMinOrders =>
      'Una orden escalonada necesita al menos 2 órdenes.';

  @override
  String get slipTwapDurationRange =>
      'La duración debe estar entre 5 minutos y 7 días.';

  @override
  String get slipEnterTriggerPrice => 'Introduce un precio de activación.';

  @override
  String get slipTpAboveEntry =>
      'El take profit debe estar por encima de la entrada.';

  @override
  String get slipTpBelowEntry =>
      'El take profit debe estar por debajo de la entrada.';

  @override
  String get slipSlBelowEntry =>
      'El stop loss debe estar por debajo de la entrada.';

  @override
  String get slipSlAboveEntry =>
      'El stop loss debe estar por encima de la entrada.';

  @override
  String get slipTrailingBelow100 =>
      'Introduce una distancia de seguimiento inferior al 100%.';

  @override
  String get slipEnterTrailingDistance =>
      'Introduce una distancia de seguimiento.';

  @override
  String get slipEnterActivationPrice => 'Introduce un precio de activación.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Tienes $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'No tienes $coin para vender.';
  }

  @override
  String get slipWaitingForPrice => 'Esperando un precio…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avanzado';
  }

  @override
  String get slipMarketOrder => 'Orden de mercado';

  @override
  String get slipLimitOrder => 'Orden con límite';

  @override
  String get slipReduceOnly => 'Solo reducir';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Solo maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% de deslizamiento máx.';
  }

  @override
  String get slipScaleOrder => 'Orden escalonada';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'Orden TWAP';

  @override
  String get slipScale => 'Escalonada';

  @override
  String get slipProtectPosition => 'Proteger esta posición';

  @override
  String get slipAttachTrailing => 'Añadir stop dinámico';

  @override
  String get slipTrailingExplainLong =>
      'Sigue el máximo y vende la posición cuando el precio cae tu distancia. Se coloca en cuanto se ejecuta la orden.';

  @override
  String get slipTrailingExplainShort =>
      'Sigue el mínimo y recompra la posición cuando el precio sube tu distancia. Se coloca en cuanto se ejecuta la orden.';

  @override
  String get slipPercent => 'Porcentaje';

  @override
  String get slipDistancePercent => 'Distancia (%)';

  @override
  String get slipDistance => 'Distancia';

  @override
  String get slipActivationPrice => 'Precio de activación';

  @override
  String get slipStartFollowingAtPrice => 'Empezar a seguir a un precio';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'La orden se ha ejecutado, pero el stop dinámico no se ha colocado: $reason';
  }

  @override
  String get slipCross => 'Cruzado';

  @override
  String get slipIsolated => 'Aislado';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Máx. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Solo margen aislado. Este mercado no admite margen cruzado.';

  @override
  String slipHeld(String amount) {
    return 'En cartera: $amount';
  }

  @override
  String get slipTotalMargin => 'Margen total';

  @override
  String get slipStartPrice => 'Precio inicial';

  @override
  String get slipEndPrice => 'Precio final';

  @override
  String get slipNumberOfOrders => 'Número de órdenes';

  @override
  String get slipTwapMinutes => 'Duración (minutos, mín. 5)';

  @override
  String get slipRandomizeTiming => 'Aleatorizar el momento de las subórdenes';

  @override
  String get slipTriggerPrice => 'Precio de activación';

  @override
  String get slipPostOnlyOption => 'Solo maker (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Solo reducir (nunca abre una posición nueva)';

  @override
  String get slipTimeInForce => 'Vigencia';

  @override
  String get slipAttachTpSl => 'Añadir take profit / stop loss';

  @override
  String get slipTakeProfitPrice => 'Precio de take profit';

  @override
  String get slipStopLossPrice => 'Precio de stop loss';

  @override
  String get slipVerbBuys => 'compra';

  @override
  String get slipVerbSells => 'vende';

  @override
  String get slipVerbGoesLong => 'abre un long en';

  @override
  String get slipVerbGoesShort => 'abre un short en';

  @override
  String get slipMarginCross => 'cruzado';

  @override
  String get slipMarginIsolated => 'aislado';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' con apalancamiento ${leverage}x y margen $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Solo puede reducir tu posición, nunca abrir una.';

  @override
  String get slipTpSlSentence =>
      ' Lleva un take profit y un stop loss que cierran la posición al alcanzarse.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb una parte de $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Se ejecuta ya al mejor precio disponible, hasta un $slippage% del precio actual, y $action.$extra';
  }

  @override
  String get slipTifIoc => ' Lo que no se ejecute al momento se cancela.';

  @override
  String get slipTifAlo =>
      ' Solo queda en el libro (solo maker), así que paga la comisión maker.';

  @override
  String get slipTifGtc =>
      ' Queda en el libro hasta que se ejecute o se cancele.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Espera a $price, solo se ejecuta a ese precio o mejor y $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Coloca $count órdenes con límite repartidas entre $start y $end; cada una $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Divide la orden en pequeñas órdenes de mercado durante $minutes minutos para seguir el precio medio y $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Espera a que $coin cotice a $trigger y luego envía una orden de mercado que $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Espera a que $coin cotice a $trigger y luego coloca una orden con límite a $limit que $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Recoge beneficios: cuando $coin llegue a $trigger, una orden de mercado $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Recoge beneficios: cuando $coin llegue a $trigger, una orden con límite a $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Valor de la posición';

  @override
  String get slipEstLiquidation => 'Liquidación est.';

  @override
  String get slipNotional => 'Nocional';

  @override
  String get slipEstEntry => 'Entrada est.';

  @override
  String get slipRange => 'Rango';

  @override
  String slipLegsCount(int count) {
    return '$count tramos';
  }

  @override
  String get slipOver => 'Durante';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Activación';

  @override
  String get slipLiqNoteCross =>
      'Estimado a partir del patrimonio de tu cuenta, tu apalancamiento y el margen de mantenimiento de Hyperliquid (la mitad del margen inicial con el apalancamiento máximo). Otras posiciones, las comisiones y la financiación lo mueven. La plataforma fija la cifra final tras la ejecución.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimado a partir de tu margen, tu apalancamiento y el margen de mantenimiento de Hyperliquid (la mitad del margen inicial con el apalancamiento máximo). Las comisiones, la financiación y los tramos de posiciones grandes lo mueven. La plataforma fija la cifra final tras la ejecución.';

  @override
  String slipWideSpread(String percent) {
    return 'Diferencial amplio: $percent%. Aquí las órdenes de mercado pueden ejecutarse bastante lejos del precio medio.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Enviar $side $coin con límite';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Enviar $count órdenes $side escalonadas';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Iniciar TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Enviar orden stop';

  @override
  String get slipCtaTakeProfit => 'Enviar take profit';

  @override
  String get closeMarketUnavailable =>
      'Mercado no disponible. Inténtalo de nuevo más tarde.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Los detalles de la orden no están disponibles para este mercado.';

  @override
  String closeTitle(String coin) {
    return 'Cerrar $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Cerrar el $percent% ya';
  }

  @override
  String get closeMarketCta => 'Cerrar a mercado';

  @override
  String get closeLimitCta => 'Cerrar con límite';

  @override
  String get closeStopMarketCta => 'Cerrar con stop market';

  @override
  String get closeStopLimitCta => 'Cerrar con stop limit';

  @override
  String get closeTakeMarketCta => 'Cerrar con take market';

  @override
  String get closeTakeLimitCta => 'Cerrar con take limit';

  @override
  String get closeTwapCta => 'Cerrar con TWAP';

  @override
  String get closeTwapMinutes => 'Duración (minutos, 5–10080)';

  @override
  String get trailingClose => 'Cerrar';

  @override
  String get trailingFollowsLowBuys =>
      'Sigue el mínimo y compra cuando el precio sube tu distancia de seguimiento.';

  @override
  String get trailingFollowsHighSells =>
      'Sigue el máximo y vende cuando el precio cae tu distancia de seguimiento.';

  @override
  String get trailingDistance => 'Distancia de seguimiento';

  @override
  String get trailingDistanceUsd => 'Distancia (USD)';

  @override
  String get trailingActivationPriceUsd => 'Precio de activación (USD)';

  @override
  String get trailingPlace => 'Enviar stop dinámico';

  @override
  String get hlOrdersEmpty =>
      'No hay órdenes pendientes.\nLas órdenes que no se ejecutan al momento aparecen aquí.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Solo reducir';

  @override
  String get hlOrdersTrailingStopMarket => 'Stop dinámico a mercado';

  @override
  String get hlNoHistoryYet => 'Aún no hay historial';

  @override
  String get hlClosePosition => 'Cerrar posición';

  @override
  String get hlLongsPayShorts => 'Los long pagan a los short';

  @override
  String get hlShortsPayLongs => 'Los short pagan a los long';

  @override
  String get hlChartEntry => 'Entrada';

  @override
  String get hlChartLiq => 'Liq.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tu entrada $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Liquidación $price';
  }

  @override
  String get hlPositionYouPutIn => 'Tu inversión';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Apalancamiento ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Sin apalancamiento';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Vale $amount ahora';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Beneficio $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Pérdida $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Dinámico';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Compra con límite';

  @override
  String get hlSellLimit => 'Venta con límite';

  @override
  String get hlOrderBookUnavailable => 'Libro de órdenes no disponible';

  @override
  String get hlOrderBook => 'Libro de órdenes';

  @override
  String get hlEmptyBook => 'Libro vacío';

  @override
  String get hlSpread => 'Diferencial';

  @override
  String get hlRecentTrades => 'Operaciones recientes';

  @override
  String get hlWaitingNextTrade => 'Esperando la próxima operación';

  @override
  String get hlMark => 'Marca';

  @override
  String get hlOpenInterest => 'Interés abierto';

  @override
  String get hlFunding => 'Financiación';

  @override
  String hlChartBoughtSize(String size) {
    return 'Comprado $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Vendido $size';
  }

  @override
  String get hlChartYouTraded => 'Operaste aquí';

  @override
  String get hlChartYouBought => 'Compraste aquí';

  @override
  String get hlChartYouSold => 'Vendiste aquí';

  @override
  String hlChartOpenedLong(String size) {
    return 'Abriste long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Abriste short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Añadido a long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Añadido a short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Reducido long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Reducido short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Cerrado long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Cerrado short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Cambiado a long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Cambiado a short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Liquidado $size';
  }

  @override
  String get hlChartYouWentLong => 'Te pusiste long aquí';

  @override
  String get hlChartYouWentShort => 'Te pusiste short aquí';

  @override
  String get hlChartYouClosedHere => 'Cerraste aquí';

  @override
  String get hlWithdrawalsUnavailable =>
      'Las retiradas no están disponibles temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get hlNoMarketsNow => 'Ahora mismo no hay mercados que mostrar';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin a $price';
  }

  @override
  String get ledgerSummaryOrder => 'Orden';

  @override
  String get ledgerSummaryReduceOnly => 'Solo reducir';

  @override
  String get ledgerSummaryTrailingDistance => 'Distancia de seguimiento';

  @override
  String get ledgerSummaryActivation => 'Activación';

  @override
  String get ledgerSummaryImmediately => 'Inmediatamente';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Comisión de activación de red (máxima)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Hacer los fondos disponibles para retirar';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Retirar a tu cartera Bitcoin del Ledger';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Stop dinámico · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Mercados de 5 minutos';

  @override
  String get builderSetAmount => 'Fijar importe';

  @override
  String get builderOrderNotPlaced => 'No se ha podido enviar la orden.';

  @override
  String get builderBetNotPlaced => 'No se ha podido hacer la predicción.';

  @override
  String get builderMarketGone => 'Este mercado ya no está disponible.';

  @override
  String get builderStepBuild => 'Crear cartera';

  @override
  String get builderStepAmounts => 'Fijar importes';

  @override
  String get builderStepReview => 'Revisar y enviar';

  @override
  String get builderClearSearch => 'Borrar búsqueda';

  @override
  String get builderSearchCoinsStocks => 'Buscar monedas y acciones';

  @override
  String get builderNoMarketsNow => 'Ahora mismo no hay mercados.';

  @override
  String get builderNoMarketsFound => 'No se han encontrado mercados.';

  @override
  String get builderMarketsLoadFailed =>
      'No se han podido cargar los mercados. Inténtalo de nuevo más tarde.';

  @override
  String get builderSelectMarkets => 'Elegir mercados';

  @override
  String builderContinueSelected(int count) {
    return 'Continuar · $count elegidos';
  }

  @override
  String get builderChooseMarkets => 'Elige mercados para crear tu cartera.';

  @override
  String get builderReviewPortfolio => 'Revisar cartera';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Editar importe, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Comprar $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Quitar mercado';

  @override
  String builderFailedCount(int count) {
    return '$count han fallado. Mira los detalles arriba.';
  }

  @override
  String get builderAllPlaced => 'Todo se ha enviado.';

  @override
  String builderAddToContinue(String amount) {
    return 'Añade $amount para continuar.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Enviando $done de $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done de $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Depositar en $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hacer $count predicciones',
      one: 'Hacer 1 predicción',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $count órdenes',
      one: 'Enviar 1 orden',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount disponibles en $pool';
  }

  @override
  String get importEnterXpub => 'Introduce una xPub';

  @override
  String get importInvalidXpub =>
      'Formato de clave pública extendida no válido';

  @override
  String importAlreadyImported(String name) {
    return 'Esta cartera ya está importada como \"$name\"';
  }

  @override
  String get importEnterAddress => 'Introduce una dirección Bitcoin';

  @override
  String get importInvalidAddress => 'Formato de dirección Bitcoin no válido';

  @override
  String get pdfNotTaxShort =>
      'No es un documento fiscal. Solo para orientación personal.';

  @override
  String pdfPage(String number) {
    return 'Página $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Página $number de $count';
  }

  @override
  String get pdfTotalReceived => 'Total recibido';

  @override
  String get pdfTotalSent => 'Total enviado';

  @override
  String get pdfNetFlow => 'Flujo neto';

  @override
  String get pdfOpeningBalance => 'Saldo inicial';

  @override
  String pdfBefore(String date) {
    return 'Antes del $date';
  }

  @override
  String get pdfStartOfHistory => 'Inicio del historial';

  @override
  String get pdfClosingBalance => 'Saldo final';

  @override
  String get pdfOpeningPlusNet => 'Saldo inicial más flujo neto';

  @override
  String get pdfFeesPaid => 'Comisiones pagadas';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Más $amount en comisiones de plataforma';
  }

  @override
  String get pdfInvestingRealizedPnl => 'PnL realizado de Invertir';

  @override
  String get pdfPredictionsNet => 'Neto de Predicciones';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Ventas y reclamaciones menos predicciones';

  @override
  String get pdfPredictionsClaimed => 'Predicciones reclamadas';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount en predicciones';
  }

  @override
  String get pdfLargestTransaction => 'Mayor transacción';

  @override
  String get pdfSummary => 'Resumen';

  @override
  String get pdfSummaryDesc =>
      'Totales del periodo, saldos, comisiones y resultados realizados';

  @override
  String get pdfYearlyBreakdown => 'Desglose anual';

  @override
  String get pdfYearlyDesc => 'Totales anuales y trimestrales por categoría';

  @override
  String get pdfPortfolioOverview => 'Resumen de la cartera';

  @override
  String get pdfPortfolioDesc =>
      'Reparto por carteras y distribución por tipo de transacción';

  @override
  String get pdfActivityAnalysis => 'Análisis de actividad';

  @override
  String get pdfActivityDesc => 'Patrones de volumen y métricas clave';

  @override
  String get pdfActivityLedger => 'Registro de actividad';

  @override
  String get pdfLedgerDesc =>
      'Tablas por plataforma con cada movimiento del periodo';

  @override
  String get pdfActivityReport => 'Informe de actividad';

  @override
  String pdfPeriodRange(String from, String to) {
    return 'Del $from al $to';
  }

  @override
  String get pdfGenerated => 'Generado';

  @override
  String get pdfWallets => 'Carteras';

  @override
  String get pdfTransactions => 'Transacciones';

  @override
  String get pdfDays => 'Días';

  @override
  String get pdfBtcPrice => 'Precio de BTC';

  @override
  String get pdfExecutiveSummary => 'Resumen ejecutivo';

  @override
  String get pdfContents => 'Contenido';

  @override
  String pdfCoversOne(String venue) {
    return 'Incluye $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Incluye $list y $last.';
  }

  @override
  String get pdfYear => 'Año';

  @override
  String get pdfReceived => 'Recibido';

  @override
  String get pdfReceivedUsd => 'Recibido (USD)';

  @override
  String get pdfSent => 'Enviado';

  @override
  String get pdfSentUsd => 'Enviado (USD)';

  @override
  String get pdfTxs => 'Txs';

  @override
  String get pdfCategory => 'Categoría';

  @override
  String get pdfValueUsd => 'Valor (USD)';

  @override
  String get pdfShare => 'Peso';

  @override
  String get pdfAnnualSummary => 'Resumen anual';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Desglose trimestral ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Desglose por categoría';

  @override
  String get pdfNotTaxTitle => 'No es un documento fiscal';

  @override
  String get pdfTaxAdvice =>
      'Consulta a un asesor fiscal cualificado sobre las obligaciones de declaración en tu jurisdicción. Los valores de las transacciones mostrados pueden no reflejar el valor fiat exacto en el momento de cada transacción.';

  @override
  String get pdfNoActivity => 'Sin actividad';

  @override
  String get pdfNet => 'Neto';

  @override
  String get pdfWallet => 'Cartera';

  @override
  String pdfAsOf(String date) {
    return 'A fecha de $date';
  }

  @override
  String get pdfWalletAllocation => 'Reparto por carteras';

  @override
  String get pdfTransactionTypes => 'Tipos de transacción';

  @override
  String get pdfWalletBreakdown => 'Desglose por cartera';

  @override
  String get pdfType => 'Tipo';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Reparto';

  @override
  String get pdfWalletTracked => 'Seguida';

  @override
  String get pdfWalletHardware => 'Física';

  @override
  String get pdfWalletWatchOnly => 'Solo lectura';

  @override
  String get pdfWalletStandard => 'Estándar';

  @override
  String get pdfKeyMetrics => 'Métricas clave';

  @override
  String get pdfMostActiveWallet => 'Cartera más activa';

  @override
  String get pdfMostActiveMonth => 'Mes más activo';

  @override
  String get pdfLargestReceive => 'Mayor recepción';

  @override
  String get pdfLargestSend => 'Mayor envío';

  @override
  String get pdfMedianTx => 'Tamaño mediano de tx';

  @override
  String get pdfActiveMonths => 'Meses activos';

  @override
  String get pdfActivityByDay => 'Actividad por día';

  @override
  String pdfLedgerIntro(String from, String to) {
    return 'Del $from al $to. Los intercambios y las órdenes bancarias muestran ambos activos. Sus transferencias de liquidación aparecen por separado.';
  }

  @override
  String get pdfLedgerContinued => 'Registro de actividad (continuación)';

  @override
  String get pdfDate => 'Fecha';

  @override
  String get pdfMarket => 'Mercado';

  @override
  String get pdfDetails => 'Detalles';

  @override
  String get pdfAmountUsd => 'Importe (USD)';

  @override
  String get pdfAmount => 'Importe';

  @override
  String get pdfRealizedPnl => 'PnL realizado';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Comisión';

  @override
  String get pdfStatus => 'Estado';

  @override
  String get pdfNoBalanceData => 'No hay datos de saldo';

  @override
  String get pdfWeekdaysShort => 'Lun,Mar,Mié,Jue,Vie,Sáb,Dom';

  @override
  String get pdfVenueInvesting => 'Invertir (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predicciones (Polymarket)';

  @override
  String get pdfOther => 'Otros';

  @override
  String pdfRowSent(String rail) {
    return '$rail enviado';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail recibido';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Compra $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Intercambio $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Depósito no reclamado';

  @override
  String get pdfRowBankPurchase => 'Compra bancaria';

  @override
  String get pdfRowBankWithdrawal => 'Retirada bancaria';

  @override
  String get pdfRowBitcoinDeposit => 'Depósito de Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Recibido en Predicciones';

  @override
  String get pdfRowPredictionsDeposit => 'Depósito en Predicciones';

  @override
  String get pdfRowPredictionsWithdrawal => 'Retirada de Predicciones';

  @override
  String get pdfRowPredictionsBuy => 'Compra en Predicciones';

  @override
  String get pdfRowPredictionsSell => 'Venta en Predicciones';

  @override
  String get pdfRowPredictionsClaim => 'Reclamación en Predicciones';

  @override
  String get pdfCatExchange => 'Intercambio';

  @override
  String get pdfStatusConfirmed => 'Confirmada';

  @override
  String get pdfStatusPending => 'Pendiente';

  @override
  String get pdfStatusUnclaimed => 'Sin reclamar';

  @override
  String get pdfStatusCompleted => 'Completada';

  @override
  String get pdfStatusFilled => 'Ejecutada';

  @override
  String get pdfStatusFailed => 'Fallida';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejecuciones',
      one: '1 ejecución',
    );
    return '$_temp0, $fees en comisiones';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Precio de BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count txs',
      one: '1 tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, neto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Este informe es solo para orientación personal. No es un documento fiscal y puede estar incompleto o contener errores.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Informe de actividad de kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Máx.';

  @override
  String get hlBookPrice => 'Precio';

  @override
  String get hlBookSize => 'Tamaño';

  @override
  String get hl24hHigh => 'Máximo 24 h';

  @override
  String get hl24hLow => 'Mínimo 24 h';

  @override
  String get hl24hVolume => 'Volumen 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'en $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual anualizado)';
  }

  @override
  String get chartIndFundingNote => 'Pagos entre largos y cortos';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual anualizado) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Acumulado $value';
  }

  @override
  String get chartFundingEmpty => 'Sin financiación en estas fechas';

  @override
  String get chartFundingError => 'No se pudo cargar la financiación';

  @override
  String get hlWideSpreadAck =>
      'Entiendo que este mercado tiene ahora mismo un diferencial muy amplio.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size en $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Aún no hay posiciones';

  @override
  String get pdfFooterTagline => 'kute. Cartera Bitcoin de autocustodia.';

  @override
  String get psbtShareText => 'Firma esta transacción';

  @override
  String get usdSendAddressUnsupported =>
      'No se pueden enviar dólares a esta dirección.';

  @override
  String get usdSendConvertedFromDollars => 'Convertido desde tus dólares';

  @override
  String get polyPillTrending => 'Tendencia';

  @override
  String get polyPillBreaking => 'Última hora';

  @override
  String get polyPillNew => 'Nuevo';

  @override
  String get polyPillLive => 'En directo';

  @override
  String get polyPillPolitics => 'Política';

  @override
  String get polyPillSports => 'Deportes';

  @override
  String get polyPillCrypto => 'Cripto';

  @override
  String get polyPillEconomy => 'Economía';

  @override
  String get polyPillWorld => 'Mundo';

  @override
  String get polyPillMore => 'Más';

  @override
  String get polySubAll => 'Todo';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 hora';

  @override
  String get polySub4h => '4 horas';

  @override
  String get polySubDaily => 'Diario';

  @override
  String get polySubWeekly => 'Semanal';

  @override
  String get polySubMonthly => 'Mensual';

  @override
  String get polySubYearly => 'Anual';

  @override
  String get polySubPreMarket => 'Preapertura';

  @override
  String get polySubFutures => 'Futuros';

  @override
  String get polySubFinance => 'Finanzas';

  @override
  String get polyPillEsports => 'Esports';

  @override
  String get polyPillGeopolitics => 'Geopolítica';

  @override
  String get polyPillTech => 'Tecnología';

  @override
  String get polyPillCulture => 'Cultura';

  @override
  String get polyPillWeather => 'Clima';

  @override
  String get polyPillMentions => 'Menciones';

  @override
  String get polyPillElections => 'Elecciones';

  @override
  String get polyPillArt => 'Arte';

  @override
  String get polySubTargets => 'Objetivos';

  @override
  String get polySubInstitutions => 'Instituciones';

  @override
  String get polySubIndustry => 'Sector';

  @override
  String get polySubProtocolMetrics => 'Métricas de protocolo';

  @override
  String get polySubStocks => 'Acciones';

  @override
  String get polySubEarnings => 'Resultados';

  @override
  String get polySubIndices => 'Índices';

  @override
  String get polySubCommodities => 'Materias primas';

  @override
  String get polySubForex => 'Divisas';

  @override
  String get polySubPrivates => 'Privadas';

  @override
  String get polySubAcquisitions => 'Adquisiciones';

  @override
  String get polySubIpos => 'OPV';

  @override
  String get polySubFedRates => 'Tipos de la Fed';

  @override
  String get polySubPredictionMarkets => 'Mercados de predicciones';

  @override
  String get polySubTreasuries => 'Bonos del Tesoro';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Precipitaciones';

  @override
  String get polySubDrought => 'Sequía';

  @override
  String get polySubGlobal => 'Global';

  @override
  String get polySubTornadoes => 'Tornados';

  @override
  String get polySubHurricanes => 'Huracanes';

  @override
  String get polySubEarthquakes => 'Terremotos';

  @override
  String get polySubVolcanoes => 'Volcanes';

  @override
  String get polySubPandemics => 'Pandemias';

  @override
  String get polySportSoccer => 'Fútbol';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Críquet';

  @override
  String get polySportBasketball => 'Baloncesto';

  @override
  String get polySportBaseball => 'Béisbol';

  @override
  String get polySportFootball => 'Fútbol americano';

  @override
  String get polySportHockey => 'Hockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tenis de mesa';

  @override
  String get polySportDarts => 'Dardos';

  @override
  String get polySportVolleyball => 'Voleibol';

  @override
  String get polySportHandball => 'Balonmano';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Combate';

  @override
  String get polySportMotorsports => 'Motor';

  @override
  String get polySportCycling => 'Ciclismo';

  @override
  String get polySportChess => 'Ajedrez';

  @override
  String get polyDayTomorrow => 'Mañana';

  @override
  String get polyMoreTitle => 'Todas las categorías';

  @override
  String get polyStatsTitle => 'Estadísticas';

  @override
  String get polyStatEnds => 'Termina';

  @override
  String get polyStatEnded => 'Terminado';

  @override
  String get polyRulesAndResolution => 'Reglas y resolución';

  @override
  String polyCardMoveToday(String move) {
    return '$move hoy';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count más';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count mercados';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Recuento actual';

  @override
  String get polyCountNow => 'Ahora';

  @override
  String get polyMapRepublican => 'Republicano';

  @override
  String get polyMapDemocratic => 'Demócrata';

  @override
  String get polyMapIndependent => 'Independiente';

  @override
  String get polyMapNotRepublican => 'No republicano';

  @override
  String get polyMapNotDemocratic => 'No demócrata';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republicanos por delante en $count de $total estados';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demócratas por delante en $count de $total estados';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Sí por delante en $count de $total estados';
  }

  @override
  String get polyMapNoMarket => 'Sin mercado abierto';

  @override
  String get polyMapChanceOfYes => 'Probabilidad de Sí';

  @override
  String get polyMapTapToBuild => 'Toca los estados para crear tu mapa';

  @override
  String get polyMapMostLikely => 'Mapa más probable';

  @override
  String get polyMapYourMap => 'Tu mapa';

  @override
  String get polyMapNoSuchMap => 'No hay mercado para este mapa';

  @override
  String get polyMapBackToMostLikely => 'Volver al mapa más probable';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side en tu mapa';
  }

  @override
  String get polyPillWatchlist => 'Favoritos';

  @override
  String get polyWatchlistAdd => 'Añadir a favoritos';

  @override
  String get polyWatchlistRemove => 'Quitar de favoritos';

  @override
  String get hlWatchlistCreate => 'Crear favoritos';

  @override
  String get hlWatchlistCreateHint =>
      'Elige los mercados que sigues. Invertir se abrirá con ellos.';

  @override
  String get livestreamInMiniPlayer => 'Reproduciendo en el minirreproductor';

  @override
  String polyLivePossession(String team) {
    return '$team tiene el balón';
  }

  @override
  String get polyMomentumTitle => 'Dinámica';

  @override
  String polyPressureLabel(String team) {
    return 'Presión: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Basado solo en los precios del mercado: la probabilidad de ganar sube $points puntos en $minutes min sin cambios en el marcador.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Basado solo en los precios del mercado: la probabilidad de ganar sube $points puntos en $minutes min sin cambios en el marcador, y el precio de Más también sube.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Mapas anteriores $score';
  }

  @override
  String get polyGameMoneyline => 'Ganador';

  @override
  String get polyGameSpread => 'Hándicap';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'Más mercados';

  @override
  String get polyGroupHalves => 'Mitades';

  @override
  String get polyGroupQuarters => 'Cuartos';

  @override
  String get polySubStreams => 'Directos';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Mientras el partido está en directo, las órdenes esperan $seconds s antes de llegar al libro.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Marcador';

  @override
  String get polyMarkerCorrection => 'Marcador corregido';

  @override
  String get polyMarkerFinal => 'Final';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Final · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Hoy $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Mañana $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Termina hoy a las $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Termina mañana a las $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Empieza en $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Descanso';

  @override
  String get polyMarkerSecondHalf => '2.ª parte';

  @override
  String get polyMarkerFullTime => 'Final del partido';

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
    return 'Mapa $number ganado';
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
  String get livestreamMiniPlayer => 'Minirreproductor';

  @override
  String livestreamOnHost(String host) {
    return 'En directo en $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Reproduciendo: $title';
  }

  @override
  String get hlPillTrending => 'Tendencia';

  @override
  String get hlKindAll => 'Todo';

  @override
  String get comboCombineTitle => 'Combinar en una predicción';

  @override
  String get comboCombineSubtitle =>
      'Un solo importe. Todas las selecciones deben ganar, para un pago mayor.';

  @override
  String get comboStake => 'Importe';

  @override
  String get comboGettingPrice => 'Obteniendo un precio';

  @override
  String get comboPaysIfAllWin => 'Paga si ganan todas las selecciones';

  @override
  String get comboMultiplier => 'Multiplicador';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Precio válido durante $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Actualizando el precio';

  @override
  String get comboGetNewPrice => 'Obtener nuevo precio';

  @override
  String get comboNoPrice =>
      'Ahora mismo no hay precio para esta combinada. Prueba con otro importe u otras selecciones.';

  @override
  String get comboPriceFailed =>
      'No se ha podido obtener un precio. Inténtalo de nuevo.';

  @override
  String get comboTooManyPrices =>
      'Demasiadas solicitudes de precio. Espera un minuto e inténtalo de nuevo.';

  @override
  String get comboPlace => 'Hacer combinada';

  @override
  String get comboPlaced => 'Combinada hecha';

  @override
  String comboPlacedBody(String amount) {
    return 'Paga $amount si ganan todas las selecciones.';
  }

  @override
  String get comboSettling =>
      'Tu combinada se está liquidando. Seguiremos comprobándolo.';

  @override
  String get comboDeclined =>
      'El precio se retiró antes de que se ejecutara tu combinada. No se ha gastado nada.';

  @override
  String get comboPriceChanged =>
      'El precio ha cambiado. Revisa el nuevo precio y vuelve a confirmar.';

  @override
  String get comboStillSettling =>
      'Una combinada anterior aún se está liquidando. Inténtalo de nuevo en un momento.';

  @override
  String comboLegsLabel(int count) {
    return 'Combinada · $count selecciones';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Confirma tu combinada de $count selecciones';
  }

  @override
  String get stepUpReasonComboClose => 'Confirma el cierre de tu combinada';

  @override
  String get combosTitle => 'Combinadas';

  @override
  String get comboPotentialPayout => 'Pago potencial';

  @override
  String get comboEstimatedValue => 'Valor est.';

  @override
  String get comboEstimateNote =>
      'Estimación a partir de los precios de las selecciones. El precio exacto se muestra al cerrar.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled de $total selecciones liquidadas';
  }

  @override
  String get comboLegWon => 'Ganada';

  @override
  String get comboLegLost => 'Perdida';

  @override
  String get comboLegOpen => 'Abierta';

  @override
  String get comboLegVoid => 'Anulada';

  @override
  String get comboLegs => 'Selecciones';

  @override
  String get comboChartEstimate => 'Valor estimado a lo largo del tiempo';

  @override
  String get comboChartUnavailable => 'Aún no hay gráfico para esta combinada';

  @override
  String get comboClose => 'Cerrar combinada';

  @override
  String comboCloseFor(String amount) {
    return 'Recibes $amount';
  }

  @override
  String get comboCloseExact => 'Importe exacto tras comisiones';

  @override
  String comboClosed(String amount) {
    return 'Combinada cerrada por $amount';
  }

  @override
  String get comboNoBuyers =>
      'Ahora mismo nadie compra esta combinada. Inténtalo de nuevo más tarde.';

  @override
  String comboClaim(String amount) {
    return 'Reclamar $amount';
  }

  @override
  String get comboLost => 'Esta combinada ha perdido';

  @override
  String get hlOrdersEndedTitle => 'Finalizadas por Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Cancelada: no había margen suficiente para mantenerla abierta.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Cancelada: solo podía reducir una posición que ya no existe.';

  @override
  String get hlOrderEndedSibling =>
      'Cancelada: se ejecutó su take profit o stop loss asociado.';

  @override
  String get hlOrderEndedOiCap =>
      'Cancelada: este mercado ha alcanzado su límite de interés abierto.';

  @override
  String get hlOrderEndedDelisted => 'Cancelada: este mercado se ha retirado.';

  @override
  String get hlOrderEndedLiquidated =>
      'Cancelada: la posición se ha liquidado.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Cancelada: se habría cruzado con otra de tus órdenes.';

  @override
  String get hlOrderEndedScheduled =>
      'Cancelada por una cancelación programada.';

  @override
  String get hlOrderEndedTriggered =>
      'Activada: se alcanzó el precio y se envió la orden.';

  @override
  String get hlOrderEndedRejected => 'Rechazada por Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Finalizada por Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Orden de $coin ejecutada';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take profit de $coin activado';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop loss de $coin activado';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Orden condicional de $coin enviada';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Tu posición en $coin se ha liquidado';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin está a $distance de su precio de liquidación ($price). Añade margen o reduce la posición.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'La financiación de $coin es alta: tu posición paga unos $amount al día.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Orden de $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Próxima financiación en $time: pagas unos $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Próxima financiación en $time: recibes unos $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin está a $distance de tu precio de take profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin está a $distance de tu precio de stop loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Presión compradora/vendedora';

  @override
  String get hlLayerPressureNote =>
      'Proporción comprada y vendida en los últimos 5 minutos';

  @override
  String get hlLayerBigTrades => 'Operaciones grandes';

  @override
  String get hlLayerBigTradesNote =>
      'Operaciones inusualmente grandes desde que abriste el gráfico';

  @override
  String get hlLayerOi => 'Señal de interés abierto';

  @override
  String get hlLayerOiNote =>
      'Se muestra tras 10 minutos en el gráfico, cuando se mueve con fuerza';

  @override
  String get hlLayerCrowd => 'Niveles de Predicciones';

  @override
  String get hlLayerCrowdNote =>
      'Probabilidad de llegar a un precio, según Predicciones';

  @override
  String get hlLayerMacro => 'Fechas de la Fed y de inflación';

  @override
  String get hlLayerMacroNote =>
      'Próxima decisión de la Fed e informe de inflación de EE. UU.';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent antes del $date';
  }

  @override
  String get hlChartFedDecision => 'Decisión de la Fed';

  @override
  String get hlChartUsInflation => 'Inflación de EE. UU.';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Interés abierto al alza: $percent en $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Interés abierto a la baja: $percent en $minutes min';
  }

  @override
  String get hlMarginAdd => 'Añadir margen';

  @override
  String get hlMarginRemove => 'Retirar margen';

  @override
  String get hlMarginAddExplain =>
      'Más margen aleja el precio de liquidación. Sale de tu efectivo disponible.';

  @override
  String get hlMarginRemoveExplain =>
      'Menos margen acerca el precio de liquidación. Vuelve a tu efectivo disponible.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Disponible: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Puedes retirar: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Apalancamiento después';

  @override
  String get hlMarginTooMuch => 'Es más de lo que puedes mover.';

  @override
  String get hlMarginAdded => 'Margen añadido';

  @override
  String get hlMarginRemoved => 'Margen retirado';

  @override
  String hlMarginStepUp(String coin) {
    return 'Cambiar el margen de $coin';
  }

  @override
  String get hlPositionMoney => 'Tu dinero en la posición';

  @override
  String get hlIfYouCloseNow => 'Si cierras ahora';

  @override
  String get hlMargin => 'Margen';

  @override
  String get hlPositionSizeExplain =>
      'El tamaño de la posición es lo que controla tu apalancamiento, no tu dinero. Al cerrar recuperas tu margen más la ganancia o la pérdida.';

  @override
  String get hlLiquidation => 'Liquidación';

  @override
  String hlLiqAway(String percent) {
    return 'a $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Sin precio de liquidación';

  @override
  String get hlMarginModeAdd => 'Añadir';

  @override
  String get hlMarginModeRemove => 'Retirar';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Añadir margen a $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Retirar margen de $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Añade $amount de tu saldo de Invertir a esta posición.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Saca $amount de esta posición y lo devuelve a tu saldo de Invertir.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'El precio de liquidación pasa de $from a $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Tu saldo de Invertir pasa de $from a $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Esto también cambia el apalancamiento y el modo de margen de tu posición abierta en $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin está en su límite de interés abierto. Las órdenes que aumenten una posición pueden rechazarse. Reducir o cerrar sigue funcionando.';
  }

  @override
  String get hlRejectTick =>
      'El precio no encaja con los saltos de precio de este mercado. Prueba con un precio más redondo.';

  @override
  String get hlRejectMinNotional => 'Las órdenes deben ser de al menos 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Esta orden solo puede reducir tu posición y la habría aumentado. Puede que la posición ya esté cerrada.';

  @override
  String get hlRejectPostOnly =>
      'Una orden solo maker no puede ejecutarse al momento. Aleja el precio del mercado.';

  @override
  String get hlRejectNoLiquidity =>
      'No había nadie con quien operar a ese precio. Inténtalo de nuevo o permite más deslizamiento.';

  @override
  String get hlRejectTpsl =>
      'El precio de take profit o stop loss está en el lado equivocado del precio actual.';

  @override
  String get hlRejectOiCap =>
      'Este mercado está en su límite de interés abierto, así que aumentar posiciones está en pausa. Puedes seguir reduciendo o cerrando.';

  @override
  String get hlRejectOracle =>
      'Ese precio está demasiado lejos del precio de mercado.';

  @override
  String amountMinimumInline(String amount) {
    return 'Mínimo $amount';
  }

  @override
  String get salSource => 'Fuente';

  @override
  String get portfolioStatVolume => 'Volumen operado';

  @override
  String get portfolioStatTrades => 'Operaciones';

  @override
  String get investingDeposit => 'Depósito para Invertir';

  @override
  String get predictionsDeposit => 'Depósito en Predicciones';

  @override
  String get walletActionsTitle => 'Centro financiero';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent del total';
  }

  @override
  String get shareHeaderLabel => 'Enviar a un amigo';

  @override
  String get bragPositionAction => 'Presume de esta posición';

  @override
  String get bragPositionActionSub => 'Una tarjeta con tu resultado';

  @override
  String get bragPortfolioAction => 'Presume de tu cartera';

  @override
  String get bragBarLabel => 'Comparte y presume';

  @override
  String get bragPortfolioBarLabel => 'Comparte tu cartera';

  @override
  String get bragPnlBarLabel => 'Comparte tus ganancias';

  @override
  String get bragMyPnl => 'Mis ganancias';

  @override
  String bragShareText(String title, String link) {
    return '$title en Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mi cartera de inversión';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count más',
      one: '+$count más',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Código';

  @override
  String get bragSinceYouBought => 'Desde la compra';

  @override
  String get bragAboutIt => 'Presúmelo';

  @override
  String get positionShareCardSub =>
      'Envía el mercado o presume de tu resultado';

  @override
  String get recoverYourAccountTitle => 'Recupera tu cuenta';

  @override
  String get barNeedAmount => 'Introduce un importe';

  @override
  String get barNeedLowerAmount => 'Reduce el importe';

  @override
  String get barNeedRaiseAmount => 'Aumenta el importe';

  @override
  String get barNeedRecipient => 'Añade un destinatario';

  @override
  String get barNeedNetwork => 'Elige una red';

  @override
  String get barNeedCoin => 'Elige una moneda';

  @override
  String get barNeedAddress => 'Pega una dirección';

  @override
  String get barNeedValidAddress => 'Revisa la dirección';

  @override
  String get barNeedTick => 'Marca la casilla para continuar';

  @override
  String get barNeedPin => 'Introduce tu PIN de 6 dígitos';

  @override
  String get barNeedPinAgain => 'Introduce el PIN otra vez';

  @override
  String get barNeedPinCreate => 'Crea';

  @override
  String get barNeedName => 'Introduce un nombre';

  @override
  String get barNeedCode => 'Introduce un código';

  @override
  String get barNeedPhrase => 'Introduce tus 12 palabras';

  @override
  String get passkeyChoiceHaveWallet => 'Ya tengo una cartera';

  @override
  String get startLogIn => 'Iniciar sesión';

  @override
  String get logInChoiceDescription => 'Elige cómo abres tu cartera.';

  @override
  String get logInWithWords => 'Usa tus 12 palabras';

  @override
  String get barNeedPublicKey => 'Pega una clave pública';

  @override
  String get barNeedNote => 'Escribe una nota';

  @override
  String get barNeedFee => 'Elige una comisión';

  @override
  String get barNeedPrice => 'Obteniendo un precio…';

  @override
  String get barNeedOption => 'Elige una opción';

  @override
  String get barNeedWallet => 'Elige una cartera';

  @override
  String get barNeedCheckAmount => 'Revisa el importe';

  @override
  String get barNeedWait => 'Un momento…';

  @override
  String get searchPredictionsOrManageAi =>
      'Busca predicciones o gestiona con IA';

  @override
  String get searchInvestmentsOrManageAi =>
      'Busca inversiones o gestiona con IA';

  @override
  String get searchOrManageAi => 'Busca o gestiona con IA';

  @override
  String get connectOwnAiTitle => 'Conecta tu propia IA';

  @override
  String get connectOwnAiSubtitle =>
      'Deja que Claude, ChatGPT o Grok gestionen tu cartera';

  @override
  String get financialHubAndSettings => 'Centro financiero y ajustes';

  @override
  String get portfolioStatsActive => 'Activas';

  @override
  String get portfolioStatsHistoric => 'Histórico';

  @override
  String get portfolioStatAtStake => 'Importe en juego';

  @override
  String get portfolioProfitLoss => 'Ganancias';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumentar el long · $amount',
        'other': 'Aumentar el short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reducir el long · $amount',
        'other': 'Reducir el short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Cerrar el long',
        'other': 'Cerrar el short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pasar a long · $amount',
        'other': 'Pasar a short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Tienes un long de $size $coin — esto lo aumenta',
        'other': 'Tienes un short de $size $coin — esto lo aumenta',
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
            'Tienes un long de $size $coin — esto lo reduce a $remaining $coin',
        'other':
            'Tienes un short de $size $coin — esto lo reduce a $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Tienes un long de $size $coin — esto lo cierra',
        'other': 'Tienes un short de $size $coin — esto lo cierra',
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
            'Tienes un long de $size $coin — esto lo cierra y abre un short de $remainder $coin',
        'other':
            'Tienes un short de $size $coin — esto lo cierra y abre un long de $remainder $coin',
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
        'long': 'Long reducido · $size $coin',
        'other': 'Short reducido · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long cerrado',
        'other': 'Short cerrado',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pasado a long · $size $coin',
        'other': 'Pasado a short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Total de inversiones';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount en camino a $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount volviendo de $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount no disponibles hasta que termine el reequilibrio';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Entrante $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Añadir $amount a Dólares';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side el mínimo en $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Poner el mínimo en $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount en $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Añadir $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Faltan $amount para el mínimo';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Aumenta tu Long',
        'other': 'Aumenta tu Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · paga $amount si ganas';
  }

  @override
  String get slipMoveFee => 'Comisión de traspaso';

  @override
  String get slipMoveFromDollars => 'Mover desde Dólares';

  @override
  String get slipMoveFromBitcoin => 'Mover desde Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Mover desde Invertir';

  @override
  String get slipMoveFromPredictions => 'Mover desde Predicciones';

  @override
  String get addMoneyToInvestments => 'Añadir dinero a Dólares';

  @override
  String get depositFromSpendingWallet => 'Tu billetera de gastos';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Tu billetera de gastos · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Obtén una dirección para enviar dólares';

  @override
  String get portfolioStatOpenPnl => 'Ganancias abiertas';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Enviar $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Mover $amount a $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered entregados · $remaining pendientes';
  }

  @override
  String get activityPartlyDone => 'Completado en parte';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount sigue en $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Tus $amount están en $balance. Toca para moverlos a Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Tus $amount están en $balance. El envío no se realizó';
  }

  @override
  String get usdReceiveDepositNow => 'Depositar ahora';

  @override
  String get usdReceiveFromYourWallet => 'Desde tu billetera';

  @override
  String get usdReceiveFromAnotherWallet => 'Desde otra billetera o exchange';

  @override
  String get receiveAnotherCrypto => 'Otra cripto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins y más';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first y $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'A tu billetera';

  @override
  String get usdWithdrawToAnotherWallet => 'A otra billetera o exchange';

  @override
  String get usdWithdrawNow => 'Retirar ahora';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Añadiendo $amount a Dólares';
  }

  @override
  String get slipStepPreparingPrediction => 'Preparando tu predicción';

  @override
  String get slipStepPreparingOrder => 'Preparando tu orden';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Poniendo $amount en $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Abriendo $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Está tardando más de lo esperado. Un momento, ya casi está.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Tus $amount están en Dólares. Toca para colocar.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'No se pudo añadir a Dólares. Tu bitcoin está volviendo.';

  @override
  String get slipFundingPriceMoved => 'El precio cambió demasiado rápido.';

  @override
  String get slipFundingRoundClosed =>
      'Esta ronda cerró antes de que llegara tu dinero.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'El precio cambió a $price mientras tu dinero se movía.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Esta ronda terminó mientras tu dinero se movía. Tus $amount están en Predicciones.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Tus $amount están en Predicciones. Toca para volver a intentarlo.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Tus $amount están en Invertir. Toca para volver a intentarlo.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Añadiendo $amount de margen a $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Tus $amount están en Dólares. Toca para añadir margen.';
  }

  @override
  String get positionProtectIt => 'Protégela';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Si $market baja a $price, esta posición se cierra y pierdes $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Si $market sube a $price, esta posición se cierra y pierdes $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Si $outcome pierde, pierdes $cost; si gana, recibes $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Moviendo $amount desde $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount movidos desde $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Moviendo $amount desde $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount movidos desde $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount desde $source no se movieron';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Ruta de $source ocupada, vamos por $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source va por $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Ruta de $source no disponible, vamos por $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Demasiado poco para ir directo desde $source, vamos por $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Tus $amount están en $balance. La orden no se realizó';
  }

  @override
  String get moneyStepConverting => 'Convirtiendo a pUSD';

  @override
  String get moneyStepConverted => 'Convertido a pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esperando a que llegue todo',
      two: 'Esperando a que lleguen ambos',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Llegó todo',
      two: 'Llegaron ambos',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Moviendo $amount1 de $source1 y $amount2 de $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Moviendo $amount de $count saldos';
  }

  @override
  String get moneyStepApproving => 'Aprobando el gasto';

  @override
  String get moneyStepApproved => 'Gasto aprobado';

  @override
  String get moneyStepConfirming => 'Confirmando el saldo';

  @override
  String get moneyStepConfirmed => 'Saldo confirmado';

  @override
  String get moneyStepCrediting => 'Abonando al saldo de trading';

  @override
  String get moneyStepCredited => 'Abonado al saldo de trading';

  @override
  String moneyStepBuying(String amount) {
    return 'Moviendo $amount a Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount movidos a Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Llegando a Bitcoin';

  @override
  String get moneyStepArrived => 'Llegó a Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Enviando $amount';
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
    return 'En $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count de $total llegaron';
  }

  @override
  String get moneyJourneyPlaced => '¡Realizada!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Reembolsado a tu dirección de $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Para moverlo, usa una billetera como MetaMask con la misma frase de recuperación.';

  @override
  String get cctpRefundContactSupport => 'Para moverlo, contacta con soporte.';

  @override
  String get portfolioSectionPnlCharts => 'Ganancias';

  @override
  String get portfolioSectionBalances => 'Posiciones';

  @override
  String balanceChangePastWeek(String change) {
    return '$change la última semana';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change el último mes';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change los últimos 3 meses';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change el último año';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change en total';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change desde el $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Sin cambios la última semana';

  @override
  String get balanceNoChangePastMonth => 'Sin cambios el último mes';

  @override
  String get balanceNoChangePast3Months => 'Sin cambios los últimos 3 meses';

  @override
  String get balanceNoChangePastYear => 'Sin cambios el último año';

  @override
  String balanceNoChangeSince(String date) {
    return 'Sin cambios desde el $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Sin cambios, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Tu saldo a lo largo del tiempo aparecerá aquí cuando tengas bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Tu saldo a lo largo del tiempo aparecerá aquí cuando tengas dólares';

  @override
  String get chartPeriodPastDay => 'Último día';

  @override
  String get chartPeriodPastWeek => 'Última semana';

  @override
  String get chartPeriodPastMonth => 'Último mes';

  @override
  String get chartPeriodPast3Months => 'Últimos 3 meses';

  @override
  String get chartPeriodPastYear => 'Último año';

  @override
  String get chartPeriodAllTime => 'Todo';

  @override
  String get chartNoChange => 'Sin cambios';

  @override
  String get pnlChartNoHistory =>
      'Tus ganancias aparecen tras tu primera posición.';

  @override
  String get balanceChartNoHistory =>
      'Tu historial de saldo empieza con tu primera transacción.';

  @override
  String get pnlChartEmpty =>
      'Tus ganancias aparecerán aquí cuando operes o hagas predicciones';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiciones',
      one: '1 posición',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Disponible para invertir';

  @override
  String get portfolioNoOpenPositions => 'Sin posiciones abiertas';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares participaciones · media $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'entrada $price';
  }

  @override
  String get activityOnItsWay => 'En camino';

  @override
  String get investingTradfi => 'Tradicional';

  @override
  String get purchaseShort => 'Comprar';

  @override
  String get categoryGroupDiscover => 'Descubrir';

  @override
  String get categoryGroupMarkets => 'Mercados';

  @override
  String get categoryGroupTopics => 'Temas';

  @override
  String get categoryGroupTrendingNow => 'Tendencias ahora';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mercados',
      one: '1 mercado',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Más activos';

  @override
  String get categoryStatToday => 'hoy';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. hoy';
  }

  @override
  String categoryAllOf(String group) {
    return 'Todo en $group';
  }

  @override
  String get searchHomeMovingNow => 'En movimiento';

  @override
  String get searchHomeTrendingPredictions => 'Predicciones en tendencia';

  @override
  String get barPickMarketGroup => 'Elige un grupo de mercados';

  @override
  String get barPickMarketGroupSub => 'o pide a Sal que encuentre uno';

  @override
  String get barShareWithFriends => 'Enviar a un amigo';

  @override
  String get barShareMarketSub => 'Envía el mercado o una predicción';

  @override
  String get barSharePositionSub => 'Envía el mercado o tu posición';

  @override
  String get shareTheMarket => 'Enviar el mercado';

  @override
  String get shareTheMarketSub => 'Reciben un enlace para verlo';

  @override
  String get shareThisPosition => 'Enviar esta posición';

  @override
  String get shareThisPositionSub => 'El mercado y cómo te va';

  @override
  String get sendThisPrediction => 'Enviar esta predicción';

  @override
  String get sendThisInvestment => 'Enviar esta inversión';

  @override
  String get sendThisPickSub => 'Reciben tu elección, lista para realizar';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome en $title';
  }

  @override
  String get portfolioInvestedLabel => 'Invertido';

  @override
  String get portfolioAvailableLabel => 'Disponible';

  @override
  String get balanceNoHistoryTitle => 'Aún no hay historial de saldo';

  @override
  String get balanceNoHistorySub => 'Empieza con tu primera transacción.';

  @override
  String balanceGoalLevel(int level) {
    return 'Nivel $level';
  }

  @override
  String get balanceLevelName0 => 'Siesta Kute';

  @override
  String get balanceLevelName1 => 'Moneda Kute';

  @override
  String get balanceLevelName2 => 'Pila Kute';

  @override
  String get balanceLevelName3 => 'Podio Kute';

  @override
  String get balanceLevelName4 => 'Maletín Kute';

  @override
  String get balanceLevelName5 => 'Bóveda Kute';

  @override
  String get balanceLevelName6 => 'Torre Kute';

  @override
  String get balanceLevelName7 => 'Lingotes Kute';

  @override
  String get balanceLevelName8 => 'Montón Kute';

  @override
  String get balanceLevelName9 => 'Corona Kute';

  @override
  String get balanceLevelName10 => 'Leyenda Kute';

  @override
  String get balanceLevelName11 => 'Fuera de las gráficas Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % hacia $goal';
  }

  @override
  String get balanceGoalsHeading => 'Metas';

  @override
  String get balanceGoalsTab => 'Metas';

  @override
  String get balanceLadderTitle => 'Niveles';

  @override
  String balanceLadderFrom(String amount) {
    return 'Desde $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Menos de $amount';
  }

  @override
  String get balanceGoalNext => 'Próxima meta';

  @override
  String balanceGoalToGo(String amount) {
    return 'Faltan $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Siguiente: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Pasar $amount a Dólares';
  }

  @override
  String get balanceGoalMovePlain => 'Pasar a Dólares';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Has superado $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin y dólares juntos. Sal hace como si nada.';

  @override
  String get pnlNoHistoryTitle => 'Aún no hay ganancias';

  @override
  String get pnlByVenue => 'Por plataforma';

  @override
  String get portfolioPnlAllVenues => 'Todo';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiciones fuera del gráfico (sin historial)',
      one: '1 posición fuera del gráfico (sin historial)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Sube $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Baja $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Ganas $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Pierdes $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'De posiciones cerradas';

  @override
  String get portfolioPnlOnOpen => 'En posiciones abiertas';

  @override
  String get portfolioPnlByProduct => 'Por producto';

  @override
  String get portfolioClosedPositions => 'Posiciones cerradas';

  @override
  String get portfolioBrowseInvesting => 'Explorar inversiones';

  @override
  String get dollarsStartInvesting => 'Empezar a invertir';

  @override
  String get activityFilterTrades => 'Operaciones';

  @override
  String get activityFilterPayouts => 'Pagos';

  @override
  String get activityFilterTransfers => 'Transferencias';

  @override
  String activityRowClosedLong(String coin) {
    return 'Cerrada · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Cerrada · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizado total';

  @override
  String get pnlStatUnrealisedAllTime => 'No realizado total';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Invertido en $venue';
  }

  @override
  String get pnlStatWinRate => 'Tasa de acierto';

  @override
  String get portfolioAllTime => 'Todo';

  @override
  String get barWhatIsThis => '¿Qué es esto?';

  @override
  String get barReceiveExplainSub => 'Sal te explica cómo funciona recibir';

  @override
  String get barReceiveQuestion =>
      'Explícame esta pantalla de recepción: el QR, la dirección Lightning, Unificado vs Solo Bitcoin vs Solo Lightning, y qué significa «También acepta»';

  @override
  String get barScannerLabel => '¿Qué puedo escanear?';

  @override
  String get barScannerQuestion =>
      '¿Qué puedo escanear con el escáner de Kute: direcciones, facturas, códigos QR, y qué pasa después de escanear?';

  @override
  String get barBackupLabel => '¿Por qué hacer una copia?';

  @override
  String get barBackupQuestion =>
      '¿Por qué debo hacer una copia de seguridad de mi cartera, qué es la frase de recuperación y cómo la guardo de forma segura?';

  @override
  String get barReceiptLabel => '¿Qué ha pasado aquí?';

  @override
  String get barReceiptQuestion =>
      'Explícame este recibo de transacción: qué se movió, las comisiones, el estado y qué significa cada línea';

  @override
  String get barAskSalSub => 'Pregunta a Sal sobre esta pantalla';

  @override
  String get barMoveMoney => 'Mover dinero';

  @override
  String get barMoveMoneySub => 'pregunta a Sal adónde debería ir';

  @override
  String get barAskWhatNext => 'Pregunta a Sal qué pasa ahora';

  @override
  String get barAskAboutKute => 'Pregunta a Sal sobre Kute';

  @override
  String get searchHomeRecent => 'Recientes';

  @override
  String get searchHomeClear => 'Borrar';

  @override
  String get searchScopeTitle => 'Buscar en';

  @override
  String get searchShowMore => 'Mostrar más';

  @override
  String get shareSendToAnyone => 'Enviar a cualquiera';

  @override
  String get shareSendToAnyoneSubtitle => 'Un enlace que reclaman con Kute';

  @override
  String get shareWhoIsItFor => '¿Para quién es?';

  @override
  String get shareFirstNameHint => 'Nombre (opcional)';

  @override
  String get shareCreateLink => 'Crear enlace';

  @override
  String get shareCreatingLink => 'Creando enlace';

  @override
  String get shareCreateFailed =>
      'No se ha podido crear el enlace. Inténtalo de nuevo.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount en Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, te he enviado $amount con Kute. Reclámalo aquí: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Te he enviado $amount con Kute. Reclámalo aquí: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, te he enviado una predicción en Kute: $outcome en $title, $amount. Reclámala: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Te he enviado una predicción en Kute: $outcome en $title, $amount. Reclámala: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, te he enviado una inversión en Kute: $outcome en $title, $amount. Reclámala: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Te he enviado una inversión en Kute: $outcome en $title, $amount. Reclámala: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Enlace enviado · esperando a que $name lo reclame';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Enlace enviado · pendiente de reclamar';

  @override
  String get shareLinkClaimedReady => 'Reclamado · listo para enviar';

  @override
  String get shareLinkPaid => 'Enviado';

  @override
  String get shareLinkCancelled => 'Cancelado';

  @override
  String get shareLinkExpired => 'Caducado';

  @override
  String get shareLinkCancel => 'Cancelar enlace';

  @override
  String get shareLinkCancelFailed =>
      'No se ha podido cancelar el enlace. Inténtalo de nuevo.';

  @override
  String get shareLinkShareAgain => 'Compartir de nuevo';

  @override
  String get sharePendingLinksTitle => 'Enlaces que has enviado';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name ha reclamado tus $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Se han reclamado tus $amount';
  }

  @override
  String get shareClaimedPromptBody =>
      'Envíalo ahora para terminar. Solo sale de tu cartera cuando lo confirmes.';

  @override
  String get shareSendNow => 'Enviar ahora';

  @override
  String get shareLater => 'Más tarde';

  @override
  String get storageWarningBackupTitle => 'Apunta tus 12 palabras';

  @override
  String get storageWarningBackupBody =>
      'Esta cartera está en este navegador. El navegador puede borrar los datos de un sitio si no lo abres durante 7 días. Tus 12 palabras son la única forma de recuperarla.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Añade Kute a tu pantalla de inicio';

  @override
  String get storageWarningHomeScreenBody =>
      'En la pantalla de inicio, Kute conserva sus datos aunque no lo abras durante un tiempo. Abre el menú Compartir y elige Añadir a pantalla de inicio. Allí Kute empieza vacío: toca Iniciar sesión e introduce tus 12 palabras.';

  @override
  String get storageWarningDockTitle => 'Añade Kute a tu Dock';

  @override
  String get storageWarningDockBody =>
      'En Safari, elige Archivo y luego Añadir al Dock. Así Kute se abre desde el Dock como una app propia, separada de Safari. Empieza vacío: elige Iniciar sesión e introduce tus 12 palabras.';

  @override
  String get shareSendFailed =>
      'No se ha podido enviar. Kute te lo volverá a pedir la próxima vez que se abra.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender te ha enviado $amount';
  }

  @override
  String get claimSomeone => 'Alguien';

  @override
  String claimMarketLine(String market) {
    return 'para una predicción en $market';
  }

  @override
  String get claimButton => 'Reclamar';

  @override
  String get claimClaiming => 'Reclamando';

  @override
  String get claimOnItsWay => 'En camino';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Llegará cuando $sender abra Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender te ha enviado una predicción';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender te ha enviado una inversión';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Esperando a que $sender lo envíe';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount ya está en tus Dólares';
  }

  @override
  String get claimPlacePrediction => 'Realizar la predicción';

  @override
  String get claimPlaceInvestment => 'Realizar la inversión';

  @override
  String get claimOpenMarket => 'Abrir el mercado';

  @override
  String get claimAlreadyClaimed => 'Este enlace ya se ha reclamado.';

  @override
  String get claimExpired => 'Este enlace ha caducado.';

  @override
  String get claimUnavailable => 'Este enlace no está disponible.';

  @override
  String get claimFailed => 'No se ha podido reclamar. Inténtalo de nuevo.';

  @override
  String get claimNeedsWallet =>
      'Tu cartera aún se está preparando. Inténtalo de nuevo en un momento.';

  @override
  String get shareMarketShareLink => 'Enviar el enlace';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Mira esto en Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% de probabilidad';
  }

  @override
  String get sendRecipientSearchHint => 'Nombre, teléfono o dirección cripto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nombre o dirección cripto';

  @override
  String get sendMoveToYourDollars => 'Mover a tus Dólares';

  @override
  String get sendMoveToYourBitcoin => 'Mover a tu Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Enviar a $name';
  }

  @override
  String get sendWhatSubtitle => '¿Qué envías?';

  @override
  String get sendWhatGift => 'Una predicción o inversión';

  @override
  String get sendDollarsTitle => 'Enviar dólares';

  @override
  String sendCoinTitle(String coin) {
    return 'Enviar $coin';
  }

  @override
  String get sendContacts => 'Contactos';

  @override
  String get sendToAFriend => 'Enviar a un amigo';

  @override
  String get sendToAFriendSub =>
      'Lo reclaman con Kute, sin necesidad de cartera';

  @override
  String get sendDollarsToAFriend => 'Envía dólares a un amigo';

  @override
  String get sendSomeoneElse => 'Otra persona';

  @override
  String get sendAllowContactsInSettings => 'Permite los contactos en Ajustes';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute solo puede mostrar los contactos que permitas';

  @override
  String get sendNoContactsMatch => 'Ningún contacto coincide';

  @override
  String get sendContactsSearchHint => 'Buscar contactos';

  @override
  String get sendContactsSeeYours => 'Ver tus contactos';

  @override
  String get sendContactsSeeYoursSub => 'Envía a amigos de tu agenda';

  @override
  String sendLinkToPhone(String phone) {
    return 'Enviar un enlace a $phone';
  }

  @override
  String get sendBadgeKute => 'En Kute';

  @override
  String get sendBadgeLightning => 'Dirección Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Desde tu Bitcoin';

  @override
  String get receiveFromYourDollars => 'Desde tus Dólares';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount en Dólares';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin y Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'No es una dirección de $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Enviar una predicción o inversión';

  @override
  String get sendPickMarketSub => 'Busca un mercado y luego elige el lado';

  @override
  String get sendPickMarketSearchHint => 'Buscar en predicciones e inversiones';

  @override
  String get sendPickMarketNoResults => 'No hay coincidencias';

  @override
  String get sendPickSideSub => 'Elige el lado que reciben';

  @override
  String get shareSendAgainWhatsApp => 'Volver a enviar por WhatsApp';

  @override
  String get shareSendAgainSms => 'Volver a enviar por SMS';

  @override
  String get sendToLabel => 'Enviar a';

  @override
  String get predictionsChance => 'probabilidad';

  @override
  String get actionSoon => 'Pronto';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Comprar dólares';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Este gestor de contraseñas no puede guardar tu cartera de Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'No admite la clave que Kute necesita, así que no se ha creado nada.';

  @override
  String get passkeyPrfUseApplePasswords => 'Usar Contraseñas de Apple';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Usar el Gestor de contraseñas de Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Elige Contraseñas cuando se te pregunte';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Elige el Gestor de contraseñas de Google cuando se te pregunte';

  @override
  String get passkeyPrfUsePhraseInstead => 'Usar una frase de recuperación';

  @override
  String get passkeyPrfTryAgain => 'Reintentar';

  @override
  String get passkeyPrfSignInTitle =>
      'Este gestor de contraseñas no ha devuelto tu clave de Kute';

  @override
  String get passkeyPrfSignInBody =>
      'No ha cambiado nada. Inténtalo de nuevo y elige el gestor de contraseñas que guarda tu passkey de Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'No admite la clave que Kute necesita para abrir tu cartera. Restaura con tu frase de recuperación.';

  @override
  String get passkeyPrfRestoreWithPhrase =>
      'Restaurar con tu frase de recuperación';

  @override
  String get passkeyChoiceWorksWithApple => 'Funciona con Contraseñas de Apple';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Funciona con el Gestor de contraseñas de Google';

  @override
  String get sendRecipientSendingTo => 'Enviando a';

  @override
  String get sendRecipientChange => 'Cambiar';

  @override
  String get sendOtherContacts => 'Otros contactos';

  @override
  String get chartSheetTitle => 'Gráfico';

  @override
  String get chartIndEmaNote => 'Tendencia a corto plazo, gira rápido';

  @override
  String get chartIndBb => 'Bandas de Bollinger';

  @override
  String get chartIndBbNote => 'Cuánto suele oscilar el precio';

  @override
  String get chartIndRsiNote => 'Si la compra o la venta está sobreextendida';

  @override
  String get chartIndMacdNote => 'El momento gira al alza o a la baja';

  @override
  String get chartIndVwapNote => 'Precio medio pagado, ponderado por volumen';

  @override
  String get chartIndVolumeNote => 'Cuánto se negoció en cada periodo';

  @override
  String get chartReset => 'Restablecer';

  @override
  String chartPaneLimit(String name) {
    return '$name desactivado: caben dos bajo el gráfico';
  }

  @override
  String get chartToolCursor => 'Cursor';

  @override
  String get chartToolHorizontalLine => 'Línea horizontal';

  @override
  String get chartToolPriceLine => 'Línea de precio';

  @override
  String get chartPriceLines => 'Líneas de precio';

  @override
  String get chartPriceLineNew => 'Nueva línea';

  @override
  String get chartPriceLineNewNote => 'Solo se comprueba con Kute abierto';

  @override
  String get chartPriceLineAbove => 'Por encima del precio';

  @override
  String get chartPriceLineBelow => 'Por debajo del precio';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Alcanzada el $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin alcanzó $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Tienes $count líneas de precio. Quita una para añadir otra.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Ese es el precio actual. Elige un nivel por encima o por debajo.';

  @override
  String get chartPriceLineTooFar =>
      'Está demasiado lejos del precio. Elige un nivel más cercano.';

  @override
  String get chartPriceLineRemoveTitle => '¿Quitar esta línea de precio?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin a $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Quitar';

  @override
  String get chartMoreTools => 'Más';

  @override
  String get chartColor => 'Color';

  @override
  String get chartBlueColor => 'Azul';

  @override
  String get chartLineSolid => 'Línea continua';

  @override
  String get chartLineDashed => 'Línea discontinua';

  @override
  String get chartExtendLine => 'Extender a la derecha';

  @override
  String get chartLock => 'Bloquear';

  @override
  String get chartUnlock => 'Desbloquear';

  @override
  String get chartDuplicate => 'Duplicar';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Toca el primer punto: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Ahora toca el segundo punto.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool sigue activo. Tócalo para parar.';
  }

  @override
  String get chartHintLocked => 'Bloqueado. Desbloquéalo para moverlo.';

  @override
  String get chartHintPickToolKeep =>
      'Elige una herramienta. Toca dos veces para dejarla activa.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Se negocia en $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind que se negocia en $venue a través de Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind que se negocia en Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'un contrato perpetuo sobre un token cripto';

  @override
  String get hlAboutKindStockPerp =>
      'un contrato perpetuo vinculado a acciones';

  @override
  String get hlAboutKindCommodityPerp =>
      'un contrato perpetuo vinculado a materias primas';

  @override
  String get hlAboutKindIndexPerp =>
      'un contrato perpetuo vinculado a un índice';

  @override
  String get hlAboutKindFxPerp =>
      'un contrato perpetuo sobre un par de divisas';

  @override
  String get hlAboutKindPreIpoPerp =>
      'un contrato perpetuo sobre una empresa privada antes de su OPV';

  @override
  String get hlAboutKindRatesPerp =>
      'un contrato perpetuo sobre tipos de interés';

  @override
  String get hlAboutKindPerp => 'un contrato perpetuo';

  @override
  String get hlAboutKindSpot => 'un token spot';

  @override
  String get hlAboutKindStockSpot => 'un token spot que replica una acción';

  @override
  String get hlAboutKindCommoditySpot =>
      'un token spot que replica una materia prima';

  @override
  String get hlAboutKindIndexSpot => 'un token spot que replica un índice';

  @override
  String get receiptAskWhatHappened => '¿Qué ha pasado aquí?';

  @override
  String receiptCardOnSide(String side) {
    return 'Voy con $side';
  }

  @override
  String get receiptCardEntryChance => 'Probabilidad al entrar';

  @override
  String get receiptCardCashedOut => 'Me salí';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Vendido por $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Esta vez no';

  @override
  String get receiptCardPaidOut => 'Pagado';

  @override
  String get receiptCardMoved => 'Movido';

  @override
  String get receiptEdgeNoBank => 'Ningún banco salió herido en este pago.';

  @override
  String get receiptEdgeSentNext => 'Enviado. Siguiente.';

  @override
  String get receiptEdgeLanded => 'Llegó. Sin rellenar formularios.';

  @override
  String get receiptEdgeIncoming =>
      'Va en camino. La paciencia es una función.';

  @override
  String get receiptEdgeMoved => 'El mismo dinero. Mejor sitio.';

  @override
  String get receiptEdgeStacked => 'Acumulé un poco más.';

  @override
  String get receiptEdgeTookSome => 'Saqué algo de la mesa.';

  @override
  String get receiptEdgeLockedIn => 'Decidido. Ahora a esperar.';

  @override
  String get receiptEdgeOnRecord => 'Mi predicción. Que conste.';

  @override
  String get receiptEdgeTookWin => 'Tomé la ganancia y me fui.';

  @override
  String get receiptEdgeCutIt => 'Lo corté. A otra cosa.';

  @override
  String get receiptEdgeInAndOut => 'Entrar y salir.';

  @override
  String get receiptEdgeWrongToday => 'Hoy fallé. Mañana vuelvo.';

  @override
  String get receiptEdgeLesson => 'Lección pagada por completo.';

  @override
  String get receiptEdgeCollected => 'Lo dije. Lo cobré.';

  @override
  String get receiptEdgeOpened => 'Dentro. Ahora le toca al mercado.';

  @override
  String get receiptResult => 'Resultado';

  @override
  String get categoryFilterPrompt => 'Filtrar';

  @override
  String activityPaidFrom(String source) {
    return 'Pagado desde $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Pagado desde $first y $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Siguiente · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset sube o baja · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset sube o baja · $minutes min';
  }

  @override
  String get sendFrequent => 'Frecuentes';

  @override
  String get sendAllContacts => 'Todos los contactos';

  @override
  String get shareCardReadyTitle => 'Tu tarjeta está lista';

  @override
  String shareCardToday(String change) {
    return '$change hoy';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Para $name';
  }

  @override
  String get shareCardForYou => 'Para ti';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, una jugada para ti';
  }

  @override
  String get shareCardPickForYou => 'Una jugada para ti';

  @override
  String get shareCardInvestmentForYou => 'Una inversión para ti';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, una inversión para ti';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return 'Gana $outcome';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'en bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Reclámalo en Kute';

  @override
  String get shareEdgeStockEarly => 'Algunos compramos antes de los titulares.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Sube un $change. De nada.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Te lo dije.';
  }

  @override
  String get shareEdgeStockDiscount => 'Descuento, no desastre.';

  @override
  String get shareEdgeStockPanic => 'Comprando mientras entras en pánico.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance dice que me adelanto, no que me equivoco.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return 'El $chance de la gente se equivoca.';
  }

  @override
  String get shareEdgePredictionDare => 'Toma el otro lado. Te reto.';

  @override
  String get shareEdgePredictionPolitics =>
      'Las encuestas son opiniones. Esto es dinero.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome o nada.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Gástalo con cabeza. O no.';

  @override
  String get shareEdgeMoneyFlex => 'Tómalo como un flex.';

  @override
  String get shareEdgeMoneyBitcoin =>
      'Bitcoin gratis. No se ve todos los días.';

  @override
  String get shareEdgeBragPattern => 'No es suerte. Es saber leer el mercado.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount mientras hacías scroll.';
  }

  @override
  String get shareEdgeBragStillTrading => 'En rojo, pero sigo operando.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Forjando carácter, $amount cada vez.';
  }

  @override
  String get shareEdgePatience => 'La paciencia también es una posición.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Probabilidad de $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount a $outcome';
  }

  @override
  String get bragMyPosition => 'Mi posición';

  @override
  String get shareCardOutcomeYes => 'Sí';

  @override
  String get shareCardOutcomeNo => 'No';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name cotiza a $price, sube un $change hoy';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name cotiza a $price, baja un $change hoy';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name cotiza a $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name cotiza a un precio implícito de $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name a $price el barril';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name a $price la onza';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name a $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Los mercados dan a $outcome un $chance de probabilidad';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Los mercados le dan un $chance de probabilidad';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorito: $outcome ($chance) ante $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorito: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance de ganar';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance de probabilidad de que ocurra';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance de probabilidad para $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance de probabilidad de que ocurra';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: $chance de probabilidad';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return 'El $chance dice que sí';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return 'El $chance dice que no';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance de probabilidad';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, un amigo te ha enviado';
  }

  @override
  String get claimCardFromFriend => 'Un amigo te ha enviado';

  @override
  String claimCardPickNamed(String name) {
    return '$name, un amigo te pasa una jugada';
  }

  @override
  String get claimCardPick => 'Un amigo te pasa una jugada';

  @override
  String get claimCardTapClaim => 'Es tuyo. Toca Reclamar.';

  @override
  String get bragWonCaps => 'Lo dije';

  @override
  String bragWonFrom(String entry) {
    return 'Ganada desde $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Pagué $paid · Cobré $payout';
  }

  @override
  String get bragWonAction => 'Presume de esta victoria';

  @override
  String get bragEdgeWonReceipts => 'Resuelto. Pruebas adjuntas.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Entré a $entry. Envejeció bien.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount por tener razón.';
  }

  @override
  String get challengeToggle => 'Lanza un reto';

  @override
  String get challengeToggleSub => 'Rétale a tomar el otro lado';

  @override
  String get challengeCaps => 'Te reto';

  @override
  String challengeCapsNamed(String name) {
    return '$name, te reto';
  }

  @override
  String get challengeCapsRecipient => 'Un amigo te reta';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, un amigo te reta';
  }

  @override
  String get challengeMySide => 'Mi lado';

  @override
  String get challengeFriendSide => 'Tu amigo';

  @override
  String get challengeYourSide => '¿Tu lado?';

  @override
  String challengeStake(String amount) {
    return '$amount para jugar, invito yo';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Voy con $side. ¿Me equivoco? Toma el otro lado.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Digo $side. ¿Te atreves?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Demuéstrame que me equivoco.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Elegí $side. Te toca.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Sin letra pequeña. Lo revisé.';

  @override
  String get shareEdgeMoneyMakeItText => 'Dinero, pero en formato mensaje.';

  @override
  String get shareEdgeMoneyLowBar => 'Más rápido que un banco. Poco mérito.';

  @override
  String get shareEdgeMoneyNoForms => 'Sin formularios. Sin rodeos.';

  @override
  String get shareEdgeMoneyActNatural => 'Sorpresa. Disimula.';

  @override
  String get shareEdgeMoneyInAdvance => 'De nada, por adelantado.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, sin preguntas.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Un regalo, no un préstamo. Creo.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'No te lo gastes todo de golpe.';

  @override
  String get shareEdgeMoneyGetUsed => 'No te acostumbres.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Enviado con cariño. Y algo de ego.';

  @override
  String get shareEdgeMoneyNoBank => 'No se consultó a ningún banco.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Manéjese con paciencia.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Acumula con responsabilidad.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Sermón no incluido.';

  @override
  String get shareEdgeMoneyTinySats => 'Pocos sats. Gran responsabilidad.';

  @override
  String get shareEdgeMoneySameDollars => 'Dólares digitales. Mismos dólares.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Efectivo, pero sin el sobre.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dólares. Sin cambio de aeropuerto.';

  @override
  String get shareEdgePickScreenshot => 'Lo digo yo. Hazle captura.';

  @override
  String get shareEdgePickSaidFirst => 'Archivado en: cosas que dije primero.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Respuesta definitiva.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'No es consejo. Es una opinión firme.';

  @override
  String get shareEdgePickDidReading => 'Hice los deberes. Casi todos.';

  @override
  String get shareEdgePickToldYouSo => 'Guardo esto para decir: te lo dije.';

  @override
  String get shareEdgePickConviction => 'La convicción me sienta bien.';

  @override
  String get shareEdgePickNotFree => 'Las opiniones son gratis. Esta no.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return 'Mis $amount dicen $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Poco drama. Mucha convicción.';

  @override
  String get shareEdgePickInsufferable => 'Si acierto, seré insoportable.';

  @override
  String get shareEdgePickRevolutionary =>
      'Apoyar al favorito. Revolucionario.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return 'El $chance coincide. Gente lista.';
  }

  @override
  String get shareEdgePickSafePick => 'Elección segura. Pero elección.';

  @override
  String get shareEdgePickWithOdds => 'Fui con lo probable. Qué escándalo.';

  @override
  String get shareEdgePickOnPurpose => 'Contra el favorito. A propósito.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Solo el $chance lo ve. Por mí, bien.';
  }

  @override
  String get shareEdgePickLongShot => 'Improbable. Sin más explicaciones.';

  @override
  String get shareEdgePickContrarian => 'A contracorriente, no despistado.';

  @override
  String get shareEdgeTopicDebates => 'Los debates son ruido. Los números, no.';

  @override
  String get shareEdgeTopicCoach => 'Hoy todo el mundo es entrenador.';

  @override
  String get shareEdgeTopicVolatility =>
      'Volatilidad incluida. Sin cargo extra.';

  @override
  String get shareEdgeTopicMinutes => 'Lee las actas. Todas.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Elige un lado. O solo mira.';

  @override
  String get shareEdgeMarketHasOdds => 'Opinar es gratis. Esto tiene números.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Todos expertos, hasta que se resuelve.';

  @override
  String get shareEdgeMarketGroupChat => 'Para el grupo: las probabilidades.';

  @override
  String get shareEdgeMarketHotTakes =>
      'Se admiten opiniones. Números adjuntos.';

  @override
  String get shareEdgeMarketJustMarket => 'No es consejo. Es el mercado.';

  @override
  String get shareEdgeMarketOddsMove =>
      'Los números se mueven. La pregunta, no.';

  @override
  String get shareEdgeMarketYourCall => 'Tú decides. Sin presión.';

  @override
  String get shareEdgeMarketDiscuss => 'A debatir. Con calma.';

  @override
  String get shareEdgeMarketWhereLand => '¿Y tú, de qué lado estás?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return 'El $chance dice $side. A debatir.';
  }

  @override
  String get shareEdgeMarketHarder => 'Sí o no. Más difícil de lo que parece.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Una pregunta. Dos respuestas.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance no es una garantía.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Pregunta simple. Emociones complejas.';

  @override
  String get shareEdgeMarketLikely => 'Probable no es seguro.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader lidera. Nada está decidido.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance no es una coronación.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Gráfico: $leader. Historia: ya veremos.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Favorito hoy. Pregunta mañana.';

  @override
  String get shareEdgeMarketCrowdedField => 'Muchos candidatos. Una respuesta.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader al $chance. Seguiremos informando.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Liderar no es ganar.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorito, pero no seguro.';

  @override
  String get shareEdgeMarketUpsets => 'Hay sorpresas. Y hay favoritos.';

  @override
  String get shareEdgeMarketGameDecides =>
      'Decide el partido. No los comentarios.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Los números no juegan el partido.';

  @override
  String get shareEdgeMarketScoreboard => 'Habla ahora. El marcador, después.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Atrévete.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Voy con $side. Quedas avisado.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Hablar es fácil. Elige un lado.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. ¿Miedo? Lo entiendo.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. A menos que sepas más.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Voy con $side. Te toca equivocarte.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, y no lo siento.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Elegí $side. El otro lado es tuyo.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Convénceme de lo contrario.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Nos vemos en la resolución.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Voy con $side. Trae pruebas.';
  }

  @override
  String get shareEdgeStockJustChart => 'No es consejo. Es un gráfico.';

  @override
  String get shareEdgeStockFeelings => 'Al gráfico le dan igual tus emociones.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Puede que te suene.';
  }

  @override
  String get shareEdgeStockActNormal => 'Día en verde. Actúa normal.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Calma. Solo es un $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'No digo que lo sabía. Pero lo sabía.';

  @override
  String get shareEdgeStockTomorrow => 'Sube hoy. Mañana no es mi problema.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'El verde le sienta bien a $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'El gráfico sube. El ego, estable.';

  @override
  String get shareEdgeStockDontClap => 'No aplaudas. Solo mira.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dos dígitos. Lo permito.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Sube un $change. ¿Bajistas, todo bien?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Día en rojo. Calma total.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Baja un $change. Aleja el zoom.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Caídas hay. El pánico es opcional.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Baja un $change. Arco de personaje.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Una caída, no un giro de guion.';

  @override
  String get shareEdgeStockStillHere => 'Baja hoy. Sigo aquí.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilidad: funciona como debe.';

  @override
  String get shareEdgeStockBadDay => 'Todo gráfico tiene un mal día.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Baja un $change. Respira hondo.';
  }

  @override
  String get shareEdgeStockRiveting => 'No pasó nada. Apasionante.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Día plano. Lo aburrido no se valora.';

  @override
  String get shareEdgeStockSideways => 'De lado también es una dirección.';

  @override
  String get shareEdgeStockSuspicious => 'Hoy sin drama. Sospechoso.';

  @override
  String get shareEdgeStockNap => 'El gráfico se echó una siesta.';

  @override
  String get shareEdgeStockPaintDry => 'Viendo secar la pintura. Con oficio.';

  @override
  String get shareEdgeStockUnchanged => 'Inalterado. Imperturbable.';

  @override
  String get shareEdgeStockShortUnbothered => 'En corto y tan tranquilo.';

  @override
  String get shareEdgeStockNotEverythingUp => 'No todo sube.';

  @override
  String get shareEdgeStockGravity => 'La gravedad también es una estrategia.';

  @override
  String get shareEdgeStockShortHype => 'Contra el hype. Con educación.';

  @override
  String get shareEdgeStockShortContrarian =>
      'Llevo la contraria. Con gráfico.';

  @override
  String get shareEdgeStockFlipSide => 'Alguien tiene que estar del otro lado.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Baja un $change. Según lo previsto.';
  }

  @override
  String get shareEdgeStockICanWait => 'Sube hoy. Puedo esperar.';

  @override
  String get shareEdgeBragQuietlyGreen => 'En verde, sin hacer ruido.';

  @override
  String get shareEdgeBragGreenSuits => 'El verde me sienta bien.';

  @override
  String get shareEdgeBragCopyMe => 'Lo explicaría, pero me copiarías.';

  @override
  String get shareEdgeBragHumbleWorking => '¿Humilde? Trabajando en ello.';

  @override
  String get shareEdgeBragNotVibes => 'Resultados, no vibes.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Sin sorpresa. Levemente satisfecho.';

  @override
  String get shareEdgeBragNotAPromise => 'Resultados pasados. No una promesa.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Captura antes de que cambie.';

  @override
  String get shareEdgeBragMainCharacter => 'Energía de protagonista.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Ahora estaré insoportable.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Esta es mi versión tranquila.';

  @override
  String get shareEdgeBragAllegedly => 'Gran cifra. Poco ego. Presuntamente.';

  @override
  String get shareEdgeBragStillAWin => 'Pequeña victoria. Pero victoria.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Roma no se hizo en un día.';
  }

  @override
  String get shareEdgeBragModest => 'Modesto. Como yo.';

  @override
  String get shareEdgeBragHumbled => 'Lección de humildad. Temporal.';

  @override
  String get shareEdgeBragRedPhase => 'El rojo es una fase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Menos $amount. Lección incluida.';
  }

  @override
  String get shareEdgeBragNotOut => 'Caído, no vencido.';

  @override
  String get shareEdgeBragGrowth => 'Publico mis pérdidas. Eso es crecer.';

  @override
  String get shareEdgeBragHumbleEra => 'Estoy en mi era humilde.';

  @override
  String get shareEdgeBragOnTheChin => 'Lo encajé. Con elegancia.';

  @override
  String get shareEdgeBragNotMyBest => 'Ni mi mejor día ni el último.';

  @override
  String get shareEdgeBragDignified => 'En rojo, pero con dignidad.';

  @override
  String get shareEdgeBragTuition => 'Las pérdidas son la matrícula.';

  @override
  String get shareEdgeBragNetCalm => 'Cero neto. Calma neta.';

  @override
  String get shareEdgeBragBalanced => 'Plano. Perfectamente equilibrado.';

  @override
  String get shareEdgeBragDidntPanic => 'Ni gané. Ni perdí. Ni me alteré.';

  @override
  String get shareEdgeBragUndefeated => 'El empate sigue invicto.';

  @override
  String get shareEdgeBragWithStyle => 'De lado, pero con estilo.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Nada que ver aquí. Lo comparto igual.';

  @override
  String get shareEdgeBragSteadyHands => 'Línea plana. Pulso firme.';

  @override
  String get shareEdgeBragBlinked => 'El mercado parpadeó. Yo no.';

  @override
  String get shareEdgeBragEvenTemper => 'Estable. Como mi carácter.';

  @override
  String get shareEdgeBragNoDrama => 'Cero drama. Cero cambios.';

  @override
  String get bragEdgeWonToldPolitely => 'Te lo dije. Con educación.';

  @override
  String get bragEdgeWonNormal => 'Tenía razón. Y no lo voy a restregar.';

  @override
  String get bragEdgeWonMyFavour => 'Resuelto a mi favor.';

  @override
  String get bragEdgeWonPaysSometimes => 'Tener razón paga. A veces.';

  @override
  String get bragEdgeWonAgreed => 'El mercado me dio la razón. Al final.';

  @override
  String get bragEdgeWonMySide => 'Mi lado cumplió.';

  @override
  String get bragEdgeWonThenPayout => 'Paciencia, y luego cobro.';

  @override
  String get bragEdgeWonNoNotes => 'Nada que objetar.';

  @override
  String get bragEdgeWonFutureSelf => 'Captura para mi yo del futuro.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Me adelanté. Luego acerté.';

  @override
  String get bragEdgeWonCollecting => 'Cobrando en silencio.';

  @override
  String get bragEdgeWonNotSurprised => 'Fingiría sorpresa. Pero no.';

  @override
  String get receiptEdgeSentNoHold => 'Enviado. Sin música de espera.';

  @override
  String get receiptEdgeSentBeforeBank =>
      'Hecho antes de que abriera el banco.';

  @override
  String get receiptEdgeSentDrama => 'El dinero se movió. El drama, no.';

  @override
  String get receiptEdgeSentBusinessDays => 'Segundos, no días hábiles.';

  @override
  String get receiptEdgeSentThankLater => 'Enviado. Ya me lo agradecerás.';

  @override
  String get receiptEdgeSentEfficient => 'Generoso y eficiente.';

  @override
  String get receiptEdgeSentOneTap => 'Un toque. Sin formularios.';

  @override
  String get receiptEdgeSentPaidUp => 'Pagado. A otra cosa.';

  @override
  String get receiptEdgeSentAdult => 'Saldado. Como un adulto.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount volaron en segundos.';
  }

  @override
  String get receiptEdgeSentSaga => 'Enviar dinero no debería ser una saga.';

  @override
  String get receiptEdgeReceivedCasual => 'Me pagaron. Disimulo.';

  @override
  String get receiptEdgeReceivedNoted => 'Recibido. Anotado. Agradecido.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount más rico. Sin inmutarme.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Llegó antes que el mensaje de gracias.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Entra dinero. Sube el ánimo.';

  @override
  String get receiptEdgeReceivedGrace => 'Recibido con elegancia.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Ni tuve que pedirlo dos veces.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Día de cobro, sin avisar.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Llegó. Sin bancos de por medio.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Acepto cumplidos y transferencias.';

  @override
  String get receiptEdgeIncomingAlmost => 'Casi aquí. No lo vigiles.';

  @override
  String get receiptEdgeIncomingLoading => 'Cargando. Mantén la calma.';

  @override
  String get receiptEdgeIncomingRefreshing => 'En camino. Recargar no ayuda.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'Está en camino. No estoy mirando.';

  @override
  String get receiptEdgeIncomingPending =>
      'Pendiente. Como casi todo lo bueno.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Entrando. Modo paciencia activado.';

  @override
  String get receiptEdgeIncomingSnacks => 'En camino. Snacks no incluidos.';

  @override
  String get receiptEdgeIncomingMinute => 'Lo bueno se hace esperar.';

  @override
  String get receiptEdgeIncomingMotion => 'Dinero en movimiento.';

  @override
  String get receiptEdgeIncomingWatched =>
      'Transferencia vigilada nunca llega.';

  @override
  String get receiptEdgeMovedFurniture => 'Cambiando los muebles de sitio.';

  @override
  String get receiptEdgeMovedDidntLose => 'Lo moví. No lo perdí.';

  @override
  String get receiptEdgeMovedPockets => 'De un bolsillo a otro.';

  @override
  String get receiptEdgeMovedRelocated => 'Dinero, reubicado.';

  @override
  String get receiptEdgeMovedNewRoom => 'Mismo dueño. Otra habitación.';

  @override
  String get receiptEdgeMovedHousekeeping =>
      'Tareas del hogar, versión dinero.';

  @override
  String get receiptEdgeMovedShuffle => 'Un reajuste estratégico.';

  @override
  String get receiptEdgeMovedGrownUp => 'Moviendo dinero como un adulto.';

  @override
  String get receiptEdgeMovedOrganised => 'Organizado. Por poco tiempo.';

  @override
  String get receiptEdgeMovedTidying => 'Solo ordenando un poco.';

  @override
  String get receiptEdgeMovedAllocating => 'Repartiendo. Con mucha calma.';

  @override
  String get receiptEdgeBoughtOverthink => 'No le di muchas vueltas.';

  @override
  String get receiptEdgeBoughtPile => 'Uno más al montón.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Acumulación silenciosa.';

  @override
  String get receiptEdgeBoughtToldNoOne =>
      'No se lo dije a nadie. Hasta ahora.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Compro. No adivino el momento.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount de convicción.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Primero, comprar. Luego, paciencia.';

  @override
  String get receiptEdgeBoughtNoise => 'Comprando. Ignorando el ruido.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Comprado. Sigo con mi día.';

  @override
  String get receiptEdgeBoughtShoes => 'Hay quien compra zapatos.';

  @override
  String get receiptEdgeSoldKeptCool => 'Vendí algo. Mantuve la calma.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Convertido. Sin arrepentirme. Aún.';

  @override
  String get receiptEdgeSoldDidntCheck =>
      'Vendido. No vuelvo a mirar el precio.';

  @override
  String get receiptEdgeSoldLiquidity => 'Liquidez, adquirida.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Me llevé el dinero. Dejé el drama.';

  @override
  String get receiptEdgeSoldSleeping => 'Vendido. Duermo bien.';

  @override
  String get receiptEdgeSoldCashPosition =>
      'El efectivo también es una posición.';

  @override
  String get receiptEdgeSoldDeliberately => 'Pasé a efectivo. A propósito.';

  @override
  String get receiptEdgeSoldPressed => 'Botón de vender: pulsado. Con calma.';

  @override
  String get receiptEdgeSoldLittleCash =>
      'Un poco de efectivo nunca viene mal.';

  @override
  String get receiptEdgePredictedCommitted => 'Comprometido. Casi del todo.';

  @override
  String get receiptEdgePredictedHardPart => 'Lo difícil es esperar.';

  @override
  String get receiptEdgePredictedSkin =>
      'Una opinión, ahora con algo en juego.';

  @override
  String get receiptEdgePredictedNails => 'Hecho. Uñas intactas.';

  @override
  String get receiptEdgePredictedTookSide => 'Elegí un lado. Mantuve la calma.';

  @override
  String get receiptEdgePredictedJustMySide => 'No es consejo. Es mi postura.';

  @override
  String get receiptEdgePredictedResolution => 'Nos vemos en la resolución.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount por $side. Fin del post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Entré. Subió. Salí.';

  @override
  String get receiptEdgeUpEgo => 'Me llevé la ganancia. El ego, no.';

  @override
  String get receiptEdgeUpWhileGreen => 'Me fui mientras estaba en verde.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Saber irse a tiempo es un arte.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Hasta aquí.';
  }

  @override
  String get receiptEdgeUpBooked => 'Ganancia al bolsillo.';

  @override
  String get receiptEdgeUpNoEncore => 'Salida en verde. Sin bis.';

  @override
  String get receiptEdgeUpGreed => 'La codicia no es una estrategia.';

  @override
  String get receiptEdgeUpDiscipline => 'Salí ganando. Rara disciplina.';

  @override
  String get receiptEdgeUpWinIsWin => 'Ganar es ganar.';

  @override
  String get receiptEdgeDownDignity => 'Corté la pérdida. Mantuve la dignidad.';

  @override
  String get receiptEdgeDownExits => 'Salir también es una habilidad.';

  @override
  String get receiptEdgeDownQuick => 'Equivocado, pero rápido en salir.';

  @override
  String get receiptEdgeDownLessonKept => 'Salí pronto. Me quedo la lección.';

  @override
  String get receiptEdgeDownStubborn => 'Mejor fuera que terco.';

  @override
  String get receiptEdgeDownTookL => 'Asumí la derrota. Guardé el recibo.';

  @override
  String get receiptEdgeDownNotMyDay => 'Cerrado. No era mi día.';

  @override
  String get receiptEdgeDownZeroTears => 'Salida en rojo. Cero lágrimas.';

  @override
  String get receiptEdgeDownHalfSkill => 'Reconocerlo es la mitad del trabajo.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Matrícula pagada.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Ida y vuelta. Sin recuerdos.';

  @override
  String get receiptEdgeFlatWiser => 'De vuelta al inicio. Más sabio.';

  @override
  String get receiptEdgeFlatZeroStress => 'Suma cero. Cero estrés.';

  @override
  String get receiptEdgeFlatNoHarm => 'Nadie salió herido.';

  @override
  String get receiptEdgeFlatShrugged =>
      'Al mercado le dio igual. A mí también.';

  @override
  String get receiptEdgeFlatStory => 'Resultado neto: una anécdota.';

  @override
  String get receiptEdgeLostNextQuestion => 'Siguiente pregunta.';

  @override
  String get receiptEdgeLostRudely => 'El mercado discrepó. Sin tacto.';

  @override
  String get receiptEdgeLostHumour => 'Perdí una. El humor, intacto.';

  @override
  String get receiptEdgeLostCompany => 'Equivocado, pero bien acompañado.';

  @override
  String get receiptEdgeLostOnMe => 'Esa fue culpa mía.';

  @override
  String get receiptEdgeLostConfidence =>
      'Cartera más ligera. Misma confianza.';

  @override
  String get receiptEdgeLostWrongly => 'Lo predije. Mal.';

  @override
  String get receiptEdgeLostGraceful => 'Perder con elegancia es un flex.';

  @override
  String get receiptEdgeLostOddsWereOdds =>
      'Las probabilidades eran las que eran.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Pasando página. Ya pasada.';

  @override
  String get receiptEdgeLostUpLesson =>
      'Una predicción menos. Una lección más.';

  @override
  String get receiptEdgePaidResolved => 'Resuelto. Recibido.';

  @override
  String get receiptEdgePaidNormal => 'Llegó el pago. Actúo normal.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return 'Pago completo: $amount.';
  }

  @override
  String get receiptEdgePaidCourtesy =>
      'Día de cobro, cortesía de tener razón.';

  @override
  String get receiptEdgeOpenedPulse => 'Posición abierta. Pulso normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Entré con calma. Saldré con calma.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Entré a $price. Anotado.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Dentro. Sin recargar cada minuto.';

  @override
  String get receiptEdgeOpenedSized => 'Convicción, en su justa medida.';

  @override
  String get receiptEdgeOpenedJustMine => 'No es consejo. Es mi operación.';

  @override
  String get receiptEdgeOpenedUnderstanding =>
      'El gráfico y yo nos entendemos.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mi entrada. Mi problema.';

  @override
  String get receiptEdgeOpenedEither => 'Listo para cualquier dirección.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mi jugada: $outcome en $title. Toma el otro lado o únete. $amount invito yo: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mi jugada: $outcome en $title. Toma el otro lado o únete. $amount invito yo: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Tomar el otro lado';

  @override
  String get claimChallengeSameSide => 'Mismo lado que tu amigo';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Tu amigo va con $outcome';
  }

  @override
  String get activityLatest => 'Recientes';

  @override
  String get activityEarlier => 'Anteriores';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader lidera · $chance';
  }

  @override
  String get predictAboveTarget => 'por encima del objetivo';

  @override
  String get predictBelowTarget => 'por debajo del objetivo';

  @override
  String get sendAPrediction => 'Enviar una predicción';

  @override
  String get sendAnInvestment => 'Enviar una inversión';

  @override
  String get sendAPredictionSub => 'Reciben la predicción que elijas';

  @override
  String get sendAnInvestmentSub => 'Reciben la inversión que elijas';

  @override
  String get sendPickOutcomeSub => 'Elige el resultado que reciben';

  @override
  String get sendPickAmountSub => '¿Cuánto reciben?';

  @override
  String get sendToAFriendLabel => 'A un amigo';

  @override
  String get sendPickRowSub =>
      'O una inversión. Busca un mercado, elige el lado';

  @override
  String get chartSheetChartType => 'Tipo de gráfico';

  @override
  String get chartGroupTrend => 'Tendencia';

  @override
  String get chartGroupMomentum => 'Momento';

  @override
  String get chartGroupVolatility => 'Volatilidad';

  @override
  String get chartGroupDisplay => 'Visualización';

  @override
  String get chartLogScaleNote => 'Mismo % de cambio, misma altura';

  @override
  String get chartYourTrades => 'Tus operaciones';

  @override
  String get chartYourTradesNote => 'Tus compras y ventas en este mercado';

  @override
  String get chartIndSmaNote => 'Tendencia a largo plazo, gira despacio';

  @override
  String get chartIndStNote => 'Un stop dinámico que gira con la tendencia';

  @override
  String get chartIndSrsiNote => 'Vaivenes rápidos de sobrecompra y sobreventa';

  @override
  String get chartIndAtrNote => 'Cuánto se mueve normalmente un periodo';

  @override
  String get chartIndIchimokuNote => 'Tendencia y niveles en una nube';

  @override
  String get chartIndPivotNote => 'Niveles de hoy, según el rango de ayer';

  @override
  String get chartIndAdxNote => 'Cuán fuerte es la tendencia';

  @override
  String get chartIndObvNote => 'Si el volumen respalda el movimiento';

  @override
  String get chartIndVp => 'Perfil de volumen';

  @override
  String get chartIndVpNote => 'Precios donde más se negoció';

  @override
  String chartPriceLimit(String name) {
    return '$name desactivado: caben cuatro sobre el precio';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Ajustes de $name';
  }

  @override
  String get chartParamLength => 'Longitud';

  @override
  String get chartParamFast => 'Rápida';

  @override
  String get chartParamSlow => 'Lenta';

  @override
  String get chartParamSignal => 'Señal';

  @override
  String get chartParamMultiplier => 'Multiplicador';

  @override
  String get chartParamRsiLength => 'Longitud del RSI';

  @override
  String get chartParamStochLength => 'Longitud estocástica';

  @override
  String get chartParamSmoothK => 'Suavizado %K';

  @override
  String get chartParamSmoothD => 'Suavizado %D';

  @override
  String get chartParamRows => 'Filas';

  @override
  String get chartParamSmoothing => 'Suavizado';

  @override
  String get chartParamConversion => 'Línea de conversión';

  @override
  String get chartParamBase => 'Línea base';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Desplazamiento';

  @override
  String get polyPeriodMatch => 'Partido';

  @override
  String get polyPeriodFullGame => 'Partido completo';

  @override
  String polyPeriodGame(int number) {
    return 'Partida $number';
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
  String get polyPeriodFirstHalf => '1.ª parte';

  @override
  String get polyPeriodSecondHalf => '2.ª parte';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return 'Periodo $number';
  }

  @override
  String get polyPeriodFirstFive => 'Primeras 5 entradas';

  @override
  String get polyPeriodFirstInning => '1.ª entrada';

  @override
  String get polyLineSetHandicap => 'Hándicap de sets';

  @override
  String get polyLineTotalGames => 'Total de juegos';

  @override
  String get polyLineTotalSets => 'Total de sets';

  @override
  String get polyLineTotalKills => 'Total de bajas';

  @override
  String get polyLineTotalRounds => 'Total de rondas';

  @override
  String get polyLineDuration => 'Duración';

  @override
  String get polyLineTeamTotals => 'Totales por equipo';

  @override
  String get polyLinePlayers => 'Jugadores';

  @override
  String polyLinesNotTrading(int count) {
    return 'Aún sin operar · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Decididos · $count';
  }

  @override
  String get polySideOver => 'Más';

  @override
  String get polySideUnder => 'Menos';

  @override
  String get sendPickCardSub => 'Elige un mercado, el lado y el importe';

  @override
  String get sendPredictionCta => 'Enviar predicción';

  @override
  String get sendInvestmentCta => 'Enviar inversión';

  @override
  String get sendPickYourFriend => 'Tu amigo';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who recibe $amount en $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side al $chance';
  }

  @override
  String get sendPickHowItWorks => 'Lo reclama y lo coloca con un toque';

  @override
  String get shareCardPredictionForYou => 'Una predicción para ti';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, una predicción para ti';
  }

  @override
  String get slipShareEnterAmount => 'Introduce un importe para enviar';

  @override
  String slipShareMinimum(String amount) {
    return 'Introduce al menos $amount para enviar';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Solo se puede enviar Sí en $outcome. Cambia a Sí para enviarlo.';
  }

  @override
  String get sendPickMarketHow =>
      'Busca un mercado, elige el lado y el importe, y toca Sal para enviarlo';

  @override
  String slipSendCta(String amount, String side) {
    return 'Enviar $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Solo se puede enviar Sí en $outcome';
  }

  @override
  String get sendPickChipFriend => 'Para enviar a un amigo';

  @override
  String get sendPickSearchHint => 'Buscar predicciones e inversiones';

  @override
  String get sendPickSheetTitle => 'Elige un regalo';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Elige un regalo para $name';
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
  String get sendPickBarPickOutcome => 'Elige un resultado';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Lo compras para $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Lo compras para un amigo';

  @override
  String get inviteCardCaps => 'Estás invitado';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount de descuento';
  }

  @override
  String get inviteCardFees => 'en las comisiones de Kute';

  @override
  String get inviteCardJoin => 'Únete a mí en Kute';

  @override
  String get inviteCardUseCode => 'Usa mi código al registrarte';

  @override
  String get shareEdgeInviteWelcome => 'Te traje aquí. De nada.';

  @override
  String get shareEdgeInviteGroupChat => 'Tu chat de grupo necesitaba esto.';

  @override
  String get shareEdgeInviteSurprised =>
      'Te han recomendado. Hazte el sorprendido.';

  @override
  String get shareEdgeInviteTwice => 'No me hagas pedirlo dos veces.';

  @override
  String get shareEdgeInviteChainLetter =>
      'No es una cadena. Es un poco mejor.';

  @override
  String get shareEdgeInviteCut =>
      'Yo me llevo una parte. Tú, un descuento. Todos contentos.';

  @override
  String get shareEdgeInviteFees => 'Menos comisiones. Las mismas opiniones.';

  @override
  String get shareEdgeInviteDog =>
      'El descuento es real. Al perro le da igual.';

  @override
  String get balanceGoalShareMyLevel => 'Compartir mi nivel';

  @override
  String get goalCardCaps => 'Mi nivel';

  @override
  String get shareEdgeGoalNotFlex => 'No es presumir. Solo es un nivel.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal lo ha mirado. Sigue sin impresionarse.';

  @override
  String get shareEdgeGoalNoRush => 'Nivel a nivel. Sin prisa.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nadie preguntó. Lo comparto igual.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal dice que no es nada. Lo dice mucho.';

  @override
  String get shareEdgeGoalOnPurpose => 'Subida lenta. A propósito.';

  @override
  String get shareEdgeGoalNoTrophy => 'Sin trofeo. Solo un perro y un nivel.';

  @override
  String get shareEdgeGoalYourTurn => 'Te toca. Sal espera.';

  @override
  String get receiveArrivesAsBitcoin => 'Llega como bitcoin';

  @override
  String get sendEmailNoLightning => 'Correo, sin dirección Lightning';

  @override
  String get barNeedLightningAddress => 'Sin dirección Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Realizando tu predicción';

  @override
  String get orderNoticePlacingOrder => 'Procesando tu orden';

  @override
  String get orderNoticeWaitingMoney => 'Esperando a que llegue tu dinero';

  @override
  String get orderNoticeConverting => 'Convirtiendo tus dólares';

  @override
  String get orderNoticeSettingUp => 'Configurando tu cuenta';

  @override
  String get orderNoticeSending => 'Enviando tu orden';

  @override
  String get orderNoticeConfirming => 'Confirmando con la plataforma';

  @override
  String get orderNoticePredictionPlaced => 'Predicción realizada';

  @override
  String get orderNoticeOrderPlaced => 'Orden enviada';

  @override
  String get orderNoticePredictionNotPlaced => 'Predicción no realizada';

  @override
  String get orderNoticeOrderNotPlaced => 'Orden no enviada';

  @override
  String get orderNoticeNotConfirmed => 'Aún sin confirmar';

  @override
  String get orderNoticeOpenToSee => 'Abre Kute para ver qué pasó.';

  @override
  String get orderNoticeProgressChannel => 'Órdenes en curso';

  @override
  String get orderNoticeProgressChannelDescription =>
      'El progreso de una predicción u orden mientras Kute está en segundo plano.';

  @override
  String get orderNoticeResultChannel => 'Resultados de órdenes';

  @override
  String get orderNoticeResultChannelDescription =>
      'Si una predicción u orden enviada mientras Kute estaba en segundo plano se completó.';

  @override
  String get predictionsInstant => 'Instantáneas';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 hora · 4 horas';

  @override
  String get categoryFiveMinuteMarkets => 'Mercados de 5 minutos';

  @override
  String predictRoundNow(String time) {
    return 'Ahora · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Aún sin precios';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · ganas $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset sube o baja · $length';
  }

  @override
  String get standingPlacingPrediction => 'Colocando tu predicción';

  @override
  String get standingPlacingOrder => 'Colocando tu orden';

  @override
  String get standingPlacingInvestment => 'Colocando tu inversión';

  @override
  String get standingPredictionPlaced => 'Predicción colocada';

  @override
  String get standingOrderPlaced => 'Orden colocada';

  @override
  String get standingPredictionFailed =>
      'Tu predicción no se colocó. El dinero está en Predicciones, disponible.';

  @override
  String get standingOrderFailed =>
      'Tu orden no se colocó. El dinero está en Inversión, disponible.';

  @override
  String get standingPredictionCancelled =>
      'Cancelado. El dinero se queda en Predicciones, disponible.';

  @override
  String get standingOrderCancelled =>
      'Cancelado. El dinero se queda en Inversión, disponible.';

  @override
  String standingPriceMoved(String price) {
    return 'El precio pasó a $price. Toca para colocar al nuevo precio.';
  }

  @override
  String get standingStagePlacing => 'Colocando';

  @override
  String get standingStageApproval => 'Necesita tu aprobación';

  @override
  String get activityDollarsYield => 'Rendimiento de Dólares';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punto $current de $total: toca el gráfico.';
  }

  @override
  String get chartHintFinishShape =>
      'Toca de nuevo el último punto para terminar.';

  @override
  String get chartToolGroupChannels => 'Canales';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Posiciones y medir';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Todas las herramientas: $group';
  }

  @override
  String get chartLineWidth => 'Grosor de línea';

  @override
  String get chartFillOpacity => 'Relleno';

  @override
  String get chartDrawingLabels => 'Etiquetas';

  @override
  String get chartTextSize => 'Tamaño del texto';

  @override
  String get chartFibLevels => 'Niveles';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Objetivo $price  $change';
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
  String get hlAdvTpNotPlaced => 'El take-profit no se colocó.';

  @override
  String get hlAdvSlNotPlaced => 'El stop-loss no se colocó.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'El take-profit y el stop-loss no se colocaron.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Solo se colocaron $placed de $total órdenes.';
  }

  @override
  String get hlAdvPartlyFilled => 'Orden ejecutada en parte';

  @override
  String get hlAdvStillOpen => 'Aún abierta';

  @override
  String get hlAdvRestStillOpen => 'El resto de la orden sigue abierto.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Una orden TWAP necesita al menos $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Tu orden TWAP se ejecuta durante $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Escalonada admite de $min a $max órdenes.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'El precio inicial y el final deben ser distintos.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Ambos precios deben estar por debajo del precio actual.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Ambos precios deben estar por encima del precio actual.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Este stop-loss está más allá del precio de liquidación estimado, así que la posición podría liquidarse antes.';

  @override
  String get hlAdvTrailingNotApproved =>
      'La orden se ejecutó, pero el trailing stop no se colocó porque no se aprobó.';

  @override
  String get getAppBannerTitle => 'Descarga la app de Kute';

  @override
  String get getAppBannerSubtitle => 'Disponible para iPhone y Android';

  @override
  String get chartPriceScale => 'Escala de precios';

  @override
  String get shareOpenInBrowserSafari =>
      'Esta página está abierta dentro de otra app. Para usar Face ID y conservar tu monedero, ábrela en Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Esta página está abierta dentro de otra app. Para usar una llave de acceso y conservar tu monedero, ábrela en Chrome.';

  @override
  String get shareOpenInAppBody => '¿Tienes la app de Kute? Ábrelo allí.';

  @override
  String get shareOpenInApp => 'Abrir en la app';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Cerrar con un Ledger no cancela las órdenes stop y take profit de la posición: cada cancelación necesita tu Ledger. Cancélalas en Órdenes para que no cierren una posición nueva.';

  @override
  String get maxChoiceDollars => 'Dólares';

  @override
  String get maxChoiceWallet => 'Dólares y Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Tu Bitcoin se cambia a dólares para esta orden.';

  @override
  String get passkeyFoundTitleOne => 'Hemos encontrado tu cartera';

  @override
  String get passkeyFoundTitleMany => 'Hemos encontrado tus carteras';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Está guardada con $method. Restáurala o crea una cartera nueva.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Están guardadas con $method. Restaura una o crea una cartera nueva.';
  }

  @override
  String get passkeyFoundRestore => 'Restaurar';

  @override
  String get passkeyFoundCreateNew => 'Crear una cartera nueva';

  @override
  String get passkeyFoundFindOlder => 'Buscar carteras antiguas';

  @override
  String get passkeyFoundFindNewer => 'Buscar carteras más recientes';

  @override
  String get passkeyReadyTitle => 'Crea tu cartera';

  @override
  String passkeyReadyBody(String method) {
    return '$method está listo. ¿Crear tu cartera con él?';
  }

  @override
  String get orderWaiting => 'En espera';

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
    return 'Comprar $outcome · a $price o menos';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Vender $outcome · a $price o más';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Ahora $now · se ejecuta a $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Se ejecuta a $price';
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
    return 'Ahora $now · $percent por encima de tu precio';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Ahora $now · $percent por debajo de tu precio';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Ahora $now · en tu precio';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent % transcurrido';
  }

  @override
  String get orderScreenYourPrice => 'Tu precio';

  @override
  String get orderScreenNow => 'Ahora';

  @override
  String orderScreenAbove(String percent) {
    return '$percent por encima';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent por debajo';
  }

  @override
  String get orderScreenFilledSoFar => 'Ejecutado hasta ahora';

  @override
  String get orderScreenChangePrice => 'Cambiar precio';

  @override
  String get orderScreenChangePriceSub =>
      'Arrastra la línea de tu precio en el gráfico';

  @override
  String get orderScreenCancel => 'Cancelar orden';

  @override
  String get orderScreenEnded => 'Ya no está en espera';

  @override
  String get webMovedTitle => 'Kute Money se ha mudado';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money está ahora en $address. Inicia sesión allí con $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money está ahora en $address. Apunta tus 12 palabras y luego inicia sesión allí con ellas.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Abrir $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Tu navegador o tu gestor de contraseñas guarda tu acceso como una llave de acceso. Conserva esa llave de acceso y siempre podrás volver a entrar.';

  @override
  String get restoreUsePasskeyWeb => 'Usar tu llave de acceso';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute no ha podido restaurar esta cartera con tu llave de acceso. Inténtalo de nuevo.';
}
