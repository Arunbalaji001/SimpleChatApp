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
  List<Object> get props => [msgs];
}

final class ChatHistoryError extends ChatHistoryState {
  @override
  List<Object> get props => [];
}
