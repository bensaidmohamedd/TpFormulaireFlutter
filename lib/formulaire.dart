import 'package:flutter/material.dart';

class Formulaire extends StatefulWidget {
  const Formulaire({super.key});

  @override
  State<Formulaire> createState() => _FormulaireState();
}

bool ageValue = false;
String nomPrenom = "";
Genre? _genre = Genre.homme;
bool bool1 = false;
bool bool2 = false;
bool bool3 = false;
bool bool4 = false;
String nodejs = "";
String springBoot = "";
String django = "";
String laravel = "";

enum Genre { homme, femme }

class _FormulaireState extends State<Formulaire> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nom & Prénom',
                hintText: 'Entrer votre nom',
                helperText: 'Ce champ est obligatoire',
              ),
              onChanged: (String value) {
                setState(() {
                  nomPrenom = value;
                });
              },
            ),
            Column(
              children: [
                Container(height: 20),
                Text(
                  "Sexe :",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                RadioListTile<Genre>(
                  title: buildText("masculin"),
                  value: Genre.homme,
                  groupValue: _genre,
                  onChanged: (Genre? value) {
                    setState(() {
                      _genre = value;
                    });
                  },
                ),
                RadioListTile<Genre>(
                  title: buildText("féminin"),
                  value: Genre.femme,
                  groupValue: _genre,
                  onChanged: (Genre? value) {
                    setState(() {
                      _genre = value;
                    });
                  },
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  "Etes-vous développeur ?",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildText("Non"),
                    Switch(
                      value: ageValue,
                      onChanged: (value) {
                        setState(() {
                          ageValue = value;
                        });
                      },
                    ),
                    buildText("Oui"),
                  ],
                ),
              ],
            ),
            if (ageValue == true)
              Column(
                children: [
                  Text(
                    "Quelles sont vos technologies préférées :",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  CheckboxListTile(
                    title: buildText("Node.js"),
                    value: bool1,
                    onChanged: (value) {
                      setState(() {
                        bool1 = value!;
                        if (bool1 == true) {
                          nodejs = "Node.js";
                        } else {
                          nodejs = "";
                        }
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: buildText("Spring Boot"),
                    value: bool2,
                    onChanged: (value) {
                      setState(() {
                        bool2 = value!;
                        if (bool2 == true) {
                          springBoot = "Spring Boot";
                        } else {
                          springBoot = "";
                        }
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: buildText("Django"),
                    value: bool3,
                    onChanged: (value) {
                      setState(() {
                        bool3 = value!;
                        if (bool3 == true) {
                          django = "Django";
                        } else {
                          django = "";
                        }
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: buildText("Laravel"),
                    value: bool4,
                    onChanged: (value) {
                      setState(() {
                        bool4 = value!;
                        if (bool4 == true) {
                          laravel = "Laravel";
                        } else {
                          laravel = "";
                        }
                      });
                    },
                  ),
                ],
              ),
            FilledButton(
              onPressed: () {
                if (_formKey.currentState!.validate() == true &&
                    nomPrenom != "") {
                  showMyDialog();
                }
              },
              child: buildText("Valider"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: Text("Merci d'avoir rempli le formulaire"),
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          children: [
            Column(
              children: [
                buildText("Nom & Prénom : $nomPrenom"),
                buildText("Sexe : ${_genre?.name}"),
                if (ageValue == true)
                  buildText(
                    "Vous êtes développeur et vos technologies préférées sont: $nodejs $springBoot $django $laravel",
                  )
                else
                  buildText("Vous n'êtes pas développeur"),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: buildText("Fermer"),
            ),
          ],
        );
      },
    );
  }

  Text buildText(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}
