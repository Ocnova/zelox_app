
class BasketItem {
  final String id;
  final String name;
  final String imageUrl;
  final String size;
  final String color;
  final double price;
  final int quantity;

  BasketItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.size,
    required this.color,
    required this.price,
    required this.quantity,
  });

  factory BasketItem.empty() {
    return BasketItem(
      id: '',
      name: '',
      imageUrl: '',
      size: '',
      color: '',
      price: 0.0,
      quantity: 0,
    );
  }

  BasketItem copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? size,
    String? color,
    double? price,
    int? quantity,
  }) {
    return BasketItem(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      size: size ?? this.size,
      color: color ?? this.color,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'size': size,
      'color': color,
      'price': price,
      'quantity': quantity,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BasketItem &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}