/// Placeholder for the Supabase client wrapper.
///
/// A service wraps ONE external source and returns raw data. It knows nothing
/// about repositories; repositories call services. Planned flow:
/// `GroceryRepositoryRemote` -> `SupabaseService` -> PostgreSQL tables
/// (stores, transactions, line_items, ...).
class SupabaseService {
  const SupabaseService();

  // TODO: initialise Supabase and expose raw queries.
}
