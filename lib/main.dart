import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}


class Modelo {
  String titulo = "";
  String autor = "";
  int anio= 0;
  String sinopsis = "";
  int numeroPaginas = 0;

  Modelo({
    required this.titulo,
    required this.autor,
    required this.anio,
    required this.sinopsis,
    required this.numeroPaginas
  });
}


class PantallaPrincipal extends StatefulWidget{
    PantallaPrincipal ({super.key});

    @override
    State<PantallaPrincipal> createState() => PantallaPrincipalState();
}

class PantallaPrincipalState extends State<PantallaPrincipal>{

  final List<Modelo> listaLibros = [
    Modelo(titulo: 'El nombre del viento', autor: 'Patrick Rothfuss', anio: 2007, sinopsis: 'Kvothe relata su propia historia desde su infancia en una troupe de artistas hasta convertirse en una leyenda viva.', numeroPaginas: 880),
    Modelo(titulo: '1984', autor: 'George Orwell', anio: 1949, sinopsis: 'En un futuro totalitario vigilado por el Gran Hermano, Winston Smith intenta rebelarse contra el control del pensamiento.', numeroPaginas: 326),
    Modelo(titulo: 'Cien años de soledad', autor: 'Gabriel García Márquez', anio: 1967, sinopsis: 'La crónica de siete generaciones de la familia Buendía en el mítico y aislado pueblo de Macondo.', numeroPaginas: 496),
    Modelo(titulo: 'Dune', autor: 'Frank Herbert', anio: 1965, sinopsis: 'Paul Atreides debe sobrevivir en el desértico planeta Arrakis, única fuente de la especia más valiosa del universo.', numeroPaginas: 704),
    Modelo(titulo: 'La sombra del viento', autor: 'Carlos Ruiz Zafón', anio: 2001, sinopsis: 'En la Barcelona de 1945, el joven Daniel Sempere descubre un libro maldito que cambiará el rumbo de su vida.', numeroPaginas: 576),
    Modelo(titulo: 'El Hobbit', autor: 'J.R.R. Tolkien', anio: 1937, sinopsis: 'Bilbo Bolsón abandona la comodidad de su hogar para acompañar a un grupo de enanos a recuperar su reino.', numeroPaginas: 310),
    Modelo(titulo: 'Fahrenheit 451', autor: 'Ray Bradbury', anio: 1953, sinopsis: 'En una sociedad donde los libros están prohibidos, un bombero encargado de quemarlos empieza a cuestionar el sistema.', numeroPaginas: 256),
    Modelo(titulo: 'El código Da Vinci', autor: 'Dan Brown', anio: 2003, sinopsis: 'Un asesinato en el Museo del Louvre desata una búsqueda de pistas ocultas en las obras de Leonardo da Vinci.', numeroPaginas: 656),
    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Lista de Libros"),
          centerTitle: true,
        ),

        body: Center(
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: listaLibros.length,
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  itemBuilder: (context, index){
                    final libro = listaLibros[index];

                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text("${libro.titulo}"),
                        subtitle: Text("${libro.autor}"),
                        onTap: () => 
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>
                            PantallaDetallada(titulo: libro.titulo, autor: libro.autor, anio: libro.anio, sinopsis: libro.sinopsis, numeroPaginas: libro.numeroPaginas)
                          ),
                        ),

                        /*
                        TAMBIEN SE PUEDE HACER ASI CON UN BOTON, PERO ES MEJOR CON EL onTap
                        trailing: ElevatedButton(
                          onPressed: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>
                                PantallaDetallada(titulo: libro.titulo, autor: libro.autor, anio: libro.anio, sinopsis: libro.sinopsis, numeroPaginas: libro.numeroPaginas)
                              ),
                            );
                          }, 
                          child: Text("Informacion")),
                        */
                      ),
                    );
                  }
                )
              )
            ],
          ),
        ),
    );
  }
}


class PantallaDetallada extends StatelessWidget{
  final String titulo;
  final String autor;
  final int anio;
  final String sinopsis;
  final int numeroPaginas;

  PantallaDetallada({
    super.key,
    required this.titulo,
    required this.autor,
    required this.anio,
    required this.sinopsis,
    required this.numeroPaginas
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$titulo"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Autor: $autor"),
            SizedBox(height: 15,),
            Text("Año de publicacion: $anio"),
            SizedBox(height: 15,),
            Text("Sinopsis: $sinopsis"),
            SizedBox(height: 15,),
            Text("Número de páginas: $numeroPaginas"),
          ],
        ),
      ),
    );
  }
}