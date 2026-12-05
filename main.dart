import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';

// dữ liệu sản phẩm dạng JSON (muốn có hình thật thì thêm "anh": "link hình")
const String duLieuJson = r'''

[
  {"id": 1, "ten": "Áo đấu sân nhà đội tuyển", "gia": 450000, "loai": "Áo", "emoji": "👕",
   "mo_ta": "Áo thi đấu chất vải thun lạnh thoáng khí, thấm hút mồ hôi tốt, form regular fit.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 2, "ten": "Áo đấu sân khách đội tuyển", "gia": 450000, "loai": "Áo", "emoji": "👕",
   "mo_ta": "Phiên bản sân khách màu trắng, logo ép nhiệt nhẹ, không bị bong khi giặt.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 3, "ten": "Áo đấu CLB bản cầu thủ", "gia": 890000, "loai": "Áo", "emoji": "👕",
   "mo_ta": "Bản cao cấp dành cho cầu thủ, vải siêu nhẹ, đường may ôm sát cơ thể.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 4, "ten": "Áo thủ môn tay dài", "gia": 520000, "loai": "Áo", "emoji": "🧥",
   "mo_ta": "Áo tay dài có đệm khuỷu tay, phù hợp thủ môn thi đấu sân cỏ.",
   "size": ["M", "L", "XL"]},
  {"id": 5, "ten": "Bộ quần áo tập luyện", "gia": 390000, "loai": "Áo", "emoji": "🎽",
   "mo_ta": "Bộ đồ tập gồm áo và quần, chất liệu co giãn 4 chiều, mặc thoải mái.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 6, "ten": "Quần đá banh thi đấu", "gia": 220000, "loai": "Quần", "emoji": "🩳",
   "mo_ta": "Quần short thi đấu nhẹ, lưng thun có dây rút, túi nhỏ bên hông.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 7, "ten": "Quần short tập luyện", "gia": 180000, "loai": "Quần", "emoji": "🩳",
   "mo_ta": "Quần short vải gió mỏng, nhanh khô, thích hợp tập luyện hằng ngày.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 8, "ten": "Giày đá banh sân cỏ nhân tạo", "gia": 650000, "loai": "Giày", "emoji": "👟",
   "mo_ta": "Giày đế TF nhiều gai thấp, bám sân tốt, phù hợp sân cỏ nhân tạo 5 và 7 người.",
   "size": ["39", "40", "41", "42", "43"]},
  {"id": 9, "ten": "Giày đá banh sân cỏ tự nhiên", "gia": 1250000, "loai": "Giày", "emoji": "👟",
   "mo_ta": "Giày đế FG gai dài, thân giày da mềm ôm chân, cảm giác bóng tốt.",
   "size": ["39", "40", "41", "42", "43"]},
  {"id": 10, "ten": "Găng tay thủ môn", "gia": 280000, "loai": "Phụ kiện", "emoji": "🧤",
   "mo_ta": "Lòng bàn tay latex bám bóng, có thanh nẹp ngón bảo vệ.",
   "size": ["8", "9", "10"]},
  {"id": 11, "ten": "Tất đá banh", "gia": 60000, "loai": "Phụ kiện", "emoji": "🧦",
   "mo_ta": "Tất cổ cao dày vừa phải, có lớp đệm gót và mũi chân.",
   "size": []},
  {"id": 12, "ten": "Bóng đá số 5", "gia": 350000, "loai": "Phụ kiện", "emoji": "⚽",
   "mo_ta": "Bóng khâu máy, size 5 tiêu chuẩn, bền và nảy tốt trên sân cỏ.",
   "size": []},
  {"id": 13, "ten": "Bọc ống đồng", "gia": 90000, "loai": "Phụ kiện", "emoji": "🛡️",
   "mo_ta": "Bọc ống đồng nhựa dẻo nhẹ, có đệm mút phía trong để bảo vệ ống chân.",
   "size": []},
  {"id": 14, "ten": "Balo đựng giày", "gia": 210000, "loai": "Phụ kiện", "emoji": "🎒",
   "mo_ta": "Balo có ngăn riêng để giày và bóng, chống nước nhẹ.",
   "size": []},
  {"id": 15, "ten": "Áo giữ nhiệt tay dài", "gia": 250000, "loai": "Áo", "emoji": "🧥",
   "mo_ta": "Áo bó giữ nhiệt mặc bên trong khi đá mùa lạnh, co giãn tốt, không cấn.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 16, "ten": "Áo khoác gió đá banh", "gia": 480000, "loai": "Áo", "emoji": "🧥",
   "mo_ta": "Áo khoác gió mỏng nhẹ, chống nước nhẹ, mặc khởi động trước trận.",
   "size": ["M", "L", "XL"]},
  {"id": 17, "ten": "Quần legging giữ nhiệt", "gia": 200000, "loai": "Quần", "emoji": "👖",
   "mo_ta": "Quần bó mặc trong quần short, giữ ấm và hỗ trợ cơ đùi khi vận động.",
   "size": ["S", "M", "L", "XL"]},
  {"id": 18, "ten": "Giày futsal đế bằng", "gia": 590000, "loai": "Giày", "emoji": "👟",
   "mo_ta": "Giày đế cao su phẳng cho sân futsal trong nhà, bám sàn tốt, không để lại vết.",
   "size": ["39", "40", "41", "42", "43"]},
  {"id": 19, "ten": "Băng đội trưởng", "gia": 40000, "loai": "Phụ kiện", "emoji": "🏅",
   "mo_ta": "Băng tay đội trưởng co giãn, có dán gai giữ cố định, dễ điều chỉnh.",
   "size": []},
  {"id": 20, "ten": "Túi đựng bóng", "gia": 120000, "loai": "Phụ kiện", "emoji": "👜",
   "mo_ta": "Túi lưới dây rút đựng được 1 đến 3 quả bóng, gọn nhẹ khi mang đi tập.",
   "size": []}
]
''';

