void main() {
  // Partie |
  // 1/fiche produit
  String titre = "Fjallraven Backpack";
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;
  print('$titre : $prix € ($stock en stock)');

  // 2/inference de type
  var titreV = "Fjallraven Backpack";
  var prixV = 109.95;
  var stockV = 12;
  var enPromoV = true;
  // prix='cher';
  // si on ajoute prix='cher' on nous dit qu'on ne peux pas assigner une valeur de type string a une variable de type int
  //  par c k le type a etait infere en int
  print('$titreV : $prixV € ($stockV en stock)');

  // 3/const ou final
  const nomApp = "Sunumarket";
  const tauxFcfa = 655.957;
  final dateCommande = DateTime.now();
  print('$nomApp : $tauxFcfa effectue $dateCommande');
  //  j'ai choisi const sachant k les donnes de ces variable sont connu a la compilation ils ne seront dont pas change
  //  final car la date actuelle est connu lors de l'execution on ne peux donc pas le fixer

  // 4/prix en FCFA
  print('$prix € soit ${(prix * tauxFcfa).round()} FCFA');

  // 5/ etiquet multiligne
  print('''
  ==== $nomApp ====
  $titre
  prix : $prix €
  En promo : $enPromo
  ====================
  ''');
}
