void main() {
  // partie IV fonction
  // 1/ total d'une ligne de panier
  var total = totalLigne(22.3, 3);
  print("le total d'une ligne est $total");

  // 2/ fonction flechée
  final taux = 655.957;
  var consversion = convertiEnFcfa(109.95);
  print('${(consversion * taux).round()} FCFA');

  // 3/ parametre nomme ave  valeur par defaut
  var format = formaterPrix(22.3);
  print(format);
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0));

  // 4/ required
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2));
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));
  // print(appliquerRemise());
  // sans argument ca regener une erreur car on a mis rquired donc il nous faut renseigner

  // 5/ parametre positionel optionel
  print(messageBienvenue("lalla"));

  // 6/ fonction anonyme et fonction en argument

  final List<Map<String, dynamic>> catalogue = [
    {
      'id': 1,
      'title': 'Fjallraven Backpack',
      'price': 109.95,
      'category': "men's clothing",
      'rating': 3.9,
    },
    {
      'id': 2,
      'title': 'Mens Casual T-Shirt',
      'price': 22.3,
      'category': "men's clothing",
      'rating': 4.1,
    },
    {
      'id': 3,
      'title': 'Mens Cotton Jacket',
      'price': 55.99,
      'category': "men's clothing",
      'rating': 4.7,
    },
    {
      'id': 4,
      'title': 'Gold Dragon Bracelet',
      'price': 695.0,
      'category': 'jewelery',
      'rating': 4.6,
    },
    {
      'id': 5,
      'title': 'WD 2TB External Hard Drive',
      'price': 64.0,
      'category': 'electronics',
      'rating': 3.3,
    },
    {
      'id': 6,
      'title': 'SanDisk SSD 1TB',
      'price': 109.0,
      'category': 'electronics',
      'rating': 2.9,
    },
  ];
  print(catalogue.where((cat) => cat['price'] < 100).toList());
  List<dynamic> Noms = catalogue
      .map((cat) => cat['title'].toUpperCase())
      .toList();
  print(Noms);
  var cata = catalogue.fold(0.0, (total, cat) => total + cat['price']);
  print('$cata €'); //A REVOIR
  var cata1 = (cata / catalogue.length).toStringAsFixed(2);
  print('$cata1 €');

  List<Map<String, dynamic>> filtrer(
    List<Map<String, dynamic>> produits,
    bool Function(Map<String, dynamic>) critere,
  ) {
    return produits.where(critere).toList();
  }

  print(filtrer(catalogue, (cat) => cat['category'] == 'electronics'));
  print('note superieur a 4');
  print(filtrer(catalogue, (cat) => cat['rating'] >= 4.0));
  //A REVOIR
}

double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

double convertiEnFcfa(double prix) => (prix);

String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix * (100 - pourcentage) / 100;
}

String messageBienvenue(String prenom, [String? ville]) {
  return "${ville != null ? 'Bienvenue sur Sunumarket $prenom de $ville' : 'Bienvenue sur Sunumarket $prenom'}";
}
