import 'package:mysql1/mysql1.dart';

import '../entities/usuario.dart';
import 'utils.dart';
abstract class Sesion {
  static Usuario? usuario;

  static Future<bool> login(String nick, String password) async{
    MySqlConnection conn = await Database.obtenerConexion();
    var respuesta = await conn.query(
      'SELECT * FROM users WHERE nick = ?', 
      [nick]
    );
    bool noExiste = respuesta.isEmpty;  // isEmpty significa que esta vacio
    if(noExiste || respuesta.first[3] !=password){ // La respuesta.first[0] es el primer elemento de una lista. Es un iterable
      // Como el usuario no existe o la contraseña no coincide, devolvemos false           
      await conn.close();
      return false;
    }
      // Como el usuario existe y la contraseña coincide, creo el usuario de la sesion y devuelvo true
      await conn.close();
      usuario = Usuario(
        respuesta.first[0],
        respuesta.first[1],
        respuesta.first[2],
        respuesta.first[3]
      );
      return true;
  }
}