import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ModifierInterface());
}

class ModifierInterface extends StatelessWidget {
  const ModifierInterface({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: ModifierPage(id: '', nom: '',specialite: ''),
    );
  }
}
class ModifierPage extends StatefulWidget {
  
  final String id;
  final String nom;
  final String specialite;
  const ModifierPage({
    super.key,
    required this.id,
    required this.nom,
    required this.specialite
  });

  @override
  State<ModifierPage> createState() => _ModifierPageState();
}

class _ModifierPageState extends State<ModifierPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController ;
  late TextEditingController _specialiteController ;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.nom);
    _specialiteController = TextEditingController(text: widget.specialite);
    
  }

   Future<void> _ModifierRedacteurs() async {
      try{
        FirebaseFirestore firestore = FirebaseFirestore.instance;
        await firestore.collection('redacteurs').doc(widget.id).update({
          'nom': _nomController.text,
          'specialite': _specialiteController.text
        });

        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text("Modification Redacteur"),
            content: Text("Redacteur modifié avec succès"),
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
            content: Text("Une erreur est survenue lors de la modification"),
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
        title: Text('Gestion des rédacteurs', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.pink,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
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
                      _ModifierRedacteurs();
                    },
                    
                    child: Container(

                      color: Colors.pink,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                             onPressed: () async {
                                _ModifierRedacteurs();
                              },
                            icon: Icon(
                              Icons.edit,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Enregistrer les modifications",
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