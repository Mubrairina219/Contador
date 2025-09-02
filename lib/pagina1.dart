import 'package:flutter/material.dart';

class Pagina1 extends StatefulWidget {

  Pagina1({super.key,});

  @override
  State<Pagina1> createState() => _Pagina1State();
}

class _Pagina1State extends State<Pagina1> {
  var contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(
          toolbarHeight: 80,
          centerTitle: true,
          title: const Text(
            'Contador',
            style: TextStyle(fontSize: 40, color: Colors.white),
          ),
          backgroundColor: const Color.fromARGB(255, 30, 105, 234),         
         ),
        body: Container(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 40,),
              Text("$contador", 
              style: TextStyle(
                fontSize: 220, 
                fontWeight: FontWeight.bold
                )
              ),
              SizedBox(height: 10,),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    contador = contador + 1;
                    }
                  );
                },
                child: Text("Incrementar", style: TextStyle(fontSize: 40)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 7, 174, 154),
                  shape: RoundedRectangleBorder(),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(15),
                  textStyle: const TextStyle(fontSize: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}