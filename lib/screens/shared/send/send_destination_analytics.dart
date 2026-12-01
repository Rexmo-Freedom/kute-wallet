// lib/screens/shared/send/send_destination_analytics.dart
//
// WHERE AN OUTSIDE SEND GOES (founder, 1 December 2026), without breaking
// the no-addresses rule. The send outcome events (`send_completed`,
// `send_failed`) carry:
//
//   * `dest_type`: kute_user | lightning_address | lnurl | invoice |
//     spark_address | onchain_address | coin_address | claim_link |
//     own_account | other. From the classification the send flow already
//     has: the SDK's prepared payment method, the resolved rail, and the
//     Send list's badge rule ([sendBadgeFor]: `@paykute.com` is Kute).
//   * `dest_provider`: for lightning_address and lnurl ONLY, the provider
//     behind the domain when it is on [kSendDestProviderAllowlist] (well-
//     known public wallets and exchanges), else `other`. A personal or
//     company domain can name a person, so it never leaves; the part
//     before the @ never leaves; `paykute.com` is `kute`.
//   * `dest_repeat` first | repeat | unknown, and `dest_send_count` (the
//     completed sends this device has made to that destination, this one
//     included), from the flow's own local history: the Spark history's
//     Lightning-address payments, the dollar / coin sends' activity rows.
//     Where no local history names the destination (an invoice, a Spark
//     or on-chain address, a claim link, another device), `unknown` and no
//     count.
//
// Never an address, invoice, Lightning address, name, phone number,
// pubkey, hash or id, and no one-way reference of a destination either
// (an address reference could be matched back from public data).

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' as breez;

import 'package:kute/models/swap_order_model.dart' show SwapOrder;
import 'package:kute/models/transactions_model.dart'
    show SparkTransaction, TransactionType;
import 'package:kute/screens/shared/send/send_contacts_list.dart'
    show SendPersonBadge, sendBadgeFor;
import 'package:kute/services/contacts/send_contacts_service.dart'
    show kKuteLightningDomain;

/// `dest_type` values.
abstract final class SendDestType {
  static const kuteUser = 'kute_user';
  static const lightningAddress = 'lightning_address';
  static const lnurl = 'lnurl';
  static const invoice = 'invoice';
  static const sparkAddress = 'spark_address';
  static const onchainAddress = 'onchain_address';
  static const coinAddress = 'coin_address';
  static const claimLink = 'claim_link';
  static const ownAccount = 'own_account';
  static const other = 'other';
}

/// Lightning address / LNURL domains of well-known public providers
/// (custodial wallets, exchanges and wallet services anyone can sign up
/// to), mapped to the `dest_provider` value. Anything else is `other`.
/// Only add a domain that is a public provider's, never a person's or a
/// small company's own.
const Map<String, String> kSendDestProviderAllowlist = {
  kKuteLightningDomain: 'kute',
  'walletofsatoshi.com': 'walletofsatoshi.com',
  // Wallet of Satoshi's LNURL host.
  'livingroomofsatoshi.com': 'walletofsatoshi.com',
  'strike.me': 'strike.me',
  'cash.app': 'cash.app',
  'coinos.io': 'coinos.io',
  'getalby.com': 'getalby.com',
  'blink.sv': 'blink.sv',
  'primal.net': 'primal.net',
  'zbd.gg': 'zbd.gg',
  'phoenixwallet.me': 'phoenixwallet.me',
  'speed.app': 'speed.app',
  'tryspeed.com': 'speed.app',
  'bitrefill.me': 'bitrefill.me',
  'binance.com': 'binance.com',
  'okx.com': 'okx.com',
  'kraken.com': 'kraken.com',
  'bybit.com': 'bybit.com',
  'stacker.news': 'stacker.news',
  'minibits.cash': 'minibits.cash',
  'npub.cash': 'npub.cash',
  'fountain.fm': 'fountain.fm',
  'wavlake.com': 'wavlake.com',
};

/// The `dest_provider` value for [domain]: the allowlisted provider, else
/// `other` (including a missing domain).
String sendDestProvider(String? domain) {
  var d = domain?.trim().toLowerCase() ?? '';
  if (d.startsWith('www.')) d = d.substring(4);
  return kSendDestProviderAllowlist[d] ?? SendDestType.other;
}

