import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeControllerProvider = StateNotifierProvider<HomeController, int>(
  (ref) => HomeController(),
);

class HomeController extends StateNotifier<int> {
  HomeController() : super(0);

  void increment() {
    state++;
  }
}
