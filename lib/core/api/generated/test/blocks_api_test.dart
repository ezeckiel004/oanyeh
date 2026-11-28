import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for BlocksApi
void main() {
  final instance = OanyehApi().getBlocksApi();

  group(BlocksApi, () {
    // Bloque un utilisateur et ferme immédiatement tout match/duo/chat commun
    //
    //Future<BlockItemView> blocksBlockUser(BlockUserRequest blockUserRequest) async
    test('test blocksBlockUser', () async {
      // TODO
    });

    // Liste des utilisateurs bloqués par le compte courant
    //
    //Future<BlockListResponse> blocksListBlockedUsers() async
    test('test blocksListBlockedUsers', () async {
      // TODO
    });

    // Lève un blocage existant (ne réactive pas automatiquement les anciens matchs)
    //
    //Future blocksUnblockUser(String blockedUserId) async
    test('test blocksUnblockUser', () async {
      // TODO
    });

  });
}
