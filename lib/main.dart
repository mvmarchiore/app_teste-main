import 'package:flutter/material.dart';

void main(){
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget{
  MeuApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Center(
            child: Text("Testando"),
          )
          ),
        body: PaginaInicial()
      )
    );
  }
}
class PaginaInicial extends StatefulWidget{
  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial>{
  String texto = "Olá, mundo!";

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(texto),
          ElevatedButton(
            onPressed:() {
              setState(() {
                texto= "Texto alterado";
              });
              
              
            }, 
            child:Text('Mudar texto') 
            )
        ]
      ),
      );
  }
}
