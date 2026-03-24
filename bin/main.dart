import 'utils/utils.dart';

void main() async {
  await Database.instalacion(); // Es lo primero que se hace, instalarse para que esten las tablas y todo.
  String menu = Navegacion.incio; // Aqui decimos cual va a ser nuestra primera pantalla. 
  while (true) { // Esta es la maquina de estados,   y en cada pantalla la tengo que decir a que pantalla quiero que vaya despues. 
    switch (menu) { 
      case "principal":
        menu = Navegacion.principal();
        break;
      case "registro":
        menu = await Navegacion.registro();
        break;
      case "login":
        menu = await Navegacion.login();
        break;
      case "home":
        menu = Navegacion.home();
        break;
      case "buscar":  
        print("Estamos trabajando en esta opcion");
        menu = Navegacion.home();
        break;
    }
    if(menu == "salir") {
      print("Has elegido salir"); // Aqui no hay menu porque quiero que se vaya de todo
      break;
    }
  }
}
