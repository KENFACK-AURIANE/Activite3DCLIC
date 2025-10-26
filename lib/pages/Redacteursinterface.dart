import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: Redacteursinterface(),
    );
  }
}

class Redacteursinterface extends StatefulWidget {
  @override
  _RedacteursinterfaceState createState() => _RedacteursinterfaceState();
}


class _RedacteursinterfaceState  extends State<Redacteursinterface> {
  
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();

   Future<void> _ajouterRedacteurs() async {
      try{
        FirebaseFirestore firestore = FirebaseFirestore.instance;
        await firestore.collection('redacteurs').add({
          'nom': _nomController.text,
          'specialite': _specialiteController.text
        });

        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text("Ajout Redacteur"),
            content: Text("Redacteur enregistré avec succès"),
            actions: [
              TextButton(
                onPressed: () =>{
                  Navigator.of(context).pop(),
                }, 
                child:Text("ok")
              )
            ],
          )
        );
      }catch(e){
        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text("Ajout Redacteur"),
            content: Text("Une erreur est survenue lors de l'enregistrement"),
            actions: [
              TextButton(
                onPressed: () =>{
                  Navigator.of(context).pop(),
                }, 
                child:Text("ok")
              )
            ],
          )
        );
      }
   }

    
  @override
 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text("Ajout d'un Rédacteurs", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink,
      ),



      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nomController,
                    decoration: InputDecoration(labelText: 'Nom'),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _specialiteController,
                    decoration: InputDecoration(labelText: 'Spécialité'),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter an email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink
                    ),
                    onPressed: () async {
                      _ajouterRedacteurs();
                    },
                    
                    child: Container(

                      color: Colors.pink,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () {

                            },
                            icon: Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Ajouter un Rédacreur",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    )
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          
          
          ],
        ),
      ),
    );
  }
}
