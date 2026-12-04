import 'package:material_ui/material_ui.dart';

class MarcadorProvider extends ChangeNotifier {
    int puntosLocal = 0;
    int puntosVisitante = 0;
    int indiceTabla = 0; // esto es para indicar la pantalla en la que estoy


    void sumarPuntoLocal(int punto){
        puntosLocal += punto;
        notifyListeners();
    }

    void sumarPuntoVisitantel(int punto){
        puntosVisitante += punto;
        notifyListeners();
    }

    void restarPuntoLocal (){

      if( puntosLocal >0){
        puntosLocal -= 1;
      }
      notifyListeners();
    }
    void restarPuntoVisitante (){
      if(puntosVisitante > 0){
        puntosVisitante -= 1;
      }
      
      notifyListeners();
    }

    void reinicio () {
      puntosLocal = 0;
      puntosVisitante = 0;
      notifyListeners();
    } 

    void cambiarPantalla(int index){
      indiceTabla = index;
      notifyListeners();
    }

    String get mensajeGanador {
      if (puntosLocal > puntosVisitante) {
        return "Ha ganado el equipo local";
      }else if(puntosVisitante > puntosLocal ){
        return "Ha ganado el equipo visitante";
      }else{
        return "ha habido un empate!!!";
      }
    }
}