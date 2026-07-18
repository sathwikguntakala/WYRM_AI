import 'package:google_generative_ai/google_generative_ai.dart';


class GeminiService {

  static const String apiKey =
      "YOUR_GEMINI_API_KEY";


  final model = GenerativeModel(
    model: "gemini-1.5-flash",
    apiKey: apiKey,
  );



  Future<String> sendMessage(
    String prompt,
  ) async {

    try {

      final response =
          await model.generateContent(
        [
          Content.text(prompt),
        ],
      );


      return response.text ??
          "No response received";


    } catch(e){

      return "Error: $e";

    }

  }

}