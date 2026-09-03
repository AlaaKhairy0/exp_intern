
import '../../features/authentication/data/models/login_response_model.dart';

/// Splits a display [name] into first and last for analytics (best-effort).
(String first, String last) appsFlyerSplitDisplayName(String? name) {
  if (name == null) return ('', '');
  final trimmed = name.trim();
  if (trimmed.isEmpty) return ('', '');
  final parts = trimmed.split(RegExp(r'\s+'));
  if (parts.length == 1) return (parts.single, '');
  return (parts.first, parts.sublist(1).join(' '));
}

/// Plain field names (before `af_` prefix) for [FireBaseHandling.convertToAppsFlyerParams].
Map<String, String> appsFlyerUserFieldParams(UserModel? user) {
  if (user == null) return {};
  final (first, last) = appsFlyerSplitDisplayName(user.name);
  return {
    'first_name': first,
    'last_name': last,
    'email': user.email ?? '',
    'phone': user.phoneNumber ?? user.userName ?? '',
  };
}

/// AppsFlyer SDK map keys (with `af_` prefix) for direct `logEvent` payloads.
Map<String, String> appsFlyerUserAfParams(UserModel? user) {
  final plain = appsFlyerUserFieldParams(user);
  return {for (final e in plain.entries) 'af_${e.key}': e.value};
}

void mergeAfUserParamsIfAbsent(Map<String, dynamic> eventValues, UserModel? user) {
  for (final e in appsFlyerUserAfParams(user).entries) {
    eventValues.putIfAbsent(e.key, () => e.value);
  }
}
