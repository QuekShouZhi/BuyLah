part of 'shopping_list_bloc.dart';

enum ShoppingListStatus { initial, loading, loaded }

class ShoppingListState extends Equatable {
  final ShoppingListStatus status;
  final List<ShoppingListNote> notes;

  /// The note shown in the detail view. `null` shows the list of notes.
  final String? selectedNoteId;
  final List<String> quickAddPresets;

  const ShoppingListState({
    this.status = ShoppingListStatus.initial,
    this.notes = const [],
    this.selectedNoteId,
    this.quickAddPresets = const [],
  });

  ShoppingListNote? get selectedNote {
    for (final note in notes) {
      if (note.id == selectedNoteId) return note;
    }
    return null;
  }

  ShoppingListState copyWith({
    ShoppingListStatus? status,
    List<ShoppingListNote>? notes,
    String? selectedNoteId,
    List<String>? quickAddPresets,
    bool clearSelection = false,
  }) {
    return ShoppingListState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      selectedNoteId: clearSelection ? null : (selectedNoteId ?? this.selectedNoteId),
      quickAddPresets: quickAddPresets ?? this.quickAddPresets,
    );
  }

  @override
  List<Object?> get props => [status, notes, selectedNoteId, quickAddPresets];
}
