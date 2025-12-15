import 'package:flutter/material.dart';

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: const Row(
          children: [
            Icon(Icons.arrow_back),
            SizedBox(width: 8),
            Text(
              'Xung quanh vị trí hiện tại',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(width: 6),
            Text(
              '23 thg 10 – 24 thg 10',
              style: TextStyle(fontSize: 13, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // thanh nút tác vụ
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _Action(icon: Icons.sort, label: 'Sắp xếp'),
                _Action(icon: Icons.filter_alt_outlined, label: 'Lọc'),
                _Action(icon: Icons.map_outlined, label: 'Bản đồ'),
              ],
            ),
          ),
          const Divider(height: 0),

          // danh sách khách sạn
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: const [
                HotelCardLeft(
                  imageUrl: 'https://picsum.photos/id/1018/400/300',
                  name: 'aNhill Boutique',
                  rating: 9.5,
                  reviews: 95,
                  location: 'Huế · Cách bạn 0,6km',
                  price: 109,
                  label: 'Bao bữa sáng',
                ),
                HotelCardLeft(
                  imageUrl: 'https://picsum.photos/id/1025/400/300',
                  name: 'An Nam Hue Boutique',
                  rating: 9.2,
                  reviews: 34,
                  location: 'Cư Chinh · Cách bạn 0,9km',
                  price: 20,
                  label: 'Bao bữa sáng',
                ),
                HotelCardLeft(
                  imageUrl: 'https://picsum.photos/id/1035/400/300',
                  name: 'Huế Jade Hill Villa',
                  rating: 8.0,
                  reviews: 1,
                  location: 'Cư Chinh · Cách bạn 1,3km',
                  price: 285,
                  label: 'Bao bữa sáng',
                ),
                HotelCardLeft(
                  imageUrl: 'https://picsum.photos/id/1040/400/300',
                  name: 'Êm Villa',
                  rating: 8.5,
                  reviews: 28,
                  location: 'Huế · Cách bạn 2,1km',
                  price: 120,
                  label: 'Bao bữa sáng',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Action({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.black87),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

/// ====== ITEM: ẢNH BÊN TRÁI – NỘI DUNG BÊN PHẢI ======
class HotelCardLeft extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double rating;
  final int reviews;
  final String location;
  final int price;
  final String label;

  const HotelCardLeft({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.location,
    required this.price,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh trái
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imageUrl,
                    width: 120,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: 6,
                  right: 6,
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),

            // Nội dung phải
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Xuất sắc · $reviews đánh giá',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Đã bao gồm thuế và phí',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'US\$$price',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