/// `{dest_type, dest_provider?}` for a Lightning-address or LNURL-pay send:
/// [address] the Lightning address the SDK resolved (`user@domain`), else
/// null; [lnurlDomain] the LNURL service's domain the SDK reports.
Map<String, Object> sendDestLnurl(
    {String? address, String? lnurlDomain, bool kuteRecipient = false}) {
  final a = address?.trim() ?? '';
  final at = a.lastIndexOf('@');
  final badge = sendBadgeFor(a.isEmpty ? null : a, kuteRecipient: kuteRecipient);
  if (badge == SendPersonBadge.kute) {
    return const {
      'dest_type': SendDestType.kuteUser,
      'dest_provider': 'kute',
    };
  }
  if (at > 0 && badge == SendPersonBadge.lightning) {
    return {
      'dest_type': SendDestType.lightningAddress,
      'dest_provider': sendDestProvider(a.substring(at + 1)),
    };
  }
  final provider = sendDestProvider(lnurlDomain);
  return {
    // An LNURL served from Kute's own domain is a Kute wallet too.
    'dest_type':
        provider == 'kute' ? SendDestType.kuteUser : SendDestType.lnurl,
    'dest_provider': provider,
  };
}

/// `{dest_type}` for an SDK-prepared send method (Spark address or
/// invoice, Bitcoin address, BOLT11).
Map<String, Object> sendDestForMethod(breez.SendPaymentMethod method) => {
      'dest_type': switch (method) {
        breez.SendPaymentMethod_BitcoinAddress() =>
          SendDestType.onchainAddress,
        breez.SendPaymentMethod_SparkAddress() => SendDestType.sparkAddress,
        breez.SendPaymentMethod_SparkInvoice() => SendDestType.sparkAddress,
        breez.SendPaymentMethod_Bolt11Invoice() => SendDestType.invoice,
        breez.SendPaymentMethod_CrossChainAddress() => SendDestType.coinAddress,
      },
    };

/// `{dest_type}` alone.
Map<String, Object> sendDestType(String type) => {'dest_type': type};

/// `{dest_repeat, dest_send_count}` from [count], the completed sends to
/// the destination with this one; `{dest_repeat: unknown}` when the local
/// history cannot say.
Map<String, Object> sendDestRepeat(int? count) => count == null || count < 1
    ? const {'dest_repeat': 'unknown'}
    : {
        'dest_repeat': count == 1 ? 'first' : 'repeat',
        'dest_send_count': count,
      };

/// Completed sends to the Lightning address [address] in [history] (case
/// insensitive), this one included: [sentPaymentId] is not counted twice
/// when the history already holds it.
int lnAddressSendCount(Iterable<SparkTransaction> history, String address,
    {String? sentPaymentId}) {
  final want = address.trim().toLowerCase();
  var n = 0;
  for (final t in history) {
    if (t.type != TransactionType.sent || t.id == sentPaymentId) continue;
    final d = t.details?.details;
    if (d is! breez.PaymentDetails_Lightning) continue;
    if ((d.lnurlPayInfo?.lnAddress?.trim().toLowerCase() ?? '') == want) n++;
  }
  return n + 1;
}

/// Sends to [address] (a coin on [networkTo]) in the activity rows
/// [orders], this one included: [orderId]'s own row is counted once
/// whether or not it is already in.
int coinAddressSendCount(Iterable<SwapOrder> orders,
    {required String address,
    required String coinTo,
    required String networkTo,
    required String orderId}) {
  final want = address.trim().toLowerCase();
  var n = 0;
  var own = false;
  for (final o in orders) {
    if (o.activityDirection != 'send') continue;
    if (o.withdrawalAddress.trim().toLowerCase() != want) continue;
    if (o.coinTo.toUpperCase() != coinTo.toUpperCase()) continue;
    if (o.networkTo.toUpperCase() != networkTo.toUpperCase()) continue;
    if (o.id == orderId) own = true;
    n++;
  }
  return own ? n : n + 1;
}
