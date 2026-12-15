void main() {
  // Partie V
  // 1/ badge de prix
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
  String badgePrix(double prix) {
    if (prix < 20) {
      return '$prix : Petit prix';
    } else {
      if (prix < 100) {
        return "$prix : Prix moyen";
      } else {
        return "$prix : Premium";
      }
    }
  }

  catalogue.forEach((p) {
    print(badgePrix(p['price']));
  });

  // 2/ frais de livraison
  double fraisLivraison(double totalPanier) {
    return totalPanier > 50 ? 0 : 5;
  }

  print('les frais de livraison sont : ${fraisLivraison(120)} €');

  // 3/ les boucles
  for (int i = 1; i < catalogue.length; i++) {
    print('index $i : ${catalogue[i]}');
  }
  // produit not >4
  int cpt = 0;
  for (var element in catalogue) {
    for (var entry in element.entries) {
      if (entry.key == 'rating' && entry.value >= 4.0) {
        print('${entry.key} : ${entry.value}');
        cpt++;
      }
    }
  }
  print('note superieur ou egal a 4 : $cpt');

  var stock = 5;
  while (stock >= 2) {
    stock -= 2;
    print("apres achat stock : $stock");
  }
  print("Rupture de stock");

  // 4/ les codes promo
  double reductionPromo(String code, double sousTotal) {
    switch (code) {
      case 'BIENVENUE':
        return sousTotal - (sousTotal * 0.1);
      case 'TABASKI':
        return sousTotal - (sousTotal * 0.2);
      case 'SUNU5':
        return 5;
      default:
        return 0;
    }
  }

  print(reductionPromo("sunu5".toUpperCase(), 2000));
}
