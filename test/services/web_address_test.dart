// The web app's two addresses (services/web_address.dart): the one switch,
// which links name which host, which links are read as the web app's, and
// where the moved notice may be shown.

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/web_address.dart';

void main() {
  tearDown(WebAddress.debugReset);

  test('the switch ships on: links say app.kutemoney.com', () {
    expect(kKuteMoneyIsHome, isTrue);
    expect(WebAddress.publicHost, 'app.kutemoney.com');
    expect(WebAddress.hashBase, 'https://app.kutemoney.com/#');
  });

  test('flipping the switch moves every link to app.kutemoney.com', () {
    expect(WebAddress.publicHostFor(kuteMoneyIsHome: false),
        'app.kutewallet.com');
    expect(WebAddress.publicHostFor(kuteMoneyIsHome: true),
        'app.kutemoney.com');
    WebAddress.debugKuteMoneyIsHome = true;
    expect(WebAddress.publicOrigin, 'https://app.kutemoney.com');
    expect(WebAddress.hashBase, 'https://app.kutemoney.com/#');
  });

  test('links on either host are the web app, whatever the switch says', () {
    for (final on in [false, true]) {
      WebAddress.debugKuteMoneyIsHome = on;
      for (final host in ['app.kutewallet.com', 'app.kutemoney.com']) {
        expect(WebAddress.hashRouteOf('https://$host/#/s/p/rain?r=AB1'),
            '/s/p/rain?r=AB1');
        expect(WebAddress.hashRouteOf('https://$host/#/'), '/');
        expect(WebAddress.hashRouteOf('https://$host#/s/i/BTC'), '/s/i/BTC');
        expect(WebAddress.hashRouteOf('  https://${host.toUpperCase()}/#/x '),
            '/x');
      }
    }
  });

  test('anything else is not the web app', () {
    for (final link in [
      'http://app.kutewallet.com/#/s/p/rain',
      'https://app.kutewallet.com:8443/#/s/p/rain',
      'https://app.kutewallet.com/other/#/s/p/rain',
      'https://app.kutewallet.com/',
      'https://kutewallet.com/#/s/p/rain',
      'https://kutemoney.com/#/s/p/rain',
      'https://backend.kutewallet.com/m/predictions/rain',
      'https://app.kutemoney.com.evil.com/#/s/p/rain',
      'https://evilapp.kutemoney.com/#/s/p/rain',
      'not a link',
      '',
    ]) {
      expect(WebAddress.isAppLink(link), isFalse, reason: link);
    }
  });

  test('the old host is retired only with the switch on, on that host', () {
    WebAddress.debugPageHost = 'app.kutewallet.com';
    WebAddress.debugKuteMoneyIsHome = false;
    expect(WebAddress.onRetiredHost, isFalse);
    WebAddress.debugKuteMoneyIsHome = true;
    expect(WebAddress.onRetiredHost, isTrue);
    WebAddress.debugPageHost = 'APP.KUTEWALLET.COM';
    expect(WebAddress.onRetiredHost, isTrue);
    WebAddress.debugPageHost = 'app.kutemoney.com';
    expect(WebAddress.onRetiredHost, isFalse);
    WebAddress.debugPageHost = 'localhost';
    expect(WebAddress.onRetiredHost, isFalse);
    // Off the web (the VM): no page host at all.
    WebAddress.debugPageHost = null;
    expect(WebAddress.pageHost, isNull);
    expect(WebAddress.onRetiredHost, isFalse);
  });
}
