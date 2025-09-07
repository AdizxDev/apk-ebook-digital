import 'package:flutter/material.dart';

class Book {
  final String imageUrl;
  final String title;
  final String description;

  Book(this.imageUrl, this.title, this.description);
}

class Galeri extends StatefulWidget {
  final List<Book> books;
  final List<Book> savedBooks;
  final Function(Book) onSave;

  const Galeri({
    Key? key,
    required this.books,
    required this.savedBooks,
    required this.onSave,
  }) : super(key: key);

  @override
  _GaleriState createState() => _GaleriState();
}

class _GaleriState extends State<Galeri> {
  late List<Book> filteredBooks;
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredBooks = widget.books;
  }

  void _filterBooks(String searchText) {
    setState(() {
      filteredBooks = widget.books
          .where((book) =>
              book.description.toLowerCase().contains(searchText.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchController,
            onChanged: _filterBooks,
            decoration: InputDecoration(
              labelText: 'Search Books',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filteredBooks.length,
            itemBuilder: (BuildContext context, int index) {
              bool isSaved = widget.savedBooks.contains(filteredBooks[index]);
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BookDetailScreen(book: filteredBooks[index]),
                    ),
                  );
                },
                child: Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.0),
                        child: Image.asset(
                          filteredBooks[index].imageUrl,
                          fit: BoxFit.cover,
                          width: 100.0,
                          height: 100.0,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    filteredBooks[index].title,
                                    style: TextStyle(
                                      fontSize: 18.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                                      color: isSaved ? Colors.yellow : null,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        widget.onSave(filteredBooks[index]);
                                      });
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.0),
                              Text(
                                filteredBooks[index].description,
                                style: TextStyle(
                                  fontSize: 16.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class SavedPage extends StatelessWidget {
  final List<Book> savedBooks;

  const SavedPage({Key? key, required this.savedBooks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: savedBooks.length,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.0),
                child: Image.asset(
                  savedBooks[index].imageUrl,
                  fit: BoxFit.cover,
                  width: 100.0,
                  height: 100.0,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        savedBooks[index].title,
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        savedBooks[index].description,
                        style: TextStyle(
                          fontSize: 16.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({Key? key, required this.book}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Book Detail'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(16.0),
              child: Image.asset(
                book.imageUrl,
                fit: BoxFit.cover,
                width: 300.0,
                height: 150.0,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Detailed Description: ${book.description}',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/default_avatar.jpg'),
            ),
            SizedBox(height: 20),
            Text(
              'python ganaazx',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Jurusan: Ilmu Komputer',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              'Kampus: Universitas Bumigora',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController _adaPengendali;

  List<Book> allBooks = [
    Book(
      'assets/image/buku1.jpg',
      'KISAH PARA SAHABAT',
      'Buku "Kisah Para Sahabat" adalah kumpulan cerita yang mengisahkan kehidupan dan perjuangan sahabat-sahabat Nabi Muhammad SAW. Buku ini bertujuan untuk memberikan gambaran tentang teladan mulia, keberanian, kesetiaan, dan keimanan yang luar biasa dari para sahabat dalam mendampingi Rasulullah SAW menyebarkan ajaran Islam.',
    ),
    Book(
      'assets/image/book2.jpeg',
      'LALA SENANG SEKOLAH',
      '"Lala Senang Sekolah" adalah buku cerita anak yang mengisahkan pengalaman sehari-hari seorang gadis kecil bernama Lala yang sangat antusias dan bersemangat untuk pergi ke sekolah. Buku ini dirancang untuk menginspirasi anak-anak agar menyukai sekolah dan memahami pentingnya pendidikan.',
    ),
    Book(
      'assets/image/book3.jpeg',
      'MALING KUNDANG SI ANAK DURHAKA',
      '"Maling Kundang Si Anak Durhaka" adalah sebuah buku cerita rakyat yang mengisahkan legenda terkenal dari Indonesia tentang seorang anak yang durhaka kepada ibunya. Cerita ini berasal dari daerah Sumatra Barat dan menjadi salah satu cerita rakyat yang paling populer di Indonesia.',
    ),
    Book(
      'assets/image/book4.jpeg',
      'AKU TIDAK TAU BERBOHONG LAGI',
      '"Aku Tidak Tahu Berbohong Lagi" adalah buku cerita anak yang mengajarkan pentingnya kejujuran dan integritas. Buku ini bercerita tentang seorang anak yang belajar memahami akibat dari berbohong dan bagaimana ia akhirnya bertekad untuk selalu berkata jujur.',
    ),
    Book(
      'assets/image/book5.jpeg',
      'CERITA RAKYAT NUSANTARA',
      '"Cerita Rakyat Nusantara" adalah buku yang mengumpulkan berbagai cerita rakyat dari berbagai daerah di Indonesia. Buku ini bertujuan untuk melestarikan warisan budaya dan menyebarkan kisah-kisah yang telah diwariskan secara turun-temurun di Nusantara.',
    ),
  ];

  List<Book> savedBooks = [];

  @override
  void initState() {
    super.initState();
    _adaPengendali = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _adaPengendali.dispose();
    super.dispose();
  }

  void _toggleSaveBook(Book book) {
    setState(() {
      if (savedBooks.contains(book)) {
        savedBooks.remove(book);
      } else {
        savedBooks.add(book);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 94, 238, 46),
          title: Text('Book Library'),
          bottom: TabBar(
            controller: _adaPengendali,
            tabs: [
              Tab(
                icon: Icon(Icons.home),
                text: 'Home',
              ),
              Tab(
                icon: Icon(Icons.bookmark),
                text: 'Saved',
              ),
              Tab(
                icon: Icon(Icons.person),
                text: 'Profil',
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _adaPengendali,
          children: [
            Galeri(books: allBooks, savedBooks: savedBooks, onSave: _toggleSaveBook),
            SavedPage(savedBooks: savedBooks),
            ProfilPage(),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(Home());
}
