/// Compile-time environment configuration loaded via:
/// `flutter run --dart-define-from-file=env/dev.json`
///
/// SECURITY: ONLY public/publishable client values belong here.
/// NEVER add `service_role`, DB passwords, R2 secrets, or `.p8` keys.
abstract final class AppEnv {
  static const appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static const cdnBaseUrl = String.fromEnvironment('CDN_BASE_URL');
  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
  );
  static const googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
  );

  static bool get isSupabaseConfigured =>
      supabaseUrl.startsWith('https://') &&
      !supabaseUrl.contains('YOUR_') &&
      supabasePublishableKey.isNotEmpty &&
      !supabasePublishableKey.contains('REPLACE_');
}
