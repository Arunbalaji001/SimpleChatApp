part of 'chat_history_cubit.dart';

sealed class ChatHistoryState extends Equatable {
  const ChatHistoryState();
}

final class ChatHistoryInitial extends ChatHistoryState {
  @override
  List<Object> get props => [];
}

final class ChatHistoryLoading extends ChatHistoryState {
  @override
  List<Object> get props => [];
}

final class ChatHistoryLoaded extends ChatHistoryState {
  final List<ChatMessage> msgs;
  const ChatHistoryLoaded({required this.msgs});

  @override
  bool operator ==(Object other) {
    return other.hashCode==hashCode;
  }

  @override
  List<Object> get props => [msgs];

  @override
  int get hashCode => identityHashCode(msgs);
}

final class ChatHistoryError extends ChatHistoryState {
  @override
  List<Object> get props => [];
}
