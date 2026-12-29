String? takeKutePair([Uri? endpoint]) => null;
String? takeKuteReview() => null;
bool takeKuteInbox() => false;
void listenKuteInbox(void Function(bool)? onWake) {}
bool get webInboxPushAvailable => false;
Future<String?> webInboxToken() async => null;

void listenKutePair(void Function()? onReady) {}
bool finishKutePair(String pair) => false;
