import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'history_model.dart';
import 'history_service.dart';

final historyProvider =
    StateNotifierProvider<HistoryNotifier, List<ChatHistory>>(
      (ref) => HistoryNotifier(),
    );

class HistoryNotifier extends StateNotifier<List<ChatHistory>> {
  HistoryNotifier() : super([]) {
    loadHistory();
  }

  Future<void> loadHistory() async {
    state = await HistoryService.load();
  }

  Future<void> add(ChatHistory chat) async {
    state = [chat, ...state];
    await HistoryService.save(state);
  }

  Future<void> clear() async {
    state = [];
    await HistoryService.save(state);
  }
}
