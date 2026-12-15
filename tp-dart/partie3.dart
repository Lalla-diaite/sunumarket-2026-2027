void main() {
  // Partie 3 les list et les maps
  // 1/ les categorie list
  List<String> categorie = [
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];
  print('le nombre de categorie : ${categorie.length}');
  print('le 1er element : ${categorie.first}');
  print('le last element : ${categorie.last}');
  categorie.add('alimentation');
  if (categorie.contains('jewelery')) {
    print("vrai");
  } else {
    print("non");
  }
  categorie.remove("women's clothing");
  print(categorie);

  // 2/ les maps
  Map<String, dynamic> produits = {
    'id': 1,
    'title': 'Fjallraven Backpack',
    'price': 109.95,
    'category': "men's clothing",
    'rating': 3.9,
  };
  produits.forEach((cle, valeur) {
    if (cle.toLowerCase() == 'title' || cle.toLowerCase() == 'price') {
      print('$cle : $valeur');
    }
  });
  produits.addAll({'stock': 12});
  if (produits.containsKey('description')) {
    print("vrai");
  } else {
    print('non');
  }
  produits.forEach((cle, valeur) {
    print('$cle : $valeur');
  });

  // 3/ catalogue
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
  catalogue.forEach((p) {
    print("${p['title']} : ${p['price'].toStringAsFixed(2)} €"); //ici hum
  });
  // catalogue.forEach((prod){
  // prod.forEach((cle,valeur){
  //   print('$cle : $valeur');
  // });
  // });

  // 4/ spread()
  final nouveautes = [
    {
      'id': 7,
      'title': 'Rain Jacket Women',
      'price': 39.99,
      'category': "women's clothing",
      'rating': 3.8,
    },
    {
      'id': 8,
      'title': 'Silver Ring',
      'price': 10.99,
      'category': 'jewelery',
      'rating': 3.0,
    },
  ];
  // nouveautes.forEach((p){
  //   p.forEach((cle,valeur){
  //     print('$cle : $valeur');
  //   });
  // });
  List<Map<String, dynamic>> catalogueComplet = [...catalogue, ...nouveautes];
  catalogueComplet.forEach((c) {
    c.forEach((cle, valeur) {
      print('$cle : $valeur');
    });
  });
}
