import 'dart:convert';

import 'package:flutter/material.dart';

// dữ liệu sản phẩm dạng JSON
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
  final List<String> sizes;

  const Product({
    required this.id,
    required this.ten,
    required this.gia,
    required this.loai,
    required this.emoji,
    required this.moTa,
    required this.sizes,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      ten: json['ten'] as String,
      gia: json['gia'] as int,
      loai: json['loai'] as String,
      emoji: json['emoji'] as String,
      moTa: json['mo_ta'] as String,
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

// 450000 -> 450.000đ
String dinhDangGia(int value) {
  final text = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < text.length; i++) {
    buffer.write(text[i]);
    final con = text.length - i - 1;
    if (con > 0 && con % 3 == 0) buffer.write('.');
  }
  return '${buffer}đ';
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
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const TrangChu(),
    );
  }
}

class TrangChu extends StatefulWidget {
  const TrangChu({super.key});

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  // mục menu đang chọn
  int selectedIndex = 0;

  // số phần tử của 3 list này phải bằng nhau
  final List<Widget> pages = const [
    CuaHang(),
    TrangMau(tieuDe: 'Yêu thích'),
    TrangMau(tieuDe: 'Giỏ hàng'),
    TrangMau(tieuDe: 'Hồ sơ'),
  ];

  final List<String> menuItems = ['Cửa hàng', 'Yêu thích', 'Giỏ hàng', 'Hồ sơ'];

  final List<IconData> menuIcons = [
    Icons.storefront,
    Icons.favorite_border,
    Icons.shopping_cart_outlined,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: List.generate(
          menuItems.length,
          (i) => NavigationDestination(
            icon: Icon(menuIcons[i]),
            label: menuItems[i],
          ),
        ),
      ),
    );
  }
}

class TrangMau extends StatelessWidget {
  final String tieuDe;
  const TrangMau({super.key, required this.tieuDe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tieuDe)),
      body: Center(child: Text('Nội dung $tieuDe')),
    );
  }
}

class CuaHang extends StatefulWidget {
  const CuaHang({super.key});

  @override
  State<CuaHang> createState() => _CuaHangState();
}

class _CuaHangState extends State<CuaHang> {
  final List<Product> dsSanPham = docSanPham();
  final List<String> dsLoai = ['Tất cả', 'Áo', 'Quần', 'Giày', 'Phụ kiện'];
  String loaiChon = 'Tất cả';

  @override
  Widget build(BuildContext context) {
    // lọc theo loại đang chọn
    final ds = loaiChon == 'Tất cả'
        ? dsSanPham
        : dsSanPham.where((p) => p.loai == loaiChon).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop quần áo đá banh'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: dsLoai
                  .map(
                    (loai) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(loai),
                        selected: loaiChon == loai,
                        onSelected: (_) {
                          setState(() {
                            loaiChon = loai;
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: ds.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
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
        ],
      ),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.green.shade50,
                alignment: Alignment.center,
                child: Text(product.emoji, style: const TextStyle(fontSize: 60)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.ten,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dinhDangGia(product.gia),
                    style: const TextStyle(
                      color: Colors.red,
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
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(p.emoji, style: const TextStyle(fontSize: 100)),
            ),
            const SizedBox(height: 20),
            Text(p.ten, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              dinhDangGia(p.gia),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.red,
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
