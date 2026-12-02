part of 'shopping_list_bloc.dart';

abstract class ShoppingListEvent extends Equatable {
  const ShoppingListEvent();

  @override
  List<Object?> get props => [];
}

class ShoppingListStarted extends ShoppingListEvent {
  const ShoppingListStarted();
}

class ShoppingListNoteCreated extends ShoppingListEvent {
  final String title;
  final String storeName;

  const ShoppingListNoteCreated({required this.title, this.storeName = ''});

  @override
  List<Object?> get props => [title, storeName];
}

class ShoppingListNoteDeleted extends ShoppingListEvent {
  final String noteId;
  const ShoppingListNoteDeleted(this.noteId);

  @override
  List<Object?> get props => [noteId];
}

/// Open a note's checklist (detail view).
class ShoppingListNoteOpened extends ShoppingListEvent {
  final String noteId;
  const ShoppingListNoteOpened(this.noteId);

  @override
  List<Object?> get props => [noteId];
}

/// Go back to the list of notes (index view).
class ShoppingListNoteClosed extends ShoppingListEvent {
  const ShoppingListNoteClosed();
}

/// Add an item. Goes to [noteId], else the open note, else the first note.
class ShoppingListItemAdded extends ShoppingListEvent {
  final String text;
  final String tag;
  final String? noteId;

  const ShoppingListItemAdded(this.text, {this.tag = 'Note', this.noteId});

  @override
  List<Object?> get props => [text, tag, noteId];
}

class ShoppingListItemToggled extends ShoppingListEvent {
  final String itemId;
  const ShoppingListItemToggled(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class ShoppingListItemRemoved extends ShoppingListEvent {
  final String itemId;
  const ShoppingListItemRemoved(this.itemId);

  @override
  List<Object?> get props => [itemId];
}
