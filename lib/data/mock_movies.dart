import '../models/movie.dart';

final List<Movie> MOCK_MOVIES = [
   // =========================================================
  // FEATURED
  // =========================================================

  Movie(
    id: 'm-hero',
    title: 'AVENGERS: ENDGAME',
    year: 2019,
    durationMinutes: 181,
    rating: 8.4,
    genres: ['Action', 'Adventure', 'Sci-Fi'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/7RyHsO4yDXtBv1zUU1Y9ZJ7s6yO.jpg',
    synopsis:
        'After the devastating events of Avengers: Infinity War, the surviving heroes must find a way to reverse the destruction caused by Thanos and restore balance to the universe.',
    trailerUrl:
        'https://www.youtube.com/watch?v=TcMBFSGVi1c',

    director: 'Anthony Russo, Joe Russo',
    writer: 'Christopher Markus, Stephen McFeely',

    cast: [
      CastMember(
        id: 'hero-c1',
        name: 'Robert Downey Jr.',
        role: 'Tony Stark / Iron Man',
        avatarUrl: 'https://i.pravatar.cc/300?img=11',
      ),
      CastMember(
        id: 'hero-c2',
        name: 'Chris Evans',
        role: 'Steve Rogers / Captain America',
        avatarUrl: 'https://i.pravatar.cc/300?img=47',
      ),
      CastMember(
        id: 'hero-c3',
        name: 'Scarlett Johansson',
        role: 'Natasha Romanoff / Black Widow',
        avatarUrl: 'https://i.pravatar.cc/300?img=12',
      ),
      CastMember(
        id: 'hero-c4',
        name: 'Chris Hemsworth',
        role: 'Thor',
        avatarUrl: 'https://i.pravatar.cc/300?img=44',
      ),
      CastMember(
        id: 'hero-c5',
        name: 'Mark Ruffalo',
        role: 'Bruce Banner / Hulk',
        avatarUrl: 'https://i.pravatar.cc/300?img=13',
      ),
    ],

    featured: true,
    nowPlaying: true,
    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  // =========================================================
  // NOW PLAYING
  // =========================================================

  Movie(
    id: 'm1',
    title: 'SPIDER-MAN: NO WAY HOME',
    year: 2021,
    durationMinutes: 148,
    rating: 8.2,
    genres: ['Action', 'Adventure', 'Sci-Fi'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/iQFcwSGbZXMkeyKrxbPnwnRo5fl.jpg',
    synopsis:
        'Peter Parker asks Doctor Strange to restore his secret identity, but the spell goes wrong and brings dangerous villains from other universes into his world.',
    trailerUrl:
        'https://www.youtube.com/watch?v=JfVOs4VSpmA',

    director: 'Jon Watts',
    writer: 'Chris McKenna, Erik Sommers',

    cast: [
      CastMember(
        id: 'm1-c1',
        name: 'Tom Holland',
        role: 'Peter Parker / Spider-Man',
        avatarUrl: 'https://i.pravatar.cc/300?img=14',
      ),
      CastMember(
        id: 'm1-c2',
        name: 'Zendaya',
        role: 'MJ',
        avatarUrl: 'https://i.pravatar.cc/300?img=45',
      ),
      CastMember(
        id: 'm1-c3',
        name: 'Benedict Cumberbatch',
        role: 'Doctor Strange',
        avatarUrl: 'https://i.pravatar.cc/300?img=46',
      ),
      CastMember(
        id: 'm1-c4',
        name: 'Willem Dafoe',
        role: 'Green Goblin',
        avatarUrl: 'https://i.pravatar.cc/300?img=48',
      ),
    ],

    nowPlaying: true,
    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm2',
    title: 'TOP GUN: MAVERICK',
    year: 2022,
    durationMinutes: 131,
    rating: 8.3,
    genres: ['Action', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/62HCnUTziyWcpDaBO2i1DX17ljH.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/AaV1YIdWKUzWn0qGx3j0z7XnR8B.jpg',
    synopsis:
        'After more than thirty years as one of the Navy’s top aviators, Pete Maverick Mitchell returns to train a new generation of elite pilots for a dangerous mission.',
    trailerUrl:
        'https://www.youtube.com/watch?v=giXco2jaZ_4',

    director: 'Joseph Kosinski',
    writer: 'Jim Cash, Jack Epps Jr., Ehren Kruger',

    cast: [
      CastMember(
        id: 'm2-c1',
        name: 'Tom Cruise',
        role: 'Pete Mitchell / Maverick',
        avatarUrl: 'https://i.pravatar.cc/300?img=15',
      ),
      CastMember(
        id: 'm2-c2',
        name: 'Miles Teller',
        role: 'Bradley Bradshaw / Rooster',
        avatarUrl: 'https://i.pravatar.cc/300?img=46',
      ),
      CastMember(
        id: 'm2-c3',
        name: 'Jennifer Connelly',
        role: 'Penny Benjamin',
        avatarUrl: 'https://i.pravatar.cc/300?img=49',
      ),
      CastMember(
        id: 'm2-c4',
        name: 'Glen Powell',
        role: 'Jake Seresin / Hangman',
        avatarUrl: 'https://i.pravatar.cc/300?img=50',
      ),
    ],

    nowPlaying: true,
    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  // =========================================================
  // POPULAR
  // =========================================================

  Movie(
    id: 'm3',
    title: 'JOHN WICK: CHAPTER 4',
    year: 2023,
    durationMinutes: 169,
    rating: 7.6,
    genres: ['Action', 'Thriller', 'Crime'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/vZloFAK7NmvMGKE7VkF5UHaz0I.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/h8gHn0OzBoaefsYseUByqsm9U.jpg',
    synopsis:
        'John Wick discovers a way to defeat the High Table, but before he can earn his freedom, he must face a new enemy and a deadly series of battles across the world.',
    trailerUrl:
        'https://www.youtube.com/watch?v=qEVUtrk8_B4',

    director: 'Chad Stahelski',
    writer: 'Shay Hatten, Michael Finch',

    cast: [
      CastMember(
        id: 'm3-c1',
        name: 'Keanu Reeves',
        role: 'John Wick',
        avatarUrl: 'https://i.pravatar.cc/300?img=17',
      ),
      CastMember(
        id: 'm3-c2',
        name: 'Donnie Yen',
        role: 'Caine',
        avatarUrl: 'https://i.pravatar.cc/300?img=48',
      ),
      CastMember(
        id: 'm3-c3',
        name: 'Bill Skarsgård',
        role: 'Marquis Vincent de Gramont',
        avatarUrl: 'https://i.pravatar.cc/300?img=13',
      ),
      CastMember(
        id: 'm3-c4',
        name: 'Laurence Fishburne',
        role: 'Bowery King',
        avatarUrl: 'https://i.pravatar.cc/300?img=12',
      ),
      CastMember(
        id: 'm3-c5',
        name: 'Ian McShane',
        role: 'Winston Scott',
        avatarUrl: 'https://i.pravatar.cc/300?img=11',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),
  Movie(
    id: 'm4',
    title: 'Dune: Part Two',
    year: 2024,
    durationMinutes: 166,
    rating: 8.7,
    genres: ['Sci-Fi', 'Adventure', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/xOMo8BRK7PfcJv9JCnx7s5hj0PX.jpg',
    synopsis:
        'Paul Atreides unites with Chani and the Fremen while seeking revenge against those who destroyed his family.',

    trailerUrl:
        'https://www.youtube.com/watch?v=Way9Dexny3w',

    director: 'Denis Villeneuve',
    writer: 'Jon Spaihts, Denis Villeneuve',

    cast: [
      CastMember(
        id: 'm4-c1',
        name: 'Timothée Chalamet',
        role: 'Paul Atreides',
        avatarUrl: 'https://i.pravatar.cc/300?img=51',
      ),
      CastMember(
        id: 'm4-c2',
        name: 'Zendaya',
        role: 'Chani',
        avatarUrl: 'https://i.pravatar.cc/300?img=49',
      ),
      CastMember(
        id: 'm4-c3',
        name: 'Rebecca Ferguson',
        role: 'Lady Jessica',
        avatarUrl: 'https://i.pravatar.cc/300?img=32',
      ),
      CastMember(
        id: 'm4-c4',
        name: 'Austin Butler',
        role: 'Feyd-Rautha',
        avatarUrl: 'https://i.pravatar.cc/300?img=52',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm5',
    title: 'Inside Out 2',
    year: 2024,
    durationMinutes: 96,
    rating: 8.0,
    genres: ['Animation', 'Comedy', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/p5ozvmdgsmbWe0H8Xk7Rc8x5V5p.jpg',
    synopsis:
        'Riley enters her teenage years as new emotions arrive and challenge the balance inside her mind.',

    trailerUrl:
        'https://www.youtube.com/watch?v=LEjhY15eCx0',

    director: 'Kelsey Mann',
    writer: 'Meg LeFauve, Dave Holstein',

    cast: [
      CastMember(
        id: 'm5-c1',
        name: 'Amy Poehler',
        role: 'Joy',
        avatarUrl: 'https://i.pravatar.cc/300?img=25',
      ),
      CastMember(
        id: 'm5-c2',
        name: 'Maya Hawke',
        role: 'Anxiety',
        avatarUrl: 'https://i.pravatar.cc/300?img=43',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm6',
    title: 'Deadpool & Wolverine',
    year: 2024,
    durationMinutes: 128,
    rating: 8.0,
    genres: ['Action', 'Comedy', 'Sci-Fi'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/yDHYTfA3R0jFYba16jBB1ef8oIt.jpg',
    synopsis:
        'Deadpool teams up with Wolverine for an unpredictable mission that could change the Marvel universe.',

    trailerUrl:
        'https://www.youtube.com/watch?v=73_1biulkYk',

    director: 'Shawn Levy',
    writer: 'Ryan Reynolds, Rhett Reese, Paul Wernick',

    cast: [
      CastMember(
        id: 'm6-c1',
        name: 'Ryan Reynolds',
        role: 'Deadpool',
        avatarUrl: 'https://i.pravatar.cc/300?img=68',
      ),
      CastMember(
        id: 'm6-c2',
        name: 'Hugh Jackman',
        role: 'Wolverine',
        avatarUrl: 'https://i.pravatar.cc/300?img=69',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm7',
    title: 'The Wild Robot',
    year: 2024,
    durationMinutes: 102,
    rating: 8.5,
    genres: ['Animation', 'Adventure', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/wTnV3PCVW5O92JMrFvvrRcV39RU.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/v9acaWVVFdZT5yAU7J2B7d5Q6Gv.jpg',
    synopsis:
        'A robot named Roz becomes stranded on a remote island and learns to survive while forming a bond with a young gosling.',

    trailerUrl:
        'https://www.youtube.com/watch?v=67vbA5ZJdKQ',

    director: 'Chris Sanders',
    writer: 'Chris Sanders',

    cast: [
      CastMember(
        id: 'm7-c1',
        name: 'Lupita Nyong’o',
        role: 'Roz',
        avatarUrl: 'https://i.pravatar.cc/300?img=47',
      ),
      CastMember(
        id: 'm7-c2',
        name: 'Pedro Pascal',
        role: 'Fink',
        avatarUrl: 'https://i.pravatar.cc/300?img=70',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm8',
    title: 'Wicked',
    year: 2024,
    durationMinutes: 160,
    rating: 8.0,
    genres: ['Fantasy', 'Musical', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/xDGbZ0JJ3mYaGKy4Nzd9Kph6M9L.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/uKb22E0nlzr914bA9KyA5CVCOlV.jpg',
    synopsis:
        'Two young witches at a magical university form an unlikely friendship that changes the fate of Oz.',

    trailerUrl:
        'https://www.youtube.com/watch?v=6COmYeLsz4c',

    director: 'Jon M. Chu',
    writer: 'Winnie Holzman',

    cast: [
      CastMember(
        id: 'm8-c1',
        name: 'Cynthia Erivo',
        role: 'Elphaba',
        avatarUrl: 'https://i.pravatar.cc/300?img=44',
      ),
      CastMember(
        id: 'm8-c2',
        name: 'Ariana Grande',
        role: 'Glinda',
        avatarUrl: 'https://i.pravatar.cc/300?img=45',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  // =========================================================
  // MAKOTO SHINKAI
  // =========================================================

  Movie(
    id: 'm9',
    title: 'Your Name',
    year: 2016,
    durationMinutes: 107,
    rating: 8.4,
    genres: ['Animation', 'Romance', 'Fantasy'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/q719jXXEzOoYaps6babgKnONONX.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/7OMt0aE3i6h2D9K3M4mQ5Y0V5Wb.jpg',
    synopsis:
        'Two teenagers mysteriously begin switching bodies and discover a connection that crosses time and distance.',

    trailerUrl:
        'https://www.youtube.com/watch?v=xU47nhruN-Q',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm9-c1',
        name: 'Ryunosuke Kamiki',
        role: 'Taki Tachibana',
        avatarUrl: 'https://i.pravatar.cc/300?img=56',
      ),
      CastMember(
        id: 'm9-c2',
        name: 'Mone Kamishiraishi',
        role: 'Mitsuha Miyamizu',
        avatarUrl: 'https://i.pravatar.cc/300?img=41',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm10',
    title: 'Weathering with You',
    year: 2019,
    durationMinutes: 112,
    rating: 8.1,
    genres: ['Animation', 'Romance', 'Fantasy'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/qgrk7r1fV4IjuoeiGS5HOhXNdLJ.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/5K5E8xK0h2V5W7mP9dY6G6W9qJf.jpg',
    synopsis:
        'A runaway teenager meets a mysterious girl who has the power to control the weather.',

    trailerUrl:
        'https://www.youtube.com/watch?v=Q6iK6DjV_iE',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm10-c1',
        name: 'Daigo Hara',
        role: 'Hodaka Morishima',
        avatarUrl: 'https://i.pravatar.cc/300?img=57',
      ),
      CastMember(
        id: 'm10-c2',
        name: 'Nana Mori',
        role: 'Hina Amano',
        avatarUrl: 'https://i.pravatar.cc/300?img=42',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm11',
    title: 'Suzume',
    year: 2022,
    durationMinutes: 122,
    rating: 8.2,
    genres: ['Animation', 'Fantasy', 'Adventure'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/9yO3g3Jd2hV9Q4hV0z1h0g1v1Y.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/3GQKYh6Trm8pxd2R4v2Y0P8W7z.jpg',
    synopsis:
        'A teenage girl travels across Japan with a mysterious young man to close magical doors and prevent disasters.',

    trailerUrl:
        'https://www.youtube.com/watch?v=IfKNOUUtyCA',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm11-c1',
        name: 'Hokuto Matsumura',
        role: 'Sota Munakata',
        avatarUrl: 'https://i.pravatar.cc/300?img=58',
      ),
      CastMember(
        id: 'm11-c2',
        name: 'Nanoka Hara',
        role: 'Suzume Iwato',
        avatarUrl: 'https://i.pravatar.cc/300?img=43',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm12',
    title: 'The Garden of Words',
    year: 2013,
    durationMinutes: 46,
    rating: 7.8,
    genres: ['Animation', 'Romance', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/qg9eN9e5Q7q7p4Y0vY1v5X0V0.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/5F5M5H5Y5V5K5P5L5N5Q5R5S5.jpg',
    synopsis:
        'A teenage student and a mysterious woman develop an unexpected relationship during rainy mornings in Tokyo.',

    trailerUrl:
        'https://www.youtube.com/watch?v=FMabhvDoolc',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm12-c1',
        name: 'Miyu Irino',
        role: 'Takao Akizuki',
        avatarUrl: 'https://i.pravatar.cc/300?img=59',
      ),
      CastMember(
        id: 'm12-c2',
        name: 'Kana Hanazawa',
        role: 'Yukari Yukino',
        avatarUrl: 'https://i.pravatar.cc/300?img=40',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm13',
    title: '5 Centimeters per Second',
    year: 2007,
    durationMinutes: 63,
    rating: 7.6,
    genres: ['Animation', 'Romance', 'Drama'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/nlZ4r4m1W7xY5V6K9Q2N8M7P.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/7M5Y7V5K9P2N8M7Q4R3T6W8.jpg',
    synopsis:
        'Three interconnected stories explore love, distance and the passage of time between two people who once shared a deep bond.',

    trailerUrl:
        'https://www.youtube.com/watch?v=wdM7athAem0',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm13-c1',
        name: 'Kenji Mizuhashi',
        role: 'Takaki Tono',
        avatarUrl: 'https://i.pravatar.cc/300?img=60',
      ),
      CastMember(
        id: 'm13-c2',
        name: 'Yoshimi Kondou',
        role: 'Akari Shinohara',
        avatarUrl: 'https://i.pravatar.cc/300?img=39',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),

  Movie(
    id: 'm14',
    title: 'Children Who Chase Lost Voices',
    year: 2011,
    durationMinutes: 116,
    rating: 7.2,
    genres: ['Animation', 'Adventure', 'Fantasy'],
    posterUrl:
        'https://image.tmdb.org/t/p/w500/9f0v7V5P8M3N2K4L6Q1R.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/8M4N6P2Q7R5T1V9Y3W.jpg',
    synopsis:
        'A young girl enters a mysterious underground world filled with ancient legends, strange creatures and forgotten civilizations.',

    trailerUrl:
        'https://www.youtube.com/watch?v=7QYf5y4m7cA',

    director: 'Makoto Shinkai',
    writer: 'Makoto Shinkai',

    cast: [
      CastMember(
        id: 'm14-c1',
        name: 'Hisako Kanemoto',
        role: 'Asuna Watase',
        avatarUrl: 'https://i.pravatar.cc/300?img=38',
      ),
      CastMember(
        id: 'm14-c2',
        name: 'Miyu Irino',
        role: 'Shun',
        avatarUrl: 'https://i.pravatar.cc/300?img=61',
      ),
    ],

    popularThisWeek: true,
    recommended: true,
    reviews: [],
  ),
];