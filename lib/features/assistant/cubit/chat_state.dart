part of 'chat_cubit.dart';

@freezed
abstract class ChatState with _$ChatState {
  const factory ChatState({@Default([]) List<ChatMessage> messages}) =
      _ChatState;

  const ChatState._();

  /// True while the last message is still streaming.
  bool get isGenerating =>
      messages.isNotEmpty && messages.last.status == MessageStatus.streaming;
}
