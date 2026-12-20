import 'package:flutter/material.dart';

class Food {
  const Food({
    required this.name,
    required this.price,
    required this.description,
    required this.icon,
    required this.imageUrl,
  });

  final String name;
  final int price;
  final String description;
  final IconData icon;

  /// URL foto menu. Bila gagal dimuat, ikon yang ditampilkan.
  final String imageUrl;

  /// Contoh: 112000 -> "Rp 112.000"
  String get priceLabel {
    final grouped = price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
    return 'Rp $grouped';
  }
}

/// Menu ramen Joffi Ramen. Harga dari daftar menu GrabFood outlet Joffi Ramen
/// (Tanjung Duren); harga di outlet lain atau di kasir bisa berbeda.
const List<Food> foodMenu = [
  Food(
    name: 'Mala Ramen',
    price: 25400,
    description:
        'Ramen kuah mala dengan bumbu rempah pedas khas Asia. Rasanya gurih '
        'dan pedas, cocok untuk pencinta ramen yang suka sensasi nendang.',
    icon: Icons.local_fire_department,
    imageUrl:
        'https://tse1.mm.bing.net/th/id/OIP.sGa3JcGjQaTK4cFRZD1figHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
  Food(
    name: 'Curry Ramen',
    price: 31900,
    description:
        'Ramen kuah kari dengan bumbu kari Jepang. Rasanya creamy dan gurih, '
        'dengan kuah yang kental dan hangat.',
    icon: Icons.ramen_dining,
    imageUrl:
        'https://tse1.mm.bing.net/th/id/OIP.TqqrU03bxEoZfpmHqo0umgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
  Food(
    name: 'Miso Ramen',
    price: 30500,
    description:
        'Ramen kuah miso dari bumbu fermentasi kedelai khas Jepang. Rasanya '
        'creamy, asin, dan gurih.',
    icon: Icons.ramen_dining,
    imageUrl:
        'https://th.bing.com/th/id/OIP.TdVHjud0VVLCKUFzQiYotAHaHa?w=205&h=205&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
  ),
  Food(
    name: 'Shoyu Ramen',
    price: 22500,
    description:
        'Ramen kuah shoyu dari kecap asin kedelai Jepang. Rasanya asin dan '
        'gurih, ringan, dan paling ramah di kantong.',
    icon: Icons.ramen_dining,
    imageUrl:
        'https://tse1.mm.bing.net/th/id/OIP.XjhDJQMWLUaA2SGlaZwVIQHaHs?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
];

/// Foto menu dari internet, dengan placeholder ikon saat memuat / gagal.
class FoodImage extends StatelessWidget {
  const FoodImage({super.key, required this.food, this.width, this.height});

  final Food food;
  final double? width;
  final double? height;

  Widget _placeholder() => Container(
    width: width,
    height: height,
    alignment: Alignment.center,
    color: const Color(0xFFC8102E),
    child: Icon(food.icon, color: Colors.white, size: 40),
  );

  @override
  Widget build(BuildContext context) {
    return Image.network(
      food.imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _placeholder(),
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }
}
