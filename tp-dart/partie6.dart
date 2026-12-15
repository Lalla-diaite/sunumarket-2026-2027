// import 'partie5.dart' as pan;
void main() {
  Map<int, int> panier = {};
  print(trouverProduit(5));
  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2, quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5, quantite: 1);
  print(panier);
  retirerDuPanier(panier, 5);
  ajouterAuPanier(panier, 42);
  print(panier);
  print(sousTotal(panier));
  print(panier);
  afficherRecu(panier);

}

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

Map<String, dynamic>? trouverProduit(int id) {
  for (var element in catalogue) {
    if (element['id'] == id) {
      return element;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print("produit introuvable");
    return;
  }
  if (panier.containsKey(idProduit)) {
    panier[idProduit] = panier[idProduit]! + quantite;
  } else {
    panier[idProduit] = quantite;
  }
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  if (!panier.containsKey(idProduit)) {
    print('produit non trouve');
    return;
  }
  panier[idProduit] = panier[idProduit]! - 1;

  if (panier[idProduit] == 0) {
    panier.remove(idProduit);
  }
}

// a faire
double sousTotal(Map<int, int> panier) {
  double total = 0;
  panier.forEach((id, quantite) {
    var prod = trouverProduit(id);
    if (prod != null) {
      total += prod['price'] * quantite;
    }
  });
  return total;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print('==== Reçu SunuMarket ====');
  panier.forEach((id, quantite) {
    var prod = trouverProduit(id);
    if (prod != null) {
      print('${prod['title']} x$quantite : ${prod['price'] * quantite} €');
    }
  });
  print('Sous-total : ${sousTotal(panier)} €');
  print("REDUCTION (TABASKI) :-${sousTotal(panier)-reductionPromo('TABASKI', sousTotal(panier))} €");
  print("Livraison : offerte");
  print("Total : ${reductionPromo('TABASKI',sousTotal(panier)).toStringAsFixed(2)}€ soit ${reductionPromo('TABASKI',sousTotal(panier)*655.957).round()} FCFA");
  print("=========================");
}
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
