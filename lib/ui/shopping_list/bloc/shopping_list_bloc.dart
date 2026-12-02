import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/grocery_repository.dart';
import '../../../domain/models/shopping_list_item.dart';
import '../../../domain/models/shopping_list_note.dart';

part 'shopping_list_event.dart';
part 'shopping_list_state.dart';

class ShoppingListBloc extends Bloc<ShoppingListEvent, ShoppingListState> {
  final GroceryRepository _repository;
  int _idSeed = 0;

  ShoppingListBloc({required this._repository}) : super(const ShoppingListState()) {
    on<ShoppingListStarted>(_onStarted);
    on<ShoppingListNoteCreated>(_onNoteCreated);
    on<ShoppingListNoteDeleted>(_onNoteDeleted);
    on<ShoppingListNoteOpened>(_onNoteOpened);
    on<ShoppingListNoteClosed>(_onNoteClosed);
    on<ShoppingListItemAdded>(_onItemAdded);
    on<ShoppingListItemToggled>(_onItemToggled);
    on<ShoppingListItemRemoved>(_onItemRemoved);
  }

  String _newId() => '${DateTime.now().microsecondsSinceEpoch}-${_idSeed++}';

  Future<void> _onStarted(
    ShoppingListStarted event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(status: ShoppingListStatus.loading));
    final notes = await _repository.getShoppingNotes();
    final presets = await _repository.getQuickAddPresets();
    emit(state.copyWith(
      status: ShoppingListStatus.loaded,
      notes: notes,
      quickAddPresets: presets,
    ));
  }

  void _onNoteCreated(ShoppingListNoteCreated event, Emitter<ShoppingListState> emit) {
    final title = event.title.trim();
    if (title.isEmpty) return;
    final note = ShoppingListNote(
      id: _newId(),
      title: title,
      storeName: event.storeName.trim(),
      dateLabel: 'Today',
      items: const [],
    );
    // Open the new note straight away so the user can start adding items.
    emit(state.copyWith(notes: [note, ...state.notes], selectedNoteId: note.id));
  }

  void _onNoteDeleted(ShoppingListNoteDeleted event, Emitter<ShoppingListState> emit) {
    final remaining = state.notes.where((note) => note.id != event.noteId).toList();
    if (state.selectedNoteId == event.noteId) {
      emit(state.copyWith(notes: remaining, clearSelection: true));
    } else {
      emit(state.copyWith(notes: remaining));
    }
  }

  void _onNoteOpened(ShoppingListNoteOpened event, Emitter<ShoppingListState> emit) {
    emit(state.copyWith(selectedNoteId: event.noteId));
  }

  void _onNoteClosed(ShoppingListNoteClosed event, Emitter<ShoppingListState> emit) {
    emit(state.copyWith(clearSelection: true));
  }

  void _onItemAdded(ShoppingListItemAdded event, Emitter<ShoppingListState> emit) {
    final text = event.text.trim();
    if (text.isEmpty) return;

    final item = ShoppingListItem(id: _newId(), text: text, isDone: false, tag: event.tag);
    var notes = state.notes;
    // Add to the given note, else the open note, else the first note.
    String? targetId =
        event.noteId ?? state.selectedNoteId ?? (notes.isEmpty ? null : notes.first.id);

    if (targetId == null) {
      final fallback = ShoppingListNote(
        id: _newId(),
        title: 'Quick Notes',
        storeName: '',
        dateLabel: 'Today',
        items: const [],
      );
      notes = [fallback, ...notes];
      targetId = fallback.id;
    }

    final noteId = targetId;
    emit(state.copyWith(
      notes: notes
          .map((note) => note.id == noteId ? note.copyWith(items: [item, ...note.items]) : note)
          .toList(),
    ));
  }

  void _onItemToggled(ShoppingListItemToggled event, Emitter<ShoppingListState> emit) {
    emit(state.copyWith(
      notes: state.notes.map((note) {
        return note.copyWith(
          items: note.items
              .map((item) => item.id == event.itemId ? item.copyWith(isDone: !item.isDone) : item)
              .toList(),
        );
      }).toList(),
    ));
  }

  void _onItemRemoved(ShoppingListItemRemoved event, Emitter<ShoppingListState> emit) {
    emit(state.copyWith(
      notes: state.notes.map((note) {
        return note.copyWith(
          items: note.items.where((item) => item.id != event.itemId).toList(),
        );
      }).toList(),
    ));
  }
}
