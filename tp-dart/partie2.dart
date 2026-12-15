void main() {
  // Partie ||
  // 1/
  String? description;
  print('${description}');
  print(description ?? 'pas de description');

  String? description1 = "avec description";
  print('${description}');

  // 2/note client
  double? note = 4.5;
  print(note == null ? 'pas encore note' : '${note}/5');

  // 3/ l'operateur !
  String? descritpion;
  print(descritpion!.length);
  // on a une erreur car on forrce l'operateur de verification de nulite sur une valeur null
  //  on doit utiliser ! que quand on veux inverser un boolean ou sur nullsafety pour lui dire k la valeur nulable n'est pas null
}
