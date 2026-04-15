import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/product_model.dart';
import '../services/mock_data_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _selectedCategory = 'all';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _filteredProducts.isEmpty && _searchQuery.isEmpty && _selectedCategory == 'all' 
      ? _products 
      : _filteredProducts;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProductProvider() {
    loadProducts();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    
    _products = MockDataService.getSampleProducts();
    _isLoading = false;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _filterProducts();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _filterProducts();
    notifyListeners();
  }

  void _filterProducts() {
    _filteredProducts = _products.where((product) {
      bool matchesCategory = _selectedCategory == 'all' || product.category == _selectedCategory;
      bool matchesSearch = _searchQuery.isEmpty ||
          product.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (product.brand?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> get endingSoon => MockDataService.getEndingSoon();
  List<Product> get mostBid => MockDataService.getMostBid();

  Future<bool> placeBid(String productId, double amount, String userId, String userName) async {
    final productIndex = _products.indexWhere((p) => p.id == productId);
    if (productIndex == -1) return false;

    final product = _products[productIndex];
    if (amount <= product.currentBid) return false;

    final newBid = Bid(
      id: const Uuid().v4(),
      productId: productId,
      userId: userId,
      userName: userName,
      amount: amount,
      timestamp: DateTime.now(),
    );

    final updatedBids = [...product.bids, newBid];
    _products[productIndex] = product.copyWith(
      currentBid: amount,
      bids: updatedBids,
      bidCount: product.bidCount + 1,
    );

    _filterProducts();
    notifyListeners();
    return true;
  }

  Future<void> addProduct(Product product) async {
    _products.insert(0, product);
    _filterProducts();
    notifyListeners();
  }
}