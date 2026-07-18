import 'package:google_generative_ai/google_generative_ai.dart';
import 'core/constants/api_constants.dart';

Future<void> checkModels() async {
  final models = await GoogleGenerativeAI.listModels(
    apiKey: ApiConstants.geminiApiKey,
  );

  for (final model in models) {
    print(model.name);
  }
}
