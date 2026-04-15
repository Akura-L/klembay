import 'dart:math';
import '../models/product_model.dart';

class MockDataService {
  static final Random _random = Random();

  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        title: 'Vintage Sony Walkman WM-F2015',
        description: 'Classic vintage Sony Walkman in working condition. Original cassette deck fully functional. Includes original headphones. Perfect for collectors or retro music enthusiasts.',
        imageUrls: [
          'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=800',
          'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=800',
        ],
        startingPrice: 45.00,
        currentBid: 78.50,
        category: 'electronics',
        sellerId: 'ba_1',
        sellerName: 'RetroVault BA',
        endTime: DateTime.now().add(const Duration(hours: 18)),
        bidCount: 12,
        condition: 'Good',
        brand: 'Sony',
      ),
      Product(
        id: '2',
        title: 'Nike Air Jordan 1 Retro High OG',
        description: 'Authentic Nike Air Jordan 1 in Chicago colorway. Size 10. Worn only twice, excellent condition. Original box and tags included.',
        imageUrls: [
          'https://images.unsplash.com/photo-1556906781-9a412961c28c?w=800',
          'https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=800',
        ],
        startingPrice: 150.00,
        currentBid: 285.00,
        category: 'fashion',
        sellerId: 'ba_2',
        sellerName: 'SneakerHead BA',
        endTime: DateTime.now().add(const Duration(hours: 24)),
        bidCount: 28,
        condition: 'Like New',
        brand: 'Nike',
      ),
      Product(
        id: '3',
        title: 'Antique Oak Writing Desk',
        description: 'Beautiful antique oak writing desk from early 1900s. Three drawers, brass hardware. Minor wear consistent with age. Dimensions: 48" x 24" x 30".',
        imageUrls: [
          'https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?w=800',
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800',
        ],
        startingPrice: 200.00,
        currentBid: 425.00,
        category: 'home',
        sellerId: 'ba_3',
        sellerName: 'EstateFinds BA',
        endTime: DateTime.now().add(const Duration(days: 2)),
        bidCount: 15,
        condition: 'Good',
        brand: 'Antique',
      ),
      Product(
        id: '4',
        title: '1999 Pokémon Charizard Holo Card',
        description: 'PSA graded 7.5 Near Mint-Mint condition. Base Set Unlimited edition. One of the most sought-after Pokémon cards in excellent condition.',
        imageUrls: [
          'https://images.unsplash.com/photo-1613771404784-3a5686aa2be3?w=800',
          'https://images.unsplash.com/photo-1632501641765-e568d90b76c7?w=800',
        ],
        startingPrice: 500.00,
        currentBid: 1250.00,
        category: 'collectibles',
        sellerId: 'ba_4',
        sellerName: 'CardKing BA',
        endTime: DateTime.now().add(const Duration(days: 1)),
        bidCount: 45,
        condition: 'Near Mint',
        brand: 'Pokémon',
      ),
      Product(
        id: '5',
        title: 'TaylorMade SIM2 Driver - Graphite',
        description: 'TaylorMade SIM2 Driver, stiff flex, 10.5° loft. Used for one season, excellent condition. Comes with headcover. Perfect for mid-handicap golfers.',
        imageUrls: [
          'https://images.unsplash.com/photo-1535131749006-b7f58c99034b?w=800',
          'https://images.unsplash.com/photo-1593111774241-d529f12cf43f?w=800',
        ],
        startingPrice: 175.00,
        currentBid: 220.00,
        category: 'sports',
        sellerId: 'ba_5',
        sellerName: 'GolfPro BA',
        endTime: DateTime.now().add(const Duration(hours: 36)),
        bidCount: 8,
        condition: 'Very Good',
        brand: 'TaylorMade',
      ),
      Product(
        id: '6',
        title: '2018 Honda Civic EX-T - Low Miles',
        description: '2018 Honda Civic EX-T, 32,000 miles, clean title. Sunroof, Apple CarPlay, lane keeping assist. One owner, no accidents. Garage kept.',
        imageUrls: [
          'https://images.unsplash.com/photo-1590362891991-f776e747a588?w=800',
          'https://images.unsplash.com/photo-1606611013016-969c19ba27bb?w=800',
        ],
        startingPrice: 15000.00,
        currentBid: 18250.00,
        category: 'vehicles',
        sellerId: 'ba_6',
        sellerName: 'AutoDeals BA',
        endTime: DateTime.now().add(const Duration(days: 3)),
        bidCount: 22,
        condition: 'Excellent',
        brand: 'Honda',
      ),
      Product(
        id: '7',
        title: 'LEGO Star Wars UCS Millennium Falcon',
        description: 'Complete set #75192 with all original pieces and instructions. Built once and displayed in smoke-free home. No box but includes all bags numbered.',
        imageUrls: [
          'https://images.unsplash.com/photo-1585366119957-e9730b6d0f60?w=800',
          'https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=800',
        ],
        startingPrice: 350.00,
        currentBid: 580.00,
        category: 'toys',
        sellerId: 'ba_7',
        sellerName: 'BrickMaster BA',
        endTime: DateTime.now().add(const Duration(days: 1, hours: 12)),
        bidCount: 31,
        condition: 'Very Good',
        brand: 'LEGO',
      ),
      Product(
        id: '8',
        title: 'Original Oil Painting - Landscape',
        description: 'Original oil painting on canvas, 24" x 36". Beautiful landscape with mountains and lake. Signed by artist. Comes with gold frame.',
        imageUrls: [
          'https://images.unsplash.com/photo-1579783902614-a3fb3927b6a5?w=800',
          'https://images.unsplash.com/photo-1578301978693-85fa9c0320b9?w=800',
        ],
        startingPrice: 250.00,
        currentBid: 375.00,
        category: 'art',
        sellerId: 'ba_8',
        sellerName: 'ArtHouse BA',
        endTime: DateTime.now().add(const Duration(hours: 48)),
        bidCount: 14,
        condition: 'Excellent',
        brand: 'Original',
      ),
      Product(
        id: '9',
        title: 'iPhone 14 Pro Max 256GB - Space Black',
        description: 'iPhone 14 Pro Max, 256GB, Space Black. Unlocked for all carriers. Battery health 94%. Includes original charger and box. No scratches or cracks.',
        imageUrls: [
          'https://images.unsplash.com/photo-1591337676887-a217a6970a8a?w=800',
          'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=800',
        ],
        startingPrice: 650.00,
        currentBid: 780.00,
        category: 'electronics',
        sellerId: 'ba_1',
        sellerName: 'TechZone BA',
        endTime: DateTime.now().add(const Duration(hours: 20)),
        bidCount: 18,
        condition: 'Very Good',
        brand: 'Apple',
      ),
      Product(
        id: '10',
        title: 'Vintage Rolex Submariner Date',
        description: '1978 Rolex Submariner Date ref. 1680. Original dial, excellent condition. Service history available. Comes with original box and papers.',
        imageUrls: [
          'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800',
          'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800',
        ],
        startingPrice: 8000.00,
        currentBid: 12500.00,
        category: 'fashion',
        sellerId: 'ba_2',
        sellerName: 'LuxuryTime BA',
        endTime: DateTime.now().add(const Duration(days: 2)),
        bidCount: 35,
        condition: 'Excellent',
        brand: 'Rolex',
      ),
      Product(
        id: '11',
        title: 'Gibson Les Paul Standard 50s',
        description: 'Gibson Les Paul Standard 50s Heritage Cherry Sunburst. Played less than 10 times. Includes hardshell case and all case candy. Pro setup done.',
        imageUrls: [
          'https://images.unsplash.com/photo-1564186763535-ebb21ef5277f?w=800',
          'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=800',
        ],
        startingPrice: 1800.00,
        currentBid: 2250.00,
        category: 'collectibles',
        sellerId: 'ba_4',
        sellerName: 'GuitarVault BA',
        endTime: DateTime.now().add(const Duration(days: 1, hours: 6)),
        bidCount: 12,
        condition: 'Mint',
        brand: 'Gibson',
      ),
      Product(
        id: '12',
        title: 'Canon EOS R5 Mirrorless Camera',
        description: 'Canon EOS R5 body, 45MP full-frame. Shutter count under 5,000. Includes two batteries, charger, and camera bag. No sensor scratches.',
        imageUrls: [
          'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=800',
          'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=800',
        ],
        startingPrice: 2200.00,
        currentBid: 2650.00,
        category: 'electronics',
        sellerId: 'ba_1',
        sellerName: 'PhotoGear BA',
        endTime: DateTime.now().add(const Duration(hours: 30)),
        bidCount: 9,
        condition: 'Excellent',
        brand: 'Canon',
      ),
    ];
  }

  static List<Product> getProductsByCategory(String category) {
    return getSampleProducts()
        .where((p) => p.category == category)
        .toList();
  }

  static List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return getSampleProducts()
        .where((p) =>
            p.title.toLowerCase().contains(lowerQuery) ||
            p.description.toLowerCase().contains(lowerQuery) ||
            p.brand?.toLowerCase().contains(lowerQuery) == true)
        .toList();
  }

  static List<Product> getEndingSoon() {
    final products = getSampleProducts();
    products.sort((a, b) => a.endTime.compareTo(b.endTime));
    return products.take(6).toList();
  }

  static List<Product> getMostBid() {
    final products = getSampleProducts();
    products.sort((a, b) => b.bidCount.compareTo(a.bidCount));
    return products.take(6).toList();
  }
}