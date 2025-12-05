import 'package:flutter/material.dart';

class GenderSelectionPage extends StatefulWidget {
  @override
  _GenderSelectionPageState createState() => _GenderSelectionPageState();
}

class _GenderSelectionPageState extends State<GenderSelectionPage> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/sport-min.jpg"), // Image de fond
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Question principale
            Text(
              "Quel est votre sexe ?",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            // Texte descriptif
            Text(
              "Let us know you better",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            SizedBox(height: 50),

            // Choix entre homme et femme avec images
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedGender = "Homme";
                    });
                  },
                  child: GenderCard(
                    label: "Homme",
                    isSelected: _selectedGender == "Homme",
                    imagePath: 'assets/male.png', // Image de l'homme
                  ),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedGender = "Femme";
                    });
                  },
                  child: GenderCard(
                    label: "Femme",
                    isSelected: _selectedGender == "Femme",
                    imagePath: 'assets/female.png', // Image de la femme
                  ),
                ),
              ],
            ),

            SizedBox(height: 50),

            // Bouton NEXT
            ElevatedButton(
              onPressed:
                  _selectedGender == null
                      ? null
                      : () {
                        // Action à réaliser quand l'utilisateur appuie sur "SUIVANT"
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => NextPage()),
                        );
                      },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors
                        .blue, // Utilisation de backgroundColor au lieu de primary
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 50),
              ),
              child: Text("SUIVANT", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget pour chaque carte de genre
class GenderCard extends StatelessWidget {
  final String label;
  final bool isSelected;
  final String imagePath;

  GenderCard({
    required this.label,
    required this.isSelected,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(radius: 40, backgroundImage: AssetImage(imagePath)),
          SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              color: isSelected ? Colors.white : Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

// Page suivante après avoir appuyé sur "SUIVANT"
class NextPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Page suivante")),
      body: Center(
        child: Text("Vous avez sélectionné : ", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
