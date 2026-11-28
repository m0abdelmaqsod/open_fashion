class ProductModal {
  final String image;
  final String name;
  final int price;
  final String description;

  ProductModal({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  static List<ProductModal> product = [
    ProductModal(
      image: "assets/images/products/Rectangle 344 (1).png",
      name: "October",
      price: 90,
      description: "21WN reversible angora cardigan",
    ),
    ProductModal(
      image: "assets/images/products/Rectangle 344 (3).png",
      name: "October",
      price: 160,
      description: "reversible angora cardigan",
    ),
    ProductModal(
      image: "assets/images/products/Rectangle 344 (2).png",
      name: "MOHAN",
      price: 250,
      description: "Recycle Boucle Knit Cardigan Pink",
    ),
    ProductModal(
      image: "assets/images/products/Rectangle 344 (5).png",
      name: "October",
      price: 180,
      description: "reversible angora cardigan",
    ),
    ProductModal(
      image: "assets/images/products/Rectangle 344 (4).png",
      name: "October",
      price: 120,
      description: "reversible angora cardigan",
    ),
    ProductModal(
      image: "assets/images/products/Rectangle 344 (6).png",
      name: "October",
      price: 50,
      description: "reversible angora cardigan",
    ),
  ];
}
