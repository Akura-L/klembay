import 'package:flutter/material.dart';

class Product {
  final String id;
  final String title;
  final String description;
  final String? youtubeUrl;
  final List<String> imageUrls;
  final double startingPrice;
  final double currentBid;
  final String category;
  final String sellerId;
  final String sellerName;
  final DateTime endTime;
  final List<Bid> bids;
  final int bidCount;
  final bool isActive;
  final String? condition;
  final String? brand;

  Product({
    required this.id,
    required this.title,
    required this.description,
    this.youtubeUrl,
    required this.imageUrls,
    required this.startingPrice,
    required this.currentBid,
    required this.category,
    required this.sellerId,
    required this.sellerName,
    required this.endTime,
    this.bids = const [],
    this.bidCount = 0,
    this.isActive = true,
    this.condition,
    this.brand,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      youtubeUrl: json['youtubeUrl'],
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      startingPrice: (json['startingPrice'] ?? 0).toDouble(),
      currentBid: (json['currentBid'] ?? 0).toDouble(),
      category: json['category'] ?? '',
      sellerId: json['sellerId'] ?? '',
      sellerName: json['sellerName'] ?? '',
      endTime: json['endTime'] != null 
          ? DateTime.parse(json['endTime']) 
          : DateTime.now().add(const Duration(days: 7)),
      bids: json['bids'] != null 
          ? (json['bids'] as List).map((b) => Bid.fromJson(b)).toList() 
          : [],
      bidCount: json['bidCount'] ?? 0,
      isActive: json['isActive'] ?? true,
      condition: json['condition'],
      brand: json['brand'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'youtubeUrl': youtubeUrl,
      'imageUrls': imageUrls,
      'startingPrice': startingPrice,
      'currentBid': currentBid,
      'category': category,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'endTime': endTime.toIso8601String(),
      'bids': bids.map((b) => b.toJson()).toList(),
      'bidCount': bidCount,
      'isActive': isActive,
      'condition': condition,
      'brand': brand,
    };
  }

  bool get isEnded => DateTime.now().isAfter(endTime);
  
  Duration get timeRemaining {
    final now = DateTime.now();
    if (endTime.isBefore(now)) return Duration.zero;
    return endTime.difference(now);
  }

  Product copyWith({
    String? id,
    String? title,
    String? description,
    String? youtubeUrl,
    List<String>? imageUrls,
    double? startingPrice,
    double? currentBid,
    String? category,
    String? sellerId,
    String? sellerName,
    DateTime? endTime,
    List<Bid>? bids,
    int? bidCount,
    bool? isActive,
    String? condition,
    String? brand,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      startingPrice: startingPrice ?? this.startingPrice,
      currentBid: currentBid ?? this.currentBid,
      category: category ?? this.category,
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      endTime: endTime ?? this.endTime,
      bids: bids ?? this.bids,
      bidCount: bidCount ?? this.bidCount,
      isActive: isActive ?? this.isActive,
      condition: condition ?? this.condition,
      brand: brand ?? this.brand,
    );
  }
}

class Bid {
  final String id;
  final String productId;
  final String userId;
  final String userName;
  final double amount;
  final DateTime timestamp;

  Bid({
    required this.id,
    required this.productId,
    required this.userId,
    required this.userName,
    required this.amount,
    required this.timestamp,
  });

  factory Bid.fromJson(Map<String, dynamic> json) {
    return Bid(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      timestamp: json['timestamp'] != null 
          ? DateTime.parse(json['timestamp']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'userId': userId,
      'userName': userName,
      'amount': amount,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class AppUser {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final bool isBA;
  final bool hasPaidSubscription;
  final DateTime? subscriptionEndDate;
  final List<String> wonAuctions;
  final int penaltyCount;
  final DateTime createdAt;

  AppUser({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.isBA = false,
    this.hasPaidSubscription = false,
    this.subscriptionEndDate,
    this.wonAuctions = const [],
    this.penaltyCount = 0,
    required this.createdAt,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      photoUrl: json['photoUrl'],
      isBA: json['isBA'] ?? false,
      hasPaidSubscription: json['hasPaidSubscription'] ?? false,
      subscriptionEndDate: json['subscriptionEndDate'] != null 
          ? DateTime.parse(json['subscriptionEndDate']) 
          : null,
      wonAuctions: List<String>.from(json['wonAuctions'] ?? []),
      penaltyCount: json['penaltyCount'] ?? 0,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'isBA': isBA,
      'hasPaidSubscription': hasPaidSubscription,
      'subscriptionEndDate': subscriptionEndDate?.toIso8601String(),
      'wonAuctions': wonAuctions,
      'penaltyCount': penaltyCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  bool get canBid => hasPaidSubscription && penaltyCount < 3;

  AppUser copyWith({
    String? id,
    String? email,
    String? name,
    String? photoUrl,
    bool? isBA,
    bool? hasPaidSubscription,
    DateTime? subscriptionEndDate,
    List<String>? wonAuctions,
    int? penaltyCount,
    DateTime? createdAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      isBA: isBA ?? this.isBA,
      hasPaidSubscription: hasPaidSubscription ?? this.hasPaidSubscription,
      subscriptionEndDate: subscriptionEndDate ?? this.subscriptionEndDate,
      wonAuctions: wonAuctions ?? this.wonAuctions,
      penaltyCount: penaltyCount ?? this.penaltyCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Category {
  final String id;
  final String name;
  final IconData icon;
  final String imageUrl;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageUrl,
  });

  static List<Category> get all => [
    Category(id: 'electronics', name: 'Electronics', icon: Icons.devices, imageUrl: 'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400'),
    Category(id: 'fashion', name: 'Fashion', icon: Icons.checkroom, imageUrl: 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=400'),
    Category(id: 'home', name: 'Home & Garden', icon: Icons.home, imageUrl: 'https://images.unsplash.com/photo-1484101403633-562f891dc89a?w=400'),
    Category(id: 'sports', name: 'Sports', icon: Icons.sports_basketball, imageUrl: 'https://images.unsplash.com/photo-1461896836934-f761c3c35914?w=400'),
    Category(id: 'collectibles', name: 'Collectibles', icon: Icons.collections, imageUrl: 'https://images.unsplash.com/photo-1618164436241-4473940d1f5c?w=400'),
    Category(id: 'vehicles', name: 'Vehicles', icon: Icons.directions_car, imageUrl: 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=400'),
    Category(id: 'toys', name: 'Toys & Games', icon: Icons.toys, imageUrl: 'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=400'),
    Category(id: 'art', name: 'Art', icon: Icons.palette, imageUrl: 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400'),
  ];
}