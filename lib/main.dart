import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz UI Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Quiz UI Flutter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Nomor Kelompok:  25',
            ),
            const Text(
              'Mhs 1:  [2207045, MUHAMMAD ALFI fAIZ]',
            ),
            const Text(
              'Mhs 2:  [2206131,DEFRIZAL YAHDIYAN RISYAD]',
            ),
            Container(
              margin: const EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return soalNo1();
                  }));
                },
                child: const Text('   Jawaban No 1   '),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return soalNo2();
                  }));
                },
                child: const Text('   Jawaban No 2   '),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _umurController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  String? _gender; // Menggunakan tipe data nullable untuk gender
  DateTime? _selectedDate;

  @override
  void dispose() {
    _namaController.dispose();
    _umurController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  //jaawaban no 1
  Widget soalNo1() {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: CustomPaint(
                size: Size(MediaQuery.of(context).size.width, 280),
                painter: CustomBackgroundPainter(),
              ),
            ),
            Positioned(
              top: AppBar().preferredSize.height +
                  16, // Atas dari AppBar ditambah margin 16
              left: 48, // Margin kiri disesuaikan dengan margin container
              right: 48, // Margin kanan disesuaikan dengan margin container
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment
                    .start, // Menjadikan alignment vertical menjadi start
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Budi Martami',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(
                          height:
                              4), // Menambah jarak vertikal antara text dan CircleAvatar
                    ],
                  ),
                  CircleAvatar(
                    backgroundImage:
                        NetworkImage('https://picsum.photos/id/490/300/200'),
                    radius: 25,
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.only(
                  top: AppBar().preferredSize.height + 72,
                  left: 48,
                  right: 48,
                ), // Atas dari judul dan avatar ditambah dengan margin 72, margin kiri dan kanan container
                padding: EdgeInsets.all(24), // Add padding here
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ubah Profile',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 20),
                    _buildInputField('Nama Depan', _namaController),
                    _buildInputField('Nama Belakang', _umurController),
                    SizedBox(height: 20),
                    _buildGenderAndDateRow(),
                    SizedBox(height: 24),
                    _buildInputField('Alamat', _alamatController),
                    SizedBox(height: 128),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {});
                        },
                        child: const Text(
                          'Simpan',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF5CD46),
                          textStyle: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 80, vertical: 24),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          side: BorderSide(color: Colors.blue),
                        ),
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
  }

  Widget _buildInputField(String labelText, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(labelText),
          TextField(
            controller: controller,
          ),
        ],
      ),
    );
  }

  Widget _buildGenderAndDateRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      child: Text(
                        'Pilih Gender',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonFormField<String>(
                        value: _gender,
                        onChanged: (String? newValue) {
                          setState(() {
                            _gender = newValue!;
                          });
                        },
                        items: <String>['Perempuan', 'Laki-Laki']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      child: Text(
                        'Tanggal Lahir',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius:
                            BorderRadius.circular(0), // Changed from 8 to 0
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: TextField(
                              controller: TextEditingController(
                                  // text: _birthdate ?? '',
                                  ),
                              onChanged: (value) {
                                setState(() {
                                  // _birthdate = value;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'DD/MM/YYYY',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Icon(Icons.calendar_today),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = Color(0xFFF5CD46);
    Path path = Path()
      ..lineTo(0, size.height - 96)
      ..quadraticBezierTo(0, size.height, 96, size.height)
      ..lineTo(size.width - 96, size.height)
      ..quadraticBezierTo(size.width, size.height, size.width,
          size.height - 96) // Rounded corner kanan bawah
      ..lineTo(size.width, 0) // Garis vertikal ke atas
      ..close(); // Menutup path

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

//jaawaban no 2
Widget soalNo2() {
  return Scaffold(
    appBar: PreferredSize(
      preferredSize:
          Size.fromHeight(170), // Tentukan tinggi Appbar sesuai kebutuhan
      child: AppBar(
        backgroundColor: Colors.transparent, // Buat Appbar transparan
        elevation: 0, // Hapus bayangan
        flexibleSpace: Stack(
          children: [
            // Gambar
            Image.network(
              'https://picsum.photos/id/490/300/200',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            // Kotak pencarian
            Positioned(
              top: 10,
              left: 50,
              child: Container(
                width: 200,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Search',
                    prefixIcon: Icon(Icons.search),
                    // contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
            ),
            // Ikon pertama
            Positioned(
              top: 10,
              right: 70,
              child: Icon(Icons.shopping_cart, color: Colors.white),
            ),
            // Ikon kedua
            Positioned(
              top: 10,
              right: 40,
              child: Icon(Icons.notifications, color: Colors.white),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Icon(Icons.message, color: Colors.white),
            ),
          ],
        ),
      ),
    ),
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container kosong untuk memberikan jarak antara AppBar dan konten utama
        SizedBox(height: 20),
        Container(
          padding: EdgeInsets.all(10),
          child: Text(
            'Halo, Budi!',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),

        Center(
          child: Container(
            width: 274,
            height: 70,
            padding: const EdgeInsets.only(
              top: 10,
              left: 24,
              right: 24,
              bottom: 10.50,
            ),
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              color: Color(0xFFEBE6EB),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: Color(0xFF1A1A1A)),
                borderRadius: BorderRadius.circular(4),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x3F000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                  spreadRadius: 0,
                )
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: double.infinity,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 0.50, vertical: 2.50),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Icon(
                          Icons.credit_card,
                          size: 14,
                          color: Color.fromARGB(255, 111, 83, 83),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Store\nCredit\nRp.0',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromARGB(255, 111, 83, 83),
                          fontSize: 8,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                      const SizedBox(width: 12),
                      VerticalDivider(
                          color: Color.fromARGB(255, 0, 0, 0),
                          width: 1,
                          thickness: 1),
                      const SizedBox(width: 12),
                      Container(
                        width: 14,
                        height: 14,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Icon(
                          Icons.loyalty,
                          size: 14,
                          color: Color.fromARGB(255, 111, 83, 83),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Reward\nPoint\n100 Point',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromARGB(255, 111, 83, 83),
                          fontSize: 8,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                      const SizedBox(width: 12),
                      VerticalDivider(
                          color: Color.fromARGB(255, 0, 0, 0),
                          width: 1,
                          thickness: 1),
                      const SizedBox(width: 12),
                      Container(
                        width: 14,
                        height: 14,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 1.33, vertical: 3.33),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Icon(
                          Icons.confirmation_number,
                          size: 14,
                          color: Color.fromARGB(255, 111, 83, 83),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Kupon\nSaya\n11 Kupon',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromARGB(255, 111, 83, 83),
                          fontSize: 8,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Center(
          child: Container(
            width: 300,
            height: 60,
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 30,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.storefront,
                                size: 28, color: Colors.black),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                        width: 10,
                      ),
                      Text(
                        'Official Store',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: 0.96),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.local_fire_department,
                                size: 28,
                                color: const Color.fromARGB(255, 255, 0, 0)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Hot Deal',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 30,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.checkroom,
                                size: 28, color: Colors.black),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                        width: 10,
                      ),
                      Text(
                        'Fashion',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: 0.96),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.face_retouching_natural,
                                size: 28, color: Color.fromARGB(255, 0, 0, 0)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kosmetik',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(
              top: 20,
              left: 24,
              right: 24,
              bottom: 15,
            ),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                width: 400,
                height: 00,
                child: Image.network(
                  items[index]["label"]!,
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
        ),
      ],
    ),
    bottomNavigationBar: Stack(
      children: [
        BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color.fromARGB(255, 213, 204, 204),
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          selectedLabelStyle: TextStyle(fontSize: 12),
          unselectedLabelStyle: TextStyle(fontSize: 12),
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Container(
                width: 60, // Atur lebar sesuai dengan kebutuhan Anda
                height: 25, // Atur tinggi sesuai dengan kebutuhan Anda
                decoration: BoxDecoration(
                  color: Color.fromARGB(
                      255, 255, 229, 33), // Warna latar belakang ikon Home
                  borderRadius: BorderRadius.only(
                    topRight:
                        Radius.circular(20), // Melengkungkan sudut kanan atas
                    topLeft:
                        Radius.circular(20), // Melengkungkan sudut kiri atas
                    bottomRight:
                        Radius.circular(20), // Melengkungkan sudut kanan atas
                    bottomLeft:
                        Radius.circular(20), // Melengkungkan sudut kiri atas
                  ),
                ),
                child: Icon(Icons.home),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: 'Kategori',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.qr_code),
              label: 'Scan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_basket),
              label: 'List Belanja',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle),
              label: 'Akun',
            ),
          ],
        ),
      ],
    ),
  );
}

final List<Map<String, String>> items = [
  {
    "label": "https://source.unsplash.com/random/5",
  },
  {
    "label": "https://source.unsplash.com/random/4",
  },
  {
    "label": "https://source.unsplash.com/random/3",
  },
  {
    "label": "https://source.unsplash.com/random/2",
  },
  {
    "label": "https://source.unsplash.com/random/1",
  },
];
