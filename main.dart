import 'package:flutter/material.dart';

void main() => runApp(const GroceryApp());

const brand = Color(0xFF176B3A);
const pale = Color(0xFFEAF5ED);

class Product {
  final String name, category, unit, emoji;
  final double price;
  const Product(this.name, this.category, this.unit, this.price, this.emoji);
}

const products = <Product>[
  Product('Wheat Flour (Atta)', 'Flour', '1 kg', 160, '🌾'),
  Product('White Sugar', 'Sugar', '1 kg', 180, '🍚'),
  Product('Cooking Oil', 'Oil', '1 litre', 590, '🫒'),
  Product('Basmati Rice', 'Rice', '1 kg', 320, '🍚'),
  Product('Masoor Daal', 'Pulses', '1 kg', 280, '🫘'),
  Product('Red Chilli Powder', 'Spices', '200 g', 150, '🌶️'),
  Product('Chana Daal', 'Pulses', '1 kg', 260, '🫘'),
  Product('Tea', 'Beverages', '400 g', 650, '☕'),
];

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'M Junaid And Bros',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: brand, primary: brand),
      scaffoldBackgroundColor: const Color(0xFFF8FAF8),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: brand),
    ),
    home: const StoreHome(),
  );
}

class StoreHome extends StatefulWidget {
  const StoreHome({super.key});
  @override
  State<StoreHome> createState() => _StoreHomeState();
}

class _StoreHomeState extends State<StoreHome> {
  final Map<Product, int> cart = {};
  String category = 'All';
  String search = '';
  final categories = const ['All', 'Flour', 'Sugar', 'Oil', 'Rice', 'Pulses', 'Spices', 'Beverages'];

  int get count => cart.values.fold(0, (a, b) => a + b);
  double get subtotal => cart.entries.fold(0, (a, e) => a + e.key.price * e.value);

  void add(Product p) => setState(() => cart[p] = (cart[p] ?? 0) + 1);
  void remove(Product p) => setState(() {
    final n = (cart[p] ?? 0) - 1;
    if (n <= 0) { cart.remove(p); } else { cart[p] = n; }
  });

  @override
  Widget build(BuildContext context) {
    final shown = products.where((p) =>
      (category == 'All' || p.category == category) &&
      p.name.toLowerCase().contains(search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('M Junaid And Bros', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Korangi No. 3, Karachi', style: TextStyle(fontSize: 11, color: Colors.black54)),
        ]),
        actions: [
          IconButton(onPressed: () => showCart(), icon: Badge(label: Text('$count'), child: const Icon(Icons.shopping_bag_outlined))),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: brand, borderRadius: BorderRadius.circular(18)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Daily groceries, delivered.', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Order essentials from your local store in Karachi.', style: TextStyle(color: Colors.white70)),
            SizedBox(height: 12),
            Row(children: [Icon(Icons.location_on, color: Colors.white, size: 17), SizedBox(width: 4), Text('Delivery across Karachi', style: TextStyle(color: Colors.white))]),
          ]),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search atta, sugar, oil...',
            prefixIcon: const Icon(Icons.search),
            filled: true, fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
          onChanged: (v) => setState(() => search = v),
        ),
        const SizedBox(height: 18),
        const Text('Shop by category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal, children: categories.map((c) =>
          Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(
            label: Text(c), selected: category == c,
            selectedColor: pale, onSelected: (_) => setState(() => category = c),
          ))).toList())),
        const SizedBox(height: 14),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Popular products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('${shown.length} items', style: const TextStyle(color: Colors.black54)),
        ]),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: shown.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .82),
          itemBuilder: (context, i) {
            final p = shown[i];
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5EDE7))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 48)))),
                Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(p.unit, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 4),
                Text('Rs. ${p.price.toStringAsFixed(0)}', style: const TextStyle(color: brand, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                SizedBox(width: double.infinity, child: FilledButton.tonal(
                  onPressed: () => add(p), child: const Text('+ Add to cart'))),
              ]),
            );
          },
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(padding: const EdgeInsets.fromLTRB(16, 6, 16, 12), child: FilledButton(
          onPressed: count == 0 ? null : showCart,
          child: Text(count == 0 ? 'Your cart is empty' : 'View cart • $count items'),
        )),
      ),
    );
  }

  void showCart() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CartPage(
      cart: cart, subtotal: subtotal, onAdd: add, onRemove: remove,
    )));
  }
}

class CartPage extends StatefulWidget {
  final Map<Product, int> cart;
  final double subtotal;
  final void Function(Product) onAdd, onRemove;
  const CartPage({super.key, required this.cart, required this.subtotal, required this.onAdd, required this.onRemove});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final address = TextEditingController();
  final distance = TextEditingController(text: '2');
  String payment = 'Cash on Delivery';

  double get delivery {
    final km = double.tryParse(distance.text) ?? 0;
    if (widget.subtotal > 10000) return 0;
    return (200 + km * 100).clamp(100, double.infinity).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final entries = widget.cart.entries.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Your cart')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (entries.isEmpty) const Text('Your cart is empty. Go back and add products.'),
        ...entries.map((e) => Card(child: ListTile(
          title: Text(e.key.name), subtitle: Text('Rs. ${e.key.price.toStringAsFixed(0)} / ${e.key.unit}'),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(onPressed: () { widget.onRemove(e.key); setState(() {}); }, icon: const Icon(Icons.remove_circle_outline)),
            Text('${e.value}'),
            IconButton(onPressed: () { widget.onAdd(e.key); setState(() {}); }, icon: const Icon(Icons.add_circle_outline)),
          ]),
        ))),
        const SizedBox(height: 16),
        const Text('Delivery details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextField(controller: address, maxLines: 2, decoration: const InputDecoration(labelText: 'Full delivery address in Karachi', border: OutlineInputBorder())),
        const SizedBox(height: 10),
        TextField(controller: distance, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Estimated road distance from store (km)', border: OutlineInputBorder())),
        const SizedBox(height: 8),
        const Text('Distance is entered manually in this prototype. Live road-distance calculation needs a maps service.', style: TextStyle(color: Colors.black54, fontSize: 12)),
        const SizedBox(height: 16),
        const Text('Payment method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        DropdownButtonFormField<String>(
          value: payment, decoration: const InputDecoration(border: OutlineInputBorder()),
          items: const ['Cash on Delivery', 'JazzCash', 'Easypaisa', 'Bank Transfer'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (v) => setState(() => payment = v ?? payment),
        ),
        const SizedBox(height: 18),
        _line('Subtotal', widget.subtotal),
        _line('Delivery', delivery),
        const Divider(),
        _line('Total', widget.subtotal + delivery, bold: true),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: entries.isEmpty || address.text.trim().isEmpty ? null : () {
            showDialog(context: context, builder: (_) => AlertDialog(
              title: const Text('Prototype checkout'),
              content: Text('Your order details are ready.\\nPayment: $payment\\nTotal: Rs. ${(widget.subtotal + delivery).toStringAsFixed(0)}\\n\\nLive order submission is not connected yet.'),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
            ));
          },
          child: const Text('Place order'),
        ),
      ]),
    );
  }

  Widget _line(String label, double amount, {bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
      Text('Rs. ${amount.toStringAsFixed(0)}', style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, color: bold ? brand : null)),
    ]),
  );
}
