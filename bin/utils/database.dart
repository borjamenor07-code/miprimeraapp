import 'package:mysql1/mysql1.dart';  //Es una clase que vamos a utilizar como interaccion con nuestra base de datos. Para que esto funcione tienes que meterte en pubspec.yaml y en dependencies tienes que poner ---> mysql1: ^0.20.0 

abstract class Database {  // Una clase es abstracta (abstract palabra reservada) cuando no queremos que se creen objetos sobre ella
  static final String _host ="localhost"; // 127.0.0.1 ---> IP del localhost en todos los dispositivo
  static final int _port = 3306;      // Los metodos y las propiedades pueden ser estaticos, significa que podemos utilzarlos sin la necesidad de crear un objeto. Lo normal si una clase es abstracta es que los metodos o las propiedades sean estaticos
  static final String _user = "root";
  static final String _dbName = "miprimera_db";
 
  static Future<void> instalacion() async{ // async avisa al metodo que hay un await. Void es vacio para que no me devuelva nada
    var settings = ConnectionSettings(
      host: _host,  
      port: _port,  
      user: _user,
    );
    MySqlConnection conn = await MySqlConnection.connect(settings); // Conn es la conexion con la base de datos
    await conn.query("CREATE DATABASE IF NOT EXISTS $_dbName");   // El IF NOT EXITS es para crear la base de datos si todavia no existe
    await conn.query("USE $_dbName");
    await crearTablaUsers(conn);
    await crearTablaPokemon(conn);
    await crearTablaUserPokemon(conn);
    await conn.close(); 
  }

  static Future <MySqlConnection> obtenerConexion() async{ // MySqlConnection es para que te devuelva esa conexion por eso hay que poner el return
    var settings = ConnectionSettings(
      host: _host,  
      port: _port,  
      user: _user,
      db:_dbName // Esto es para decir el nombre de la base de datos con la que quieres interactuar
    );
    MySqlConnection conn = await MySqlConnection.connect(settings);
    return conn;
  }

  static Future <void> crearTablaUsers(MySqlConnection conn) async{
    await conn.query("""CREATE TABLE IF NOT EXISTS users(
    iduser INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL,
    nick VARCHAR(20) NOT NULL,
    password VARCHAR(20) NOT NULL
    )""");
  }
  static Future <void> crearTablaPokemon(MySqlConnection conn) async{
    await conn.query("""CREATE TABLE IF NOT EXISTS pokemon(
    idpokemon INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    tipo1 VARCHAR(50) NOT NULL,
    tipo2 VARCHAR(50) NOT NULL,
    ataque INT  NOT NULL,
    defensa INT NOT NULL,
    hp INT NOT NULL,
    velocidad INT NOT NULL,
    ataqueesp INT NOT NULL,
    defensaesp INT NOT NULL
    )""");
  }
  static Future <void> crearTablaUserPokemon(MySqlConnection conn) async{
    await conn.query("""CREATE TABLE IF NOT EXISTS userspokemon (
    iduserpokemon INT PRIMARY KEY AUTO_INCREMENT,
    iduser INT NOT NULL,
    idpokemon INT NOT NULL,
    apodo VARCHAR(50)
    )""");
  } 
}

// El Futuro es consecuencia del await, si un metodo es asincrono le tenemos que decir que lo devolvera en el futuro

// Final y const: En los dos casos impedimos que una variable cambie de valor, es decir, deja de ser variable. En los dos casos no la puedo modificar. La diferencia esta en que momento impedimos el cambio. En Final podemos utilizar metodos (sigue siendo una variable y queda un poco proteguida) pero con Const no (sustituye el valor de la variable en todo el cambio).

// El host, el port y user son las tres propiedades minimas que tenemos que tener para poder interactuar con la base de datos

//await es una palabra reservada que detiene la ejecucion hasta que se completa la ejecucion del metodo que lleva detras