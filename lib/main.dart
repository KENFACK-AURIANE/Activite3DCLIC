import 'package:firebase_core/firebase_core.dart';
import 'package:firstapp/pages/RedacteurInfoPage.dart';
import 'package:flutter/material.dart';
import 'package:firstapp/pages/Redacteursinterface.dart';

void main() async{
  WidgetsFlutterBinding. ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      debugShowCheckedModeBanner: false,
      home: PageAcceuil(),
    );
  }
}

class PageAcceuil extends StatefulWidget {
  @override
  _PageAcceuilState createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Magazine infos', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.pink,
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
      drawer: Builder(builder: (BuildContext context){
        return  
        Drawer(
          
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 241, 165, 191)
                ),
                child: Text("Menu de Navigation"),
              ),
              ListTile(
                title: Text("Ajouter un Rédacteur"),
                onTap: () {
                  Scaffold.of(context).closeDrawer();
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Redacteursinterface()),);
                },
              ),ListTile(
                title: Text("Information des redacteurs"),
                onTap: () {
                  Scaffold.of(context).closeDrawer();
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => RedacteurInfoPage()),);
                },
              )
            ],
          ),
        );
      },), 
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            "assets/images/magazine.jpeg",
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          PartieTitre(),
          PartieTexte(),
          PartieIcon(),
          PartieRubrique(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        shape: const CircleBorder(),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text("message"),
                content: const Text("Vous avez cliqué dessus"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        },
        child: Title(
          color: Colors.white,
          child: Text('CLICK', style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top:20,left: 20, right: 20 ),
      child: Column(
        children: [
          Text(
            "Bienvenue au Magazine infos",
            style: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 15),
              fontSize: 23.5,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Votre Magazine numérique,votre source d'inspiration",
            style: TextStyle(color: Color.fromRGBO(0, 0, 0, 5), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top:20,left: 20,right: 20),
      child: Text(
        "Magazine infos est bien plus qu'un simple magazine d'informations. C'est votre passerelle vers le monde, une source inestimable de connaissances et d'actualités soigneusement sélectionner pour vous éclairer sur les enjeux mondiaux, la culture, la science et voir même le divertissement(jeux).",
        style: TextStyle(color: Color.fromRGBO(0, 0, 0, 5), fontSize: 13),
      ),
    );
  }
}

class PartieIcon extends StatelessWidget {
  const PartieIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            child: Column(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.phone,
                    color: Color.fromRGBO(235, 17, 255, 1),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "TEL",
                  style: TextStyle(color: Color.fromRGBO(235, 17, 255, 1)),
                ),
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.mail,
                    color: Color.fromRGBO(235, 17, 255, 1),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "MAIL",
                  style: TextStyle(color: Color.fromRGBO(235, 17, 255, 1)),
                ),
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share,
                    color: Color.fromRGBO(235, 17, 255, 1),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "PARTAGE",
                  style: TextStyle(color: Color.fromRGBO(235, 17, 255, 1)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top:20, left: 30, right: 30,bottom: 30),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              "assets/images/rubrique1.jpeg",
              width: 130,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 25),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              "assets/images/rubrique2.jpeg",
              width: 130,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
