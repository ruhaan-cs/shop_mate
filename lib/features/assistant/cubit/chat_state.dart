part of 'chat_cubit.dart';

@freezed
abstract class ChatState with _$ChatState {
  const factory ChatState({@Default([]) List<ChatMessage> messages}) =
      _ChatState;

  const ChatState._();

  /// Counts only: the bloc observer logs states, and chat text must never
  /// reach the logs or the crash breadcrumbs.
  @override
  String toString() =>
      'ChatState(messages: ${messages.length}, generating: $isGenerating)';

  /// True while the last message is still streaming.
  bool get isGenerating =>
      messages.isNotEmpty && messages.last.status == MessageStatus.streaming;
}
