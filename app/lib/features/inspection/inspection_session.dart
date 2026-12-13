import '../../data/db/app_database.dart';
import '../../data/repo/item_repository.dart';
import '../../domain/enums.dart';
import '../../domain/intake_rules.dart';

/// 一轮验机在界面上的可变草稿。
///
/// 一审与二审各一个实例；页面里改的就是它，点保存时才转成
/// [InspectionDraft] 交给仓储（不落库直到签名通过）。
class InspectionSession {
  InspectionSession({
    Map<String, InspectionResult>? results,
    List<InspectionFileDraft>? pendingFiles,
    Set<String>? removedIds,
    List<Attachment>? storedFiles,
  }) : results = results ?? {},
       pendingFiles = pendingFiles ?? [],
       removedIds = removedIds ?? {},
       storedFiles = storedFiles ?? [];

  /// 步骤键 → 结论。
  final Map<String, InspectionResult> results;

  /// 还没落库的新附件。
  final List<InspectionFileDraft> pendingFiles;

  /// 用户点了删除、保存时要打墓碑的已有附件。
  final Set<String> removedIds;

  /// 库里已有的附件（只读展示，删除进 [removedIds]）。
  final List<Attachment> storedFiles;

  int get filled => filledCount(results);

  int get fails => failCount(results);

  bool get complete => filled == 15;

  Map<String, InspectionResult> get snapshot => Map.unmodifiable(results);

  int countFor(String stepKey) =>
      pendingFiles.where((f) => f.stepKey == stepKey).length +
      storedFiles.where((a) => a.stepKey == stepKey).length;

  List<Attachment> storedFor(String stepKey) =>
      storedFiles.where((a) => a.stepKey == stepKey).toList();

  void removeStored(String id) {
    removedIds.add(id);
    storedFiles.removeWhere((a) => a.id == id);
  }

  void removePending(int index) => pendingFiles.removeAt(index);

  InspectionDraft toDraft() => InspectionDraft(
    results: Map.of(results),
    files: List.of(pendingFiles),
    removedAttachmentIds: removedIds.toList(),
  );
}
