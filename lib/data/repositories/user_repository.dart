import '../../domain/models/app_country.dart';
import '../../domain/models/app_notification.dart';
import '../../domain/models/family_group.dart';
import '../../domain/models/lifetime_stats.dart';
import '../../domain/models/saved_store.dart';
import '../../domain/models/user_profile.dart';

/// Everything about the user: profile, saved stores, family, alerts, location.
abstract class UserRepository {
  Future<UserProfile> getProfile();
  Future<LifetimeStats> getLifetimeStats();
  Future<List<SavedStore>> getSavedStores();
  Future<FamilyGroup> getFamilyGroup();
  Future<List<AppNotification>> getNotifications();

  /// Country from GPS. Used for the default currency.
  Future<AppCountry> detectCountry();
}
