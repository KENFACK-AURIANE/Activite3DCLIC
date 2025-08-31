import 'package:flutter/material.dart';
import 'package:firstapp/services/databasemanager.dart';
import 'package:firstapp/models/Redacteur.dart';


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
  // final GlobalKey<ScaffoldState> _scaffoldkey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();
  final _nouvelFormKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _prenomController = TextEditingController();
  final _nouveauNomController = TextEditingController();
  final _nouvelEmailController = TextEditingController();
  final _nouveauPrenomController = TextEditingController();
  List<Redacteur> _redacts = [];

  @override
  void initState() {
    super.initState();
    _loadRedacteurs();
  }

  Future<void> _loadRedacteurs() async {
    final redacts = await Databasemanager().getAllRedacteurs();
    setState(() {
      _redacts = redacts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestion des rédacteurs', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Color.fromRGBO(235, 17, 255, 1),
        leading: Builder(
          builder: (BuildContext context){
          return  IconButton(
              onPressed: () {
                // _scaffoldkey.currentState!.openDrawer();
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu, color: Colors.white),
          );
        },),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      drawer: Drawer(

        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Text("Magazine Infos"),),
            ListTile(
              title: Text("Home"),
              onTap: () {
                // Scaffold.of(context).closeDrawer();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            )
          ],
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
                    decoration: InputDecoration(labelText: 'Name'),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _prenomController,
                    decoration: InputDecoration(labelText: 'Prenom'),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter an email';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(labelText: 'Email'),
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
                      backgroundColor: Color.fromRGBO(235, 17, 255, 1)
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final redact = Redacteur(
                          nom: _nomController.text,
                          prenom: _prenomController.text,
                          email: _emailController.text,
                        );
                        await Databasemanager().insertRedacteur(redact);
                        _loadRedacteurs();
                        _nomController.clear();
                        _prenomController.clear();
                        _emailController.clear();
                      }
                    },
                    
                    child: Container(

                      color: Color.fromRGBO(235, 17, 255, 1),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () {},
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
            Expanded(
              child: ListView.builder(
                itemCount: _redacts.length,
                itemBuilder: (context, index) {
                  return Container(
                    color: Colors.white,
                    child:Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.only(left: 10),
                    color: const Color.fromARGB(221, 224, 209, 209),
                    child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //affichage des éléments de la base de données nom et email
                    children: [
                      Column(
                        children: [
                          Text("${_redacts[index].nom}  ${_redacts[index].prenom}"),
                          Text(_redacts[index].email, style: TextStyle(fontSize: 10, color: Color.fromRGBO(136, 128, 128, 1)),),
                        ],
                      ),
                      //affichage des icones edit et delete
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          //bouton supprimer
                          IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text("Suppression compte"),
                                    content: const Text("Etes vous sûr de supprimer ce compte?"),
                                    actions: [
                                      TextButton(
                                        onPressed: () async {
                                          final redact = Redacteur(
                                            nom: _redacts[index].nom,
                                            prenom: _redacts[index].prenom,
                                            email: _redacts[index].email,
                                            id: _redacts[index].id,
                                          );
                                          await Databasemanager().deleteRedacteur(redact);
                                          _loadRedacteurs();
                                          // Navigator.of(context).pop();
                                        },
                                        child: const Text("Oui"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text("Non"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.delete, color: Color.fromRGBO(136, 128, 128, 1)),
                          ),
                          //bouton modifier
                          IconButton(
                            onPressed: () {    
                             showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                return 
                                  AlertDialog(
                                    
                                    title: const Text("Modifier Rédacteur"),
                                    content: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Form(
                                          key: _nouvelFormKey,
                                          child: Column(
                                            children: [
                                              TextFormField(
                                                controller: _nouveauNomController,
                                                decoration: InputDecoration(labelText: 'Nouveau nom', hintText: _redacts[index].nom),
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter a name';
                                                  }
                                                  return null;
                                                },
                                              ),
                                              TextFormField(
                                                controller: _nouveauPrenomController,
                                                decoration: InputDecoration(labelText: 'Nouveau Prenom',hintText: _redacts[index].prenom),
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter an email';
                                                  }
                                                  return null;
                                                },
                                              ),
                                              TextFormField(
                                                controller: _nouvelEmailController,
                                                decoration: InputDecoration(labelText: 'Nouvel Email', hintText: _redacts[index].email),
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter an email';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ],

                                          )
                                        )
                                        
                                      ],
                                    ),
                                   actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Annuler"),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        if (_nouvelFormKey.currentState!.validate()) {
                                          final redact = Redacteur(
                                            nom: _nouveauNomController.text,
                                            prenom: _nouveauPrenomController.text,
                                            email: _nouvelEmailController.text,
                                            id: _redacts[index].id,
                                          );
                                          await Databasemanager().updateRedacteur(redact);
                                          _loadRedacteurs();
                                          _nouveauNomController.clear();
                                          _nouveauPrenomController.clear();
                                          _nouvelEmailController.clear();
                                          
                                        }
                                        
                                      },
                                      // Navigator.pop(context);
                                      child: const Text("Enregistrer"),
                                    ),
                                  ],
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.edit, color: Color.fromRGBO(136, 128, 128, 1)),
                          ),
                          
                        ],
                      )
                      
                    ],
                    
                  ),
                  
                  )
                     
                );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
