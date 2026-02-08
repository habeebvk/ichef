import 'package:get/get.dart';

class ProductController extends GetxController {
  final menuItems = [
    {
      'name': 'Grilled Chicken',
      'price': '18.99',
      'image': 'assets/images/menu_item_1.png',
    },
    {
      'name': 'Vegetable Stir Fry',
      'price': '14.99',
      'image': 'assets/images/menu_item_2.png',
    },
    {
      'name': 'Healthy Bowl',
      'price': '12.49',
      'image': 'assets/images/menu_item_1.png',
    },
    {
      'name': 'Roasted Chicken',
      'price': '19.99',
      'image': 'assets/images/menu_item_2.png',
    },
    {
      'name': 'Garden Salad',
      'price': '9.99',
      'image': 'assets/images/menu_item_1.png',
    },
    {
      'name': 'Chicken Platter',
      'price': '22.99',
      'image': 'assets/images/menu_item_2.png',
    },
  ].obs;

  final categories = [
    'Popular',
    'Appetizers',
    'Main course',
    'Desserts',
    'Beverages',
    'Specials',
  ];

  final selectedCategory = 'Popular'.obs;
  final searchText = ''.obs;
  final tableTitle = 'Add Table'.obs;
  final cartCount = 0.obs;
  final isDeliveryMode = false.obs;

  final cartItems = <Map<String, dynamic>>[].obs;

  List<Map<String, String>> get filteredMenuItems {
    if (searchText.value.isEmpty) return menuItems;
    return menuItems
        .where(
          (item) => item['name']!.toLowerCase().contains(
            searchText.value.toLowerCase(),
          ),
        )
        .toList();
  }

  double get subtotal => cartItems.fold(
    0,
    (sum, item) => sum + ((item['qty'] as int) * (item['price'] as double)),
  );

  double get tax => subtotal * 0.10;

  double get grandTotal => subtotal + tax;

  void _updateCartCount() {
    cartCount.value = cartItems.fold(
      0,
      (sum, item) => sum + (item['qty'] as int),
    );
  }

  void toggleTableTitle() {
    if (tableTitle.value == 'Add Table') {
      tableTitle.value = 'Table T1';
    } else {
      tableTitle.value = 'Add Table';
    }
  }

  void toggleDeliveryMode() {
    isDeliveryMode.value = !isDeliveryMode.value;
  }

  void addToCart(Map<String, String> item) {
    final existingIndex = cartItems.indexWhere(
      (element) => element['name'] == item['name'],
    );
    final price = double.tryParse(item['price'] ?? '0') ?? 0.0;

    if (existingIndex != -1) {
      final existingItem = cartItems[existingIndex];
      cartItems[existingIndex] = {
        ...existingItem,
        'qty': (existingItem['qty'] as int) + 1,
      };
    } else {
      cartItems.add({'name': item['name']!, 'qty': 1, 'price': price});
    }
    _updateCartCount();
  }

  void incrementQty(int index) {
    if (index >= 0 && index < cartItems.length) {
      final item = cartItems[index];
      cartItems[index] = {...item, 'qty': (item['qty'] as int) + 1};
      _updateCartCount();
    }
  }

  void decrementQty(int index) {
    if (index >= 0 && index < cartItems.length) {
      final item = cartItems[index];
      final qty = (item['qty'] as int) - 1;
      if (qty <= 0) {
        cartItems.removeAt(index);
      } else {
        cartItems[index] = {...item, 'qty': qty};
      }
      _updateCartCount();
    }
  }

  void removeItem(int index) {
    if (index >= 0 && index < cartItems.length) {
      cartItems.removeAt(index);
      _updateCartCount();
    }
  }

  void updateNote(int index, String note) {
    if (index >= 0 && index < cartItems.length) {
      final item = cartItems[index];
      cartItems[index] = {...item, 'note': note};
    }
  }
}