class Product {
  final int id;
  final String ten;
  final int gia;
  final String loai;
  final String emoji;
  final String moTa;
  final String? anh;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.ten,
    required this.gia,
    required this.loai,
    required this.emoji,
    required this.moTa,
    required this.sizes,
    this.anh,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      ten: json['ten'] as String,
      gia: json['gia'] as int,
      loai: json['loai'] as String,
      emoji: json['emoji'] as String,
      moTa: json['mo_ta'] as String,
      anh: json['anh'] as String?,
      sizes: (json['size'] as List).map((e) => e.toString()).toList(),
    );
  }
}

// đọc chuỗi JSON thành danh sách Product
List<Product> docSanPham() {
  final List<dynamic> data = jsonDecode(duLieuJson) as List<dynamic>;
  return data
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}

// 450000 -> 450.000 đ
String dinhDangGia(int value) {
  final text = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < text.length; i++) {
    buffer.write(text[i]);
    final con = text.length - i - 1;
    if (con > 0 && con % 3 == 0) buffer.write('.');
  }
  return '${buffer} đ';
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop đá banh',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      // màn hình rộng (máy tính) thì thu lại thành khung điện thoại
      builder: (context, child) {
        final size = MediaQuery.of(context).size;
        if (size.width < 600) return child!;
        final h = min(size.height - 32, 820.0);
        const w = 390.0;
        return Container(
          color: const Color(0xFFD9DCE3),
          alignment: Alignment.center,
          child: Container(
            width: w,
            height: h,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(40),
              boxShadow: const [
                BoxShadow(color: Colors.black38, blurRadius: 24),
              ],
            ),
            padding: const EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(w - 16, h - 16),
                ),
                child: child!,
              ),
            ),
          ),
        );
      },
      home: const ListSanPham(),
    );
  }
}

class ListSanPham extends StatefulWidget {
  const ListSanPham({super.key});

  @override
  State<ListSanPham> createState() => _ListSanPhamState();
}

class _ListSanPhamState extends State<ListSanPham> {
  static const int pageSize = 8;

  final List<Product> dsSanPham = docSanPham();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final pageCount = (dsSanPham.length / pageSize).ceil();
    final start = currentPage * pageSize;
    final end = min(start + pageSize, dsSanPham.length);
    // lấy các sản phẩm của trang hiện tại
    final ds = dsSanPham.sublist(start, end);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
            onPressed: () {
              setState(() {
                currentPage = 0;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: ds.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemBuilder: (context, index) {
                final product = ds[index];
                return ProductCard(
                  product: product,
                  // bấm vào thì sang trang chi tiết
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetail(product: product),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Trang trước',
                onPressed: currentPage > 0
                    ? () => setState(() => currentPage--)
                    : null,
              ),
              Text('Trang ${currentPage + 1} / $pageCount'),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Trang tiếp',
                onPressed: currentPage < pageCount - 1
                    ? () => setState(() => currentPage++)
                    : null,
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

// hình sản phẩm: có link thì tải hình, lỗi hoặc không có thì hiện emoji
class HinhSanPham extends StatelessWidget {
  final Product product;
  final double emojiSize;

  const HinhSanPham({super.key, required this.product, this.emojiSize = 56});

  @override
  Widget build(BuildContext context) {
    final emoji = Center(
      child: Text(product.emoji, style: TextStyle(fontSize: emojiSize)),
    );
    final url = product.anh;
    if (url == null || url.isEmpty) return emoji;
    return Image.network(
      url,
      fit: BoxFit.contain,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (context, error, stackTrace) => emoji,
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HinhSanPham(product: product)),
              const SizedBox(height: 8),
              Text(
                product.ten,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                product.loai,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 4),
              Text(
                dinhDangGia(product.gia),
                style: const TextStyle(
                  color: Colors.indigo,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductDetail extends StatefulWidget {
  // nhận từ trang danh sách
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  String? sizeChon;

  void themVaoGio() {
    final p = widget.product;
    // sản phẩm có size thì phải chọn size trước
    if (p.sizes.isNotEmpty && sizeChon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bạn chọn size trước nhé')),
      );
      return;
    }
    final size = sizeChon == null ? '' : ' (size $sizeChon)';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Đã thêm ${p.ten}$size vào giỏ')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết sản phẩm')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 240,
              child: HinhSanPham(product: p, emojiSize: 110),
            ),
            const SizedBox(height: 20),
            Text(p.ten, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Giá: ${dinhDangGia(p.gia)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text('Loại: ${p.loai}'),
            const SizedBox(height: 16),
            Text(p.moTa, style: Theme.of(context).textTheme.bodyLarge),
            if (p.sizes.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text('Chọn size',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: p.sizes
                    .map(
                      (s) => ChoiceChip(
                        label: Text(s),
                        selected: sizeChon == s,
                        onSelected: (_) {
                          setState(() {
                            sizeChon = s;
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: themVaoGio,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Thêm vào giỏ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
