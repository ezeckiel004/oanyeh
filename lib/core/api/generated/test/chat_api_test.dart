import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for ChatApi
void main() {
  final instance = OanyehApi().getChatApi();

  group(ChatApi, () {
    // Liste paginée des conversations actives de l'utilisateur
    //
    //Future<ConversationListResponse> chatListConversations({ int page, int limit }) async
    test('test chatListConversations', () async {
      // TODO
    });

    // Historique des messages avec pagination par curseur
    //
    //Future<MessageCursorResponse> chatListMessages(String conversationId, { String cursor, int limit }) async
    test('test chatListMessages', () async {
      // TODO
    });

    // Marque les messages reçus comme lus jusqu'à lastReadMessageId
    //
    //Future chatMarkRead(String conversationId, MarkReadRequest markReadRequest) async
    test('test chatMarkRead', () async {
      // TODO
    });

    // Envoie un message texte dans la conversation (fallback REST du WebSocket)
    //
    //Future<MessageView> chatSendMessage(String conversationId, SendMessageRequest sendMessageRequest) async
    test('test chatSendMessage', () async {
      // TODO
    });

  });
}
