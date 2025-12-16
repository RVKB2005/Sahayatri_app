import 'package:sahayatri/models/guide_model.dart';

class MockDataService {
  // Mock Guides Data
  static final List<Guide> guides = [
    Guide(
      id: 'g1',
      name: 'Ramesh Kumar',
      bio:
          'Experienced guide with a passion for Jharkhand history and temples.',
      profileImage: 'https://randomuser.me/api/portraits/men/1.jpg',
      experienceYears: 5,
      languages: ['Hindi', 'English', 'Nagpuri'],
      specializations: ['History', 'Temples'],
      rating: 4.8,
      pricePerHour: 500,
      location: const GeoLocation(23.3441, 85.3096), // Ranchi
      certifications: ['Certified Tourist Guide', 'First Aid'],
      availability: {},
      phoneNumber: '+91 9876543210',
      email: 'ramesh.kumar@example.com',
    ),
    Guide(
      id: 'g2',
      name: 'Sita Devi',
      bio: 'Local expert in art, culture, and traditional cuisine.',
      profileImage: 'https://randomuser.me/api/portraits/women/2.jpg',
      experienceYears: 3,
      languages: ['Hindi', 'Bengali'],
      specializations: ['Art', 'Culture', 'Food'],
      rating: 4.5,
      pricePerHour: 400,
      location: const GeoLocation(24.4826, 86.6960), // Deoghar
      certifications: ['Cultural Ambassador'],
      availability: {},
      phoneNumber: '+91 9876543211',
      email: 'sita.devi@example.com',
    ),
    Guide(
      id: 'g3',
      name: 'Arjun Munda',
      bio: 'Nature enthusiast and trekking guide specializing in wildlife.',
      profileImage: 'https://randomuser.me/api/portraits/men/3.jpg',
      experienceYears: 8,
      languages: ['Hindi', 'English', 'Mundari'],
      specializations: ['Trekking', 'Wildlife', 'Nature'],
      rating: 4.9,
      pricePerHour: 600,
      location: const GeoLocation(23.7376, 84.1167), // Netarhat
      certifications: ['Certified Trekking Guide', 'Wildlife Expert'],
      availability: {},
      phoneNumber: '+91 9876543212',
      email: 'arjun.munda@example.com',
    ),
  ];

  // Mock Places (Destinations)
  static final List<Map<String, dynamic>> places = [
    {
      'id': 'p1',
      'name': 'Dassam Falls',
      'description':
          'A spectacular waterfall across the Kanchi River, falling from a height of 144 feet.',
      'image': 'assets/dassam_falls.jpg',
      'location': 'Ranchi',
      'rating': 4.7,
      'category': 'Nature',
      'coordinates': {'lat': 23.1467, 'lng': 85.4400},
    },
    {
      'id': 'p2',
      'name': 'Baidyanath Temple',
      'description':
          'One of the twelve Jyotirlingas, the most sacred abodes of Shiva.',
      'image': 'assets/Baidyanath_Temple.jpg',
      'location': 'Deoghar',
      'rating': 4.9,
      'category': 'Spiritual',
      'coordinates': {'lat': 24.4922, 'lng': 86.7008},
    },
    {
      'id': 'p3',
      'name': 'Betla National Park',
      'description':
          'One of the first national parks in India to become a tiger reserve under Project Tiger.',
      'image': 'assets/betlanp.png',
      'location': 'Latehar',
      'rating': 4.6,
      'category': 'Wildlife',
      'coordinates': {'lat': 23.8833, 'lng': 84.1833},
    },
    {
      'id': 'p4',
      'name': 'Netarhat',
      'description':
          'Known as the "Queen of Chotanagpur", famous for its sunrise and sunset views.',
      'image': 'assets/netarhat.jpg',
      'location': 'Latehar',
      'rating': 4.8,
      'category': 'Nature',
      'coordinates': {'lat': 23.4833, 'lng': 84.2667},
    },
    {
      'id': 'p5',
      'name': 'Sun Temple',
      'description':
          'A beautiful temple built in the shape of a chariot with 18 wheels and 7 horses.',
      'image': 'assets/sun_temple.glb', // Placeholder for image
      'location': 'Ranchi',
      'rating': 4.5,
      'category': 'Spiritual',
      'coordinates': {'lat': 23.1833, 'lng': 85.5167},
    },
  ];

