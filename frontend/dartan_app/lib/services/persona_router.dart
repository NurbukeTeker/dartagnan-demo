import 'eva_service.dart';
import 'nova_service.dart';
import 'atlas_service.dart';

class PersonaRouter {
  static Future<String> getResponse({
    required String persona,
    required String message,
  }) async {
    switch (persona) {
      case "eva":
        return EVAService.generate(message);

      case "nova":
        return NovaService.generate(message);

      case "atlas":
        return AtlasService.generate(message);

      default:
        return "Unknown persona.";
    }
  }
}
