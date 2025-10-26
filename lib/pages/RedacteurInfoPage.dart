import 'package:firebase_core/firebase_core.dart';
import 'package:firstapp/main.dart';
import 'package:firstapp/pages/ModifierRedacteur.dart';
import 'package:firstapp/pages/SupprimerRedacteur.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const RedacteurInfoPage());
}
class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'info',
      home: informationRedacteur(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class informationRedacteur extends StatefulWidget {
  const informationRedacteur({super.key});

  @override
  State<informationRedacteur> createState() => _informationRedacteurState();
}

class _informationRedacteurState extends State<informationRedacteur> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("informations des Redacteurs",style: TextStyle(color: Colors.white)),
       iconTheme: IconThemeData(
          color: Colors.white
        ),
        backgroundColor: Colors.pink,
        leading: Builder(
          builder: (BuildContext context){
          return  IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context) => MonAppli()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          );
        },),
      ),
      body: Center(
        child: informations(),
      ),
    );
  }
}
class informations extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    //creation des instances de la base de données
    final Stream<QuerySnapshot> docStream = FirebaseFirestore.instance.collection('redacteurs').snapshots();
    return StreamBuilder<QuerySnapshot>(
      stream: docStream,
      builder:
        (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if(!snapshot.hasData || snapshot.data!.docs.isEmpty){
            return Text("Le document n'existe pas");
          }
          
          final documents = snapshot.data!.docs;
          
          return ListView.builder(
            itemCount: documents.length,
            itemBuilder: (context, index){
            //Recuperation des documents
            final donnees = documents[index];
            final document = donnees.data() as Map<String, dynamic>;
            //recuperation de l'id
            final docId = donnees.id;
            return Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.only(left: 10),
              color: const Color.fromARGB(221, 224, 209, 209),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Nom: ${document['nom']}", style: TextStyle(color: Colors.black),),
                      SizedBox(height: 2),
                      Text("Spécialité: ${document['specialite']}", style: TextStyle(color: Colors.black),),
                    ]
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => SupprimerPage(id:docId)),);
                        },
                          icon: Icon(
                          Icons.delete,
                          color: Color.fromRGBO(136, 128, 128, 1),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => ModifierPage(id: docId, nom: document['nom'], specialite: document['specialite'])),);
                        },
                          icon: Icon(
                          Icons.edit,
                          color: Color.fromRGBO(136, 128, 128, 1),
                        ),
                      ),
                    ],
                  )
                    
                ],
              ),
            );
          }
          );
            
        }
    );
  }
}