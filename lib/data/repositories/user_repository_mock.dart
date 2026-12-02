import '../../domain/models/app_country.dart';
import '../../domain/models/app_notification.dart';
import '../../domain/models/family_group.dart';
import '../../domain/models/family_member.dart';
import '../../domain/models/lifetime_stats.dart';
import '../../domain/models/saved_store.dart';
import '../../domain/models/user_profile.dart';
import 'user_repository.dart';

/// Placeholder user data. Replace with Supabase auth/profile + a location service.
class UserRepositoryMock implements UserRepository {
  const UserRepositoryMock();

  @override
  Future<UserProfile> getProfile() async => const UserProfile(name: 'Shou Zhi', city: 'Kluang');

  @override
  Future<LifetimeStats> getLifetimeStats() async => const LifetimeStats(
        receiptsScanned: 24,
        cashLogs: 9,
        marketsVisited: 4,
      );

  @override
  Future<List<SavedStore>> getSavedStores() async => const [
        SavedStore(id: 's1', name: "Lotus's", country: AppCountry.my, isSaved: true),
        SavedStore(id: 's2', name: 'Jaya Grocer', country: AppCountry.my, isSaved: true),
        SavedStore(id: 's3', name: '99 Speedmart', country: AppCountry.my, isSaved: false),
        SavedStore(id: 's4', name: 'NTUC FairPrice', country: AppCountry.sg, isSaved: true),
        SavedStore(id: 's5', name: 'Sheng Siong', country: AppCountry.sg, isSaved: false),
      ];

  @override
  Future<FamilyGroup> getFamilyGroup() async => const FamilyGroup(
        name: 'Household',
        members: [
          FamilyMember(name: 'Shou Zhi', role: 'Owner'),
          FamilyMember(name: 'Mum', role: 'Member'),
        ],
      );

  @override
  Future<List<AppNotification>> getNotifications() async => const [
        AppNotification(
          id: 'a1',
          type: NotificationType.geofence,
          title: "You're at Jaya Grocer",
          message: "You've been here for 4 minutes. Want to log what you spent?",
          timeLabel: '5 min ago',
          isRead: false,
          storeName: 'Jaya Grocer',
        ),
        AppNotification(
          id: 'a2',
          type: NotificationType.budget,
          title: 'Budget check',
          message: "You've used 68% of your monthly budget.",
          timeLabel: '2 hours ago',
          isRead: false,
        ),
        AppNotification(
          id: 'a3',
          type: NotificationType.geofence,
          title: 'Pasar Pagi visit detected',
          message: 'Cash purchases are easy to forget. Log your spending?',
          timeLabel: 'Yesterday',
          isRead: true,
          storeName: 'Pasar Pagi',
        ),
      ];

  @override
  Future<AppCountry> detectCountry() async => AppCountry.my;
}