  // Mock Marketplace Data
  static final Map<String, List<Map<String, dynamic>>> marketplace = {
    'Handicrafts': [
      {
        'id': 'h1',
        'name': 'Dhokra Art Piece',
        'description':
            'Traditional tribal metal casting art using lost-wax casting technique.',
        'price': 1500,
        'image': 'assets/dhokra.jpg',
        'artisan': 'Ravi Malar',
      },
      {
        'id': 'h2',
        'name': 'Sohrai Painting',
        'description':
            'Traditional mural painting practiced by indigenous women.',
        'price': 2500,
        'image': 'assets/Sohrai.jpg',
        'artisan': 'Anita Devi',
      },
      {
        'id': 'h3',
        'name': 'Bamboo Basket',
        'description': 'Handwoven bamboo basket, eco-friendly and durable.',
        'price': 450,
        'image': 'assets/bangles.png', // Using placeholder
        'artisan': 'Tribal Co-op',
      },
    ],
    'Events': [
      {
        'id': 'e1',
        'name': 'Sarhul Festival',
        'date': 'April 15, 2024',
        'location': 'Ranchi',
        'description':
            'The most popular tribal festival celebrating nature and the Sal tree.',
        'image': 'assets/festival1.png',
      },
      {
        'id': 'e2',
        'name': 'Karma Puja',
        'date': 'September 20, 2024',
        'location': 'All Jharkhand',
        'description':
            'A festival of nature and harvest, celebrating the Karma tree.',
        'image': 'assets/festival2.png',
      },
    ],
    'Homestays': [
      {
        'id': 'hs1',
        'name': 'Tribal Heritage Stay',
        'location': 'Netarhat',
        'price': 1200,
        'rating': 4.8,
        'image': 'assets/netarhat.jpg',
        'amenities': ['Wifi', 'Home Food', 'Guided Walk'],
      },
      {
        'id': 'hs2',
        'name': 'Forest View Cottage',
        'location': 'Betla',
        'price': 1800,
        'rating': 4.6,
        'image': 'assets/betlanp.png',
        'amenities': ['Bonfire', 'Safari Booking', 'AC'],
      },
    ],
    'Ecotourism': [
      {
        'id': 'et1',
        'name': 'Dalma Hill Trek',
        'location': 'Jamshedpur',
        'difficulty': 'Moderate',
        'image': 'assets/dalma.jpg',
      },
      {
        'id': 'et2',
        'name': 'Patratu Valley Drive',
        'location': 'Ramgarh',
        'difficulty': 'Easy',
        'image': 'assets/jharkhand.png', // Placeholder
      },
    ],
  };

  // Mock Safety Data
  static final List<Map<String, dynamic>> safetySpots = [
    {
      'name': 'Ranchi Sadar Hospital',
      'type': 'Hospital',
      'lat': 23.3441,
      'lng': 85.3096,
      'phone': '102',
    },
    {
      'name': 'Lalpur Police Station',
      'type': 'Police',
      'lat': 23.3550,
      'lng': 85.3250,
      'phone': '100',
    },
    {
      'name': 'Deoghar District Hospital',
      'type': 'Hospital',
      'lat': 24.4826,
      'lng': 86.6960,
      'phone': '102',
    },
  ];

  // Mock Hotels & Restaurants
  static final List<Map<String, dynamic>> hotels = [
    {
      'name': 'Radisson Blu Hotel',
      'address': 'Main Road, Ranchi',
      'rating': 4.5,
      'price': '₹6,500',
      'image':
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/36186871.jpg?k=123', // Placeholder
    },
    {
      'name': 'Capitol Hill',
      'address': 'Mahatma Gandhi Marg, Ranchi',
      'rating': 4.3,
      'price': '₹4,500',
      'image':
          'https://cf.bstatic.com/xdata/images/hotel/max1024x768/36186871.jpg?k=123', // Placeholder
    },
  ];

  static final List<Map<String, dynamic>> restaurants = [
    {
      'name': 'Kaveri Restaurant',
      'cuisine': 'North Indian, Chinese',
      'rating': 4.4,
      'location': 'Ranchi',
      'image':
          'https://b.zmtcdn.com/data/pictures/chains/2/18602232/123.jpg', // Placeholder
    },
    {
      'name': 'Yellow Sapphire',
      'cuisine': 'Continental, Indian',
      'rating': 4.6,
      'location': 'Ranchi',
      'image':
          'https://b.zmtcdn.com/data/pictures/chains/2/18602232/123.jpg', // Placeholder
    },
  ];
  static final List<Map<String, dynamic>> galleryMedia = [
    // Commented out Experience Jharkhand card
    // {
    //   'type': 'youtube',
    //   'thumbnail': 'assets/jharkhand.png', // Placeholder
    //   'title': 'Experience Jharkhand',
    //   'url': 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', // Placeholder URL
    // },
    {
      'type': 'instagram',
      'thumbnail': 'assets/dassam_falls.jpg',
      'title': 'Dassam Falls Beauty',
      'url': 'https://www.instagram.com/jharkhandtourism',
    },
    {
      'type': 'x',
      'thumbnail': 'assets/betlanp.png',
      'title': 'Wildlife of Betla',
      'url': 'https://twitter.com/VisitJharkhand',
    },
    {
      'type': 'youtube',
      'thumbnail': 'assets/netarhat.jpg',
      'title': 'Sunrise at Netarhat',
      'url':
          'https://www.youtube.com/watch?v=A0VpB-Wc08I&pp=ygUibmV0YXJoYXQgc3VucmlzZSBqaGFya2hhbmQgdG91cmlzbQ%3D%3D',
    },
  ];
}
