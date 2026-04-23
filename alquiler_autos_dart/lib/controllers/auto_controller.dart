import '../models/auto_model.dart';
import '../services/api_service.dart';

class AutoController {

  Future<void> registrarAuto(Auto auto) async {
    try {
      final data = {
        "marca": auto.marca,
        "modelo": auto.modelo,
        "valorAlquiler": auto.precio, 
        "anio": auto.anio.toString(), 
        "disponibilidad": auto.disponible, 
        "imagen": auto.imagen
      };



      await ApiService.registrarAuto(data);



    } catch (e) {
      print("ERROR en registrarAuto: $e");
      rethrow;
    }

  }
  
}