import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SupprimerInterface());
}

class SupprimerInterface extends StatelessWidget {
  const SupprimerInterface({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: SupprimerPage(id: ''),
    );
  }
}
class SupprimerPage extends StatefulWidget {
  
  final String id;
  const SupprimerPage({
    super.key,
    required this.id,
  });

  @override
  State<SupprimerPage> createState() => _SupprimerPageState();
}

class _SupprimerPageState extends State<SupprimerPage> {

   Future<void> _SupprimerRedacteurs() async {
      try{
        FirebaseFirestore firestore = FirebaseFirestore.instance;
        await firestore.collection('redacteurs').doc(widget.id).delete();

        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text("Suppression Redacteur"),
            content: Text("Redacteur supprimé avec succès"),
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
            content: Text("Une erreur est survenue lors de la suppression"),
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
        title: Text('Supprimer le Rédacteur', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.pink,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        
      ),



      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Etes vous sûr de vouloir supprimer ce rédacteurs?"),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink
            ),
            onPressed: () async {
              _SupprimerRedacteurs();
            },
                    
            child: Container(

              color: Colors.pink,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () async {
                      _SupprimerRedacteurs();
                    },
                    icon: Icon(
                    Icons.edit,
                    color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "supprimer le redacteur",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            )
          ),
          
          
          ],
        ),
      ),
    );
  }
}