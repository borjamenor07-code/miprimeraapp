import 'dart:io';
import '../entities/entities.dart';
import '../utils/utils.dart';

abstract class Navegacion { 
  static String incio = "principal";

  static String principal(){
      String opcion;
      do {
        stdout.writeln("""Elige una de estas opciones:
          1. INICIAR SESION
          2. REGISTRARSE
          3. SALIR""");
          opcion = stdin.readLineSync() ?? "Error";
          if (_opcionInvalida(opcion, 3)) {
          stdout.writeln("Has introducido una opcion no valida");
          }
      } while (_opcionInvalida(opcion, 3));
      if (opcion == "1"){
        return "login";
      }else if (opcion == "2"){
        return "registro";
      }else{
      return "salir";
      }  
  }
  static Future<String>registro() async{
      String nombre;
      String nick;
      String password;
      Map<String, String> datos = {};
        do {
          stdout.writeln("""Registro:
          Introduce tu nombre""");
          nombre = stdin.readLineSync() ?? "Error";
          stdout.writeln("Introduce tu nick");
          nick = stdin.readLineSync() ?? "Error";
          stdout.writeln("Introduce tu contraseña");
          password = stdin.readLineSync() ?? "Error";
          if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
            stdout.writeln("Ningun campo puede estar vacio");
          }
          if (password.length < 6) {
            stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
          }
        } while (nombre.isEmpty ||
            nick.isEmpty ||
            password.isEmpty ||
            password.length <6); // isEmpty comprueba si el string esta vacio, si esta vacio devuelve false y repite el bucle

        datos = {"nombre":nombre, "nick":nick, "password":password};
        bool registrado = await Usuario.registro(datos);
        if (registrado) {
          print("Te has registrado correctamente");
          return "principal";
        } else {
          print("El usuario ya existe, vuelve a intentarlo");
          return "registro";
        }
  }
  static Future <String> login()async{
    String nick;
    String password;
      do {
        stdout.writeln(""" Login:
        Introduce tu nick""");
        nick = stdin.readLineSync() ?? "Error";
        stdout.writeln("Introduce tu contraseña");
        password = stdin.readLineSync() ?? "Error";
        if (nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningun campo puede estar vacio");
        }
      } while (nick.isEmpty ||
          password.isEmpty
        );
        bool logeado = await Sesion.login(nick, password);
        if (logeado) {
          print("Bienvenido ${Sesion.usuario!.nombre}");
          return "home";
        } else {
          print("Tu nick o contraseña son incorrectos, adios");
          return "principal";
        }
  }
  
  static String home(){
      String opcion;
      do {
        stdout.writeln("""Elige una de estas opciones:
          1. BUSCAR Y COMPRAR POKEMON
          2. QUIZ POKEMON
          3. COMPRAR ALEATORIA 
          4. MI EQUIPO
          5. SALIR""");
          opcion = stdin.readLineSync() ?? "Error";
          if (_opcionInvalida(opcion, 5)) { // Lo hemos refactorizado con un metodo realizado abajo.
          stdout.writeln("Has introducido una opcion no valida");
          }
      } while (_opcionInvalida(opcion, 5));
      
      switch(opcion){
        case "1":
          return "buscar";
        case "2":
          print("Esta opcion aun no esta disponible");
          return "home";
        case "3":
          print("Esta opcion aun no esta disponible");
          return "home";
        case "4":
          print("Esta opcion aun no esta disponible");
          return "home";
        default:
          return "principal";
      }
  }
  static Future <String> buscar() async {
      print("Escribe el nombre o el id del pokemos que quieres buscar");
      String respuesta = stdin.readLineSync() ?? "Error";
      await Pokemon.obtenerPokemon(respuesta);
      return "buscar";
    }

  static bool _opcionInvalida(String opcion, int numero){ // Con este metodo hemos podido refactorizarlo. Es privado porque solo llamo desde dentro de mi clase, nunca voy a llamarlo desde fuera de mi clase. Es para cuando en el main pongas Navegacion. no te salga y no te moleste.
    return (int.tryParse(opcion) ?? 0) > numero || (int.tryParse(opcion) ?? 0)< 1 ; // Si el return es true la opcion es invalida pero si es false la opcion es valida. El TryParse sirve para que si se escribe una palabra no se parse y nos de 0.
  } 
}
