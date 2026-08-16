import 'package:get_it/get_it.dart';

import '../network/api_client.dart';
import '../storage/secure_storage_service.dart';
import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/logic/auth_cubit.dart';
import '../../features/dashboard/data/wallet_repository.dart';
import '../../features/dashboard/logic/wallet_cubit.dart';
import '../../features/history/logic/history_cubit.dart';
import '../localization/language_cubit.dart';
import '../../features/exchange/data/exchange_repository.dart';
import '../../features/bills/data/bill_repository.dart';
import '../../features/bills/logic/bill_cubit.dart';
import '../../features/exchange/logic/exchange_cubit.dart';
import '../../features/kyc/data/kyc_repository.dart';
import '../../features/kyc/logic/kyc_cubit.dart';
import '../../features/notifications/data/notification_repository.dart';
import '../../features/notifications/logic/notification_badge_cubit.dart';
import '../../features/notifications/logic/notifications_cubit.dart';
import '../../features/settings/data/settings_repository.dart';
import '../../features/settings/logic/settings_cubit.dart';
import '../../features/transfer/data/transfer_repository.dart';
import '../../features/transfer/logic/transfer_cubit.dart';
import '../../features/referral/data/referral_repository.dart';
import '../../features/referral/logic/referral_cubit.dart';
import '../../features/withdrawal/data/withdrawal_repository.dart';
import '../../features/withdrawal/logic/withdrawal_cubit.dart';

/// ============================================================
/// Dependency Injection — GetIt Service Locator
/// ============================================================
/// Registers all services and repositories that the app needs.
///
/// WHY GetIt:
///   - Simple service locator pattern
///   - No code generation needed (unlike injectable)
///   - Access any registered service from anywhere: getIt<MyService>()
///   - Lazy singletons: created only when first accessed
///
/// HOW IT WORKS:
///   1. Call setupDependencies() once in main.dart
///   2. Access services anywhere: getIt<SecureStorageService>()
///   3. Services are singletons — one instance shared everywhere
///
/// REGISTRATION ORDER MATTERS:
///   Services that depend on others must be registered AFTER
///   their dependencies.
/// ============================================================

/// Global GetIt instance — accessible from anywhere
final GetIt getIt = GetIt.instance;

/// Call this once in main.dart before runApp()
Future<void> setupDependencies() async {
  // ── Core Services (no dependencies) ─────────────────────
  // These are the foundation — other services depend on them.

  getIt.registerLazySingleton<SecureStorageService>(() => SecureStorageService());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<SecureStorageService>()));
  
  // Phase I: Language Cubit (Global)
  getIt.registerLazySingleton<LanguageCubit>(() => LanguageCubit(getIt<SecureStorageService>()));

  // ── Feature Repositories (added in future phases) ───────
  // Phase 2: AuthRepository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      apiClient: getIt<ApiClient>(),
      storageService: getIt<SecureStorageService>(),
    ),
  );
  // Phase 3: WalletRepository
  getIt.registerLazySingleton<WalletRepository>(
    () => WalletRepository(getIt<ApiClient>()),
  );
  // Phase 4: TransferRepository
  getIt.registerLazySingleton<TransferRepository>(
    () => TransferRepository(getIt<ApiClient>()),
  );
  // Phase 5: BillRepository
  // Phase 6: ExchangeRepository
  getIt.registerLazySingleton<ExchangeRepository>(
    () => ExchangeRepository(getIt<ApiClient>()),
  );
  // Phase 7: KycRepository, NotificationRepository, etc.
  getIt.registerLazySingleton<KycRepository>(
    () => KycRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<BillRepository>(
    () => BillRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ReferralRepository>(
    () => ReferralRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<WithdrawalRepository>(
    () => WithdrawalRepository(getIt<ApiClient>()),
  );

  // ── Feature Cubits (added in future phases) ─────────────
  // Phase 2: AuthCubit
  // We register it as a factory because we might need a fresh instance if user logs out,
  // or as lazy singleton if it lives globally. For global auth state, singleton is fine.
  getIt.registerLazySingleton<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>(), getIt<KycRepository>()),
  );
  // Phase 3 & H: Wallet & History Cubits
  getIt.registerFactory<WalletCubit>(
    () => WalletCubit(getIt<WalletRepository>()),
  );
  getIt.registerFactory<HistoryCubit>(
    () => HistoryCubit(getIt<WalletRepository>()),
  );
  getIt.registerLazySingleton<NotificationBadgeCubit>(
    () => NotificationBadgeCubit(getIt<NotificationRepository>()),
  );
  getIt.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(getIt<NotificationRepository>()),
  );
  // Phase 4: TransferCubit
  getIt.registerFactory<TransferCubit>(
    () => TransferCubit(getIt<TransferRepository>()),
  );
  // Phase 6: ExchangeCubit
  getIt.registerFactory<ExchangeCubit>(
    () => ExchangeCubit(getIt<ExchangeRepository>()),
  );
  // Phase 7: KycCubit
  getIt.registerFactory<KycCubit>(
    () => KycCubit(getIt<KycRepository>()),
  );
  // Phase F: SettingsCubit
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
  // Phase G: BillCubit
  getIt.registerFactory<BillCubit>(
    () => BillCubit(getIt<BillRepository>()),
  );
  getIt.registerFactory<ReferralCubit>(
    () => ReferralCubit(getIt<ReferralRepository>()),
  );
  getIt.registerFactory<WithdrawalCubit>(
    () => WithdrawalCubit(getIt<WithdrawalRepository>(), getIt<WalletRepository>()),
  );
  // etc.
}
