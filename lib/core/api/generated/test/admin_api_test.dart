import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for AdminApi
void main() {
  final instance = OanyehApi().getAdminApi();

  group(AdminApi, () {
    // Crée une question avec obligatoirement ses variantes WITH_FAITH et WITHOUT_FAITH (R3)
    //
    //Future<AdminQuestionView> adminCreateQuestion(AdminCreateQuestionRequest adminCreateQuestionRequest) async
    test('test adminCreateQuestion', () async {
      // TODO
    });

    // Détail d'un signalement (uniquement le contexte signalé, jamais les réponses non révélées)
    //
    //Future<AdminReportDetailResponse> adminGetReportDetail(String reportId) async
    test('test adminGetReportDetail', () async {
      // TODO
    });

    // Liste paginée des questions et de leurs deux variantes (ADMIN)
    //
    //Future<AdminQuestionListResponse> adminListQuestions({ int page, int limit, int tierNumber, QuestionStatus status }) async
    test('test adminListQuestions', () async {
      // TODO
    });

    // Liste paginée des signalements pour modération (MODERATOR / ADMIN)
    //
    //Future<AdminReportListResponse> adminListReports({ int page, int limit, ReportStatus status }) async
    test('test adminListReports', () async {
      // TODO
    });

    // Traite un signalement et applique une action de modération tracée
    //
    //Future<AdminReportDetailResponse> adminResolveReport(String reportId, AdminResolveReportRequest adminResolveReportRequest) async
    test('test adminResolveReport', () async {
      // TODO
    });

    // Met à jour une question ou ses variantes (ADMIN)
    //
    //Future<AdminQuestionView> adminUpdateQuestion(String questionId, AdminUpdateQuestionRequest adminUpdateQuestionRequest) async
    test('test adminUpdateQuestion', () async {
      // TODO
    });

    // Publie ou archive une question (publication bloquée si les 2 variantes R3 manquent)
    //
    //Future<AdminQuestionView> adminUpdateQuestionStatus(String questionId, AdminUpdateQuestionStatusRequest adminUpdateQuestionStatusRequest) async
    test('test adminUpdateQuestionStatus', () async {
      // TODO
    });

  });
}
