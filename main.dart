import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

// ID IKLAN UJI dari Google. Ganti dengan ID Anda hanya saat rilis.
const bannerId = 'ca-app-pub-3940256099942544/6300978111';
const interstitialId = 'ca-app-pub-3940256099942544/1033173712';
const red = Color(0xFFFF2348);
const card = Color(0xFF16161D);
final logo = base64Decode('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');

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(MaterialApp(
    title: 'Vitok',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
      colorScheme: const ColorScheme.dark(primary: red, surface: card),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.black,
        indicatorColor: Color(0x33FF2348),
        height: 68,
      ),
    ),
    home: const Home(),
  ));
}

class Post {
  Post(this.file);
  final File file;
  bool liked = false;
  bool saved = false;
  int views = 0;
  final comments = <String>[];
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final posts = <Post>[];
  final pages = PageController();
  int tab = 0, page = 0, swipes = 0;
  BannerAd? banner;
  bool bannerReady = false;
  InterstitialAd? interstitial;

  @override
  void initState() {
    super.initState();
    banner = BannerAd(
      adUnitId: bannerId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => bannerReady = true),
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    )..load();
    loadInterstitial();
  }

  void loadInterstitial() => InterstitialAd.load(
        adUnitId: interstitialId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) => interstitial = ad,
          onAdFailedToLoad: (_) => interstitial = null,
        ),
      );

  void onPage(int i) {
    setState(() {
      page = i;
      if (i < posts.length) posts[i].views++;
    });
    final ad = interstitial;
    if (++swipes % 4 == 0 && ad != null) {
      interstitial = null;
      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (a) {
          a.dispose();
          loadInterstitial();
        },
        onAdFailedToShowFullScreenContent: (a, _) {
          a.dispose();
          loadInterstitial();
        },
      );
      ad.show();
    }
  }

  Future<void> addVideo() async {
    final x = await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (x == null) return;
    setState(() {
      posts.insert(0, Post(File(x.path)));
      tab = 0;
      page = 0;
    });
    if (pages.hasClients) pages.jumpToPage(0);
  }

  void comment(Post p) {
    if (!komentarAktif) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Komentar dimatikan')));
      return;
    }
    final input = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (c) => StatefulBuilder(
        builder: (c, refresh) => Padding(
          padding: EdgeInsets.fromLTRB(
              16, 16, 16, MediaQuery.of(c).viewInsets.bottom + 16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(
              height: 200,
              child: ListView(
                  children: [for (final t in p.comments) Text(t)]),
            ),
            TextField(
              controller: input,
              decoration: const InputDecoration(hintText: 'Tulis komentar'),
              onSubmitted: (t) {
                if (t.trim().isEmpty) return;
                refresh(() => p.comments.add(t.trim()));
                setState(() {});
                input.clear();
              },
            ),
          ]),
        ),
      ),
    );
  }

  bool following = false;

  void soon() => ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text('Segera hadir')));

  Widget action(IconData icon, String label, VoidCallback tap,
          [Color color = Colors.white]) =>
      GestureDetector(
        onTap: tap,
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(children: [
            Icon(icon,
                size: 38,
                color: color,
                shadows: const [Shadow(blurRadius: 8)]),
            Text(label,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.bold)),
          ]),
        ),
      );

  Widget topTab(String text, bool value) => GestureDetector(
        onTap: () => setState(() => following = value),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(text,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color:
                        following == value ? Colors.white : Colors.white60)),
            Container(
                margin: const EdgeInsets.only(top: 4),
                width: 28,
                height: 3,
                color: following == value ? red : Colors.transparent),
          ]),
        ),
      );

  Widget videoPages() => posts.isEmpty
      ? Center(
          child: FilledButton.icon(
              onPressed: addVideo,
              icon: const Icon(Icons.add),
              label: const Text('Tambah video pertama')))
      : PageView.builder(
          controller: pages,
          scrollDirection: Axis.vertical,
          onPageChanged: onPage,
          itemCount: posts.length,
          itemBuilder: (_, i) {
            final p = posts[i];
            return Stack(fit: StackFit.expand, children: [
              Video(p.file,
                  active: tab == 0 && !following && i == page,
                  key: ObjectKey(p)),
              Positioned(
                left: 14,
                right: 90,
                bottom: 14,
                child: Text(
                    '@$name\nSemangat selalu 😁💪\n#VITOK #FYP #Viral\n♫ Original Sound - VITOK',
                    style: const TextStyle(
                        height: 1.6, shadows: [Shadow(blurRadius: 6)])),
              ),
              Positioned(
                right: 10,
                bottom: 14,
                child: Column(children: [
                  CircleAvatar(
                      radius: 25, backgroundImage: MemoryImage(logo)),
                  action(
                      Icons.favorite,
                      p.liked ? '1' : '0',
                      () => setState(() => p.liked = !p.liked),
                      p.liked ? red : Colors.white),
                  action(Icons.sms, '${p.comments.length}', () => comment(p)),
                  action(
                      Icons.bookmark,
                      p.saved ? '1' : '0',
                      () => setState(() => p.saved = !p.saved),
                      p.saved ? Colors.amber : Colors.white),
                  action(
                      Icons.reply,
                      'Bagikan',
                      () => SharePlus.instance
                          .share(ShareParams(files: [XFile(p.file.path)]))),
                ]),
              ),
            ]);
          },
        );

  Widget feed() => Stack(children: [
        IndexedStack(index: following ? 1 : 0, children: [
          videoPages(),
          const Center(child: Text('Belum ada akun yang diikuti')),
        ]),
        SafeArea(
          child: Row(children: [
            IconButton(onPressed: () => open('Live Streaming'), icon: const Icon(Icons.live_tv)),
            const Spacer(),
            topTab('Mengikuti', true),
            topTab('Untuk Anda', false),
            const Spacer(),
            IconButton(onPressed: soon, icon: const Icon(Icons.search)),
          ]),
        ),
      ]);

  static const produk = [
    ('Lampu meja', '💡', 45000),
    ('Botol minum', '🥤', 35000),
    ('Tas selempang', '👜', 75000),
    ('Sepatu olahraga', '👟', 120000),
    ('Earphone', '🎧', 55000),
    ('Kaos polos', '👕', 40000),
    ('Jam tangan', '⌚', 90000),
    ('Tripod HP', '📱', 65000),
  ];
  String cari = '';
  final keranjang = <int>[];

  void marketplace(String q) => launchUrl(
        Uri.https('www.tokopedia.com', '/search', {'q': q}),
        mode: LaunchMode.externalApplication,
      );

  void bukaKeranjang() => showModalBottomSheet(
        context: context,
        builder: (c) => StatefulBuilder(builder: (c, refresh) {
          final total = keranjang.fold<int>(0, (n, i) => n + produk[i].$3);
          return ListView(padding: const EdgeInsets.all(12), children: [
            Text('Keranjang • perkiraan ${rupiah(total)}',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            if (keranjang.isEmpty)
              const ListTile(title: Text('Keranjang masih kosong')),
            for (var k = 0; k < keranjang.length; k++)
              ListTile(
                leading: Text(produk[keranjang[k]].$2,
                    style: const TextStyle(fontSize: 28)),
                title: Text(produk[keranjang[k]].$1),
                subtitle: const Text('Ketuk untuk cari di Tokopedia'),
                onTap: () => marketplace(produk[keranjang[k]].$1),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    refresh(() => keranjang.removeAt(k));
                    setState(() {});
                  },
                ),
              ),
          ]);
        }),
      );

  Widget shop() {
    final hasil = [
      for (var i = 0; i < produk.length; i++)
        if (produk[i].$1.toLowerCase().contains(cari.toLowerCase())) i
    ];
    return SafeArea(
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
          child: Row(children: [
            Expanded(
              child: TextField(
                onChanged: (t) => setState(() => cari = t),
                onSubmitted: marketplace,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Cari produk',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            IconButton(
              onPressed: bukaKeranjang,
              icon: Badge(
                isLabelVisible: keranjang.isNotEmpty,
                label: Text('${keranjang.length}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ]),
        ),
        const Text('Produk dan harga contoh', style: TextStyle(fontSize: 11)),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(10),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: .68,
            children: [
              for (final i in hasil)
                Card(
                  color: card,
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => marketplace(produk[i].$1),
                            child: Center(
                                child: Text(produk[i].$2,
                                    style: const TextStyle(fontSize: 64))),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(produk[i].$1, maxLines: 1),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(rupiah(produk[i].$3),
                              style: const TextStyle(
                                  color: red, fontWeight: FontWeight.bold)),
                        ),
                        TextButton.icon(
                          onPressed: () => setState(() => keranjang.add(i)),
                          icon: const Icon(Icons.add_shopping_cart, size: 18),
                          label: const Text('Keranjang'),
                        ),
                      ]),
                ),
            ],
          ),
        ),
      ]),
    );
  }

  String name = 'kamu', bio = 'Tonton • Buat • Bagikan';

  Future<void> editProfile() async {
    final n = TextEditingController(text: name);
    final b = TextEditingController(text: bio);
    await showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Edit profil'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
              controller: n,
              maxLength: 24,
              decoration: const InputDecoration(labelText: 'Nama')),
          TextField(
              controller: b,
              maxLength: 80,
              decoration: const InputDecoration(labelText: 'Bio')),
        ]),
        actions: [
          FilledButton(
            onPressed: () {
              setState(() {
                if (n.text.trim().isNotEmpty) name = n.text.trim();
                bio = b.text.trim();
              });
              Navigator.pop(c);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  int saldo = 0;
  bool vip = false, bonusDiambil = false;
  final riwayat = <String>[];

  String rupiah(int n) =>
      'Rp ${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (m) => '.')}';

  Future<void> rekam() async {
    final x = await ImagePicker().pickVideo(source: ImageSource.camera);
    if (x == null || !mounted) return;
    Navigator.popUntil(context, (r) => r.isFirst);
    setState(() {
      posts.insert(0, Post(File(x.path)));
      tab = 0;
      page = 0;
      following = false;
    });
    if (pages.hasClients) pages.jumpToPage(0);
  }

  void open(String title) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StatefulBuilder(builder: (c, refresh) {
            void ubah(int jumlah, String catatan) {
              if (saldo + jumlah < 0) {
                ScaffoldMessenger.of(c).showSnackBar(
                    const SnackBar(content: Text('Saldo tidak cukup')));
                return;
              }
              refresh(() {
                saldo += jumlah;
                riwayat.insert(0, '$catatan: ${rupiah(jumlah.abs())}');
              });
              setState(() {});
            }

            Widget btn(String text, VoidCallback? tap) => Padding(
                padding: const EdgeInsets.only(top: 10),
                child: FilledButton(onPressed: tap, child: Text(text)));
            Widget info(String a, [String b = '']) => ListTile(
                title: Text(a), subtitle: b.isEmpty ? null : Text(b));
            final money = [
              info('Saldo: ${rupiah(saldo)}',
                  'SIMULASI, bukan uang sungguhan'),
            ];
            final likes = posts.where((p) => p.liked).length;
            final komentar =
                posts.fold<int>(0, (n, p) => n + p.comments.length);

            final List<Widget> isi = switch (title) {
              'Isi Saldo' => [
                  ...money,
                  for (final n in [10000, 50000, 100000])
                    btn('Isi ${rupiah(n)}', () => ubah(n, 'Isi saldo')),
                ],
              'Tarik' => [
                  ...money,
                  for (final n in [10000, 50000])
                    btn('Tarik ${rupiah(n)}', () => ubah(-n, 'Tarik')),
                ],
              'Gift' => [
                  ...money,
                  btn('Kirim 🌹 Rp 1.000', () => ubah(-1000, 'Gift mawar')),
                  btn('Kirim 🎂 Rp 5.000', () => ubah(-5000, 'Gift kue')),
                  btn('Kirim 🚀 Rp 25.000', () => ubah(-25000, 'Gift roket')),
                ],
              'Bonus' => [
                  ...money,
                  btn(
                      bonusDiambil ? 'Bonus sudah diambil' : 'Ambil Rp 500',
                      bonusDiambil
                          ? null
                          : () {
                              bonusDiambil = true;
                              ubah(500, 'Bonus');
                            }),
                ],
              'VIP' => [
                  info(vip ? '👑 Anda anggota VIP' : 'VITOK Premium',
                      'Mode uji coba, tidak ada pembayaran'),
                  btn(vip ? 'Berhenti' : 'Coba VIP', () {
                    refresh(() => vip = !vip);
                    setState(() {});
                  }),
                ],
              'Live Streaming' => [
                  info('Siaran langsung belum tersedia',
                      'Perlu server. Untuk sekarang, rekam video.'),
                  btn('Rekam video', rekam),
                ],
              'Creator Center' => [
                  info('Video: ${posts.length}'),
                  info('Disukai: $likes'),
                  info('Komentar: $komentar'),
                  btn('Rekam video baru', rekam),
                ],
              'Penghasilan Kreator' => [
                  info('Penghasilan iklan',
                      'Angka asli hanya ada di akun AdMob pemilik aplikasi. Iklan saat ini masih iklan uji.'),
                  btn(
                      'Buka AdMob',
                      () => launchUrl(Uri.https('admob.google.com', '/'),
                          mode: LaunchMode.externalApplication)),
                  for (final r in riwayat) info(r, 'Simulasi'),
                ],
              'Pengaturan Akun' => [
                  info(name, bio),
                  btn('Edit profil', () async {
                    await editProfile();
                    refresh(() {});
                  }),
                ],
              'Notifikasi' => [
                  if (!notifAktif) info('Notifikasi dimatikan'),
                  if (notifAktif && riwayat.isEmpty) info('Belum ada notifikasi'),
                  if (notifAktif)
                    for (final r in riwayat) info(r, 'Simulasi'),
                ],
              'Bantuan & Dukungan' => [
                  info('Cara menambah video', 'Tekan tombol + di bawah.'),
                  info('Data hilang?',
                      'Versi ini belum menyimpan data setelah ditutup.'),
                ],
              _ => [
                  Center(child: Image.memory(logo, width: 96)),
                  info('VITOK versi 1.0', 'Tonton • Buat • Bagikan'),
                ],
            };
            return Scaffold(
              appBar: AppBar(title: Text(title)),
              body: ListView(padding: const EdgeInsets.all(16), children: isi),
            );
          }),
        ),
      );

  bool komentarAktif = true, notifAktif = true;
  final mulai = DateTime.now();

  void pengaturan() => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StatefulBuilder(builder: (c, refresh) {
            void ubah(VoidCallback f) {
              refresh(f);
              setState(() {});
            }

            void pesan(String judul, String teks) => showDialog(
                  context: c,
                  builder: (d) => AlertDialog(
                    title: Text(judul),
                    content: Text(teks),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(d),
                          child: const Text('Tutup')),
                    ],
                  ),
                );

            Widget menu(IconData i, String t, VoidCallback f) => ListTile(
                  leading: Icon(i, color: Colors.white54),
                  title: Text(t),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: f,
                );
            Widget saklar(IconData i, String t, bool v, ValueChanged<bool> f) =>
                SwitchListTile(
                  secondary: Icon(i, color: Colors.white54),
                  title: Text(t),
                  value: v,
                  onChanged: (x) => ubah(() => f(x)),
                );
            Widget belum(IconData i, String t) => ListTile(
                  enabled: false,
                  leading: Icon(i),
                  title: Text(t),
                  subtitle: const Text('Perlu akun dan server'),
                );
            Widget judul(String t) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
                  child:
                      Text(t, style: const TextStyle(color: Colors.white54)),
                );

            return Scaffold(
              appBar: AppBar(title: const Text('Pengaturan dan privasi')),
              body: ListView(children: [
                judul('Aktivitas'),
                menu(Icons.video_library, 'Kelola postingan', kelola),
                menu(Icons.live_tv, 'LIVE', () => open('Live Streaming')),
                saklar(Icons.notifications, 'Notifikasi dalam aplikasi',
                    notifAktif, (x) => notifAktif = x),
                menu(Icons.hourglass_bottom, 'Waktu dan kesejahteraan', () {
                  final m = DateTime.now().difference(mulai).inMinutes;
                  pesan('Waktu pemakaian', '$m menit sejak aplikasi dibuka.');
                }),
                judul('Akun'),
                menu(Icons.person, 'Akun', editProfile),
                menu(Icons.shopping_bag, 'Keranjang Anda', bukaKeranjang),
                menu(
                    Icons.reply,
                    'Bagikan profil',
                    () => SharePlus.instance.share(
                        ShareParams(text: 'Ikuti @$name di Vitok!'))),
                belum(Icons.lock, 'Akun privat'),
                belum(Icons.block, 'Akun yang diblokir'),
                judul('Interaksi'),
                saklar(Icons.chat_bubble, 'Komentar', komentarAktif,
                    (x) => komentarAktif = x),
                belum(Icons.send, 'Pesan langsung'),
                judul('Konten & Tampilan'),
                saklar(Icons.volume_off, 'Bisukan video', Video.bisu,
                    (x) => Video.bisu = x),
                judul('Cache & Seluler'),
                menu(Icons.delete, 'Kosongkan daftar video', () {
                  ubah(() {
                    posts.clear();
                    page = 0;
                  });
                  pesan('Selesai', 'File asli di galeri tidak dihapus.');
                }),
                judul('Dukungan & Tentang'),
                menu(Icons.headset_mic, 'Pusat Bantuan',
                    () => open('Bantuan & Dukungan')),
                menu(
                    Icons.privacy_tip,
                    'Pusat Privasi',
                    () => pesan('Privasi',
                        'Video dan profil hanya ada di HP ini. Iklan Google AdMob dapat mengumpulkan data perangkat.')),
                menu(
                    Icons.info,
                    'Ketentuan dan Kebijakan',
                    () => pesan('Ketentuan',
                        'Masih versi uji. Ketentuan resmi harus dibuat sebelum aplikasi dirilis.')),
                judul('Login'),
                belum(Icons.swap_horiz, 'Beralih akun'),
                belum(Icons.logout, 'Keluar'),
                const SizedBox(height: 24),
              ]),
            );
          }),
        ),
      );

  void kelola() => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StatefulBuilder(
            builder: (c, refresh) => Scaffold(
              appBar: AppBar(title: const Text('Kelola postingan')),
              body: ListView(children: [
                if (posts.isEmpty) const ListTile(title: Text('Belum ada video')),
                for (var i = 0; i < posts.length; i++)
                  ListTile(
                    leading: const Icon(Icons.movie),
                    title: Text('Video ${i + 1}'),
                    subtitle: Text(posts[i].file.uri.pathSegments.last),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        refresh(() => posts.removeAt(i));
                        setState(() => page = 0);
                        if (pages.hasClients && posts.isNotEmpty) {
                          pages.jumpToPage(0);
                        }
                      },
                    ),
                  ),
              ]),
            ),
          ),
        ),
      );

  BoxDecoration get box => BoxDecoration(
      color: const Color(0xFF17171B), borderRadius: BorderRadius.circular(16));

  Widget tile(IconData icon, String text, Color color) => Expanded(
        child: GestureDetector(
          onTap: () => open(text),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: box,
            child: Column(children: [
              Icon(icon, color: color, size: 34),
              const SizedBox(height: 8),
              Text(text,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
      );

  Widget row(Widget icon, String text, [VoidCallback? tap]) => ListTile(
        dense: true,
        leading: icon,
        title: Text(text, style: const TextStyle(fontSize: 15)),
        trailing: const Icon(Icons.chevron_right, color: Colors.blueGrey),
        onTap: tap ?? () => open(text),
      );

  Widget group(List<Widget> rows) => Container(
        margin: const EdgeInsets.fromLTRB(4, 12, 4, 0),
        decoration: box,
        child: Material(
            type: MaterialType.transparency, child: Column(children: rows)),
      );

  Widget gradient(Widget child) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
              colors: [Color(0xFF4A12C4), Color(0xFFB0167A), Color(0xFFFF1F2D)]),
        ),
        child: child,
      );

  Widget akun() => SafeArea(
        child: ListView(padding: const EdgeInsets.all(12), children: [
          Row(children: [
            Expanded(
              child: GestureDetector(
                onTap: editProfile,
                child: Row(children: [
                  CircleAvatar(radius: 30, backgroundImage: MemoryImage(logo)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                          const Text('Edit profil >',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.white60)),
                        ]),
                  ),
                ]),
              ),
            ),
            IconButton(
                onPressed: () => open('Notifikasi'), icon: const Icon(Icons.notifications_none)),
            IconButton(
                onPressed: pengaturan, icon: const Icon(Icons.settings_outlined)),
          ]),
          const SizedBox(height: 16),
          gradient(Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Saldo VITOK'),
                    SizedBox(height: 6),
                    Row(children: [
                      Icon(Icons.monetization_on,
                          color: Colors.amber, size: 30),
                      SizedBox(width: 8),
                      Text(rupiah(saldo),
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold)),
                    ]),
                  ]),
            ),
            FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: Colors.black38,
                    foregroundColor: Colors.white),
                onPressed: () => open('Tarik'),
                child: const Text('Tarik')),
          ])),
          const SizedBox(height: 12),
          Row(children: [
            tile(Icons.add_box, 'Isi Saldo', const Color(0xFF7B5CFF)),
            tile(Icons.card_giftcard, 'Gift', red),
            tile(Icons.redeem, 'Bonus', Colors.amber),
            tile(Icons.workspace_premium, 'VIP', Colors.amber),
          ]),
          group([
            row(const Icon(Icons.live_tv, color: red), 'Live Streaming'),
            row(const Icon(Icons.storefront, color: Colors.pinkAccent),
                'Marketplace', () => setState(() => tab = 1)),
            row(const Icon(Icons.bar_chart), 'Creator Center'),
            row(const Icon(Icons.wallet, color: Colors.amber),
                'Penghasilan Kreator'),
          ]),
          group([
            row(const Icon(Icons.settings), 'Pengaturan Akun'),
            row(const Icon(Icons.headset_mic), 'Bantuan & Dukungan'),
            row(CircleAvatar(radius: 12, backgroundImage: MemoryImage(logo)),
                'Tentang VITOK'),
          ]),
          const SizedBox(height: 12),
          gradient(Row(children: [
            const Text('👑', style: TextStyle(fontSize: 54)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('VITOK Premium',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const Text('Nikmati lebih banyak keuntungan!',
                        style: TextStyle(fontSize: 12)),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                          style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFFFCC00),
                              foregroundColor: Colors.black),
                          onPressed: () => open('VIP'),
                          child: const Text('Gabung Sekarang ▶')),
                    ),
                  ]),
            ),
          ])),
        ]),
      );

  bool menuAkun = false;
  int tabProfil = 0;
  File? foto;

  Future<void> pilihFoto() async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (x != null) setState(() => foto = File(x.path));
  }

  Widget angka(int n, String t) => Padding(
        padding: const EdgeInsets.only(right: 28),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$n',
              style:
                  const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          Text(t, style: const TextStyle(color: Colors.black45)),
        ]),
      );

  Widget pil(IconData icon, String text, VoidCallback tap) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(foregroundColor: Colors.black),
          onPressed: tap,
          icon: Icon(icon, size: 18),
          label: Text(text),
        ),
      );

  Widget profile() {
    if (menuAkun) {
      return SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
                onPressed: () => setState(() => menuAkun = false),
                icon: const Icon(Icons.arrow_back)),
          ),
          Expanded(child: akun()),
        ]),
      );
    }
    final daftar = [
      for (var i = 0; i < posts.length; i++)
        if (tabProfil == 0 ||
            (tabProfil == 2 && posts[i].saved) ||
            (tabProfil == 3 && posts[i].liked))
          i
    ];
    const ikon = [
      Icons.grid_on,
      Icons.lock_outline,
      Icons.bookmark_border,
      Icons.favorite_border
    ];
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Theme(
        data: ThemeData(colorScheme: const ColorScheme.light(primary: red)),
        child: Material(
          color: Colors.white,
          child: SafeArea(
            child: ListView(padding: EdgeInsets.zero, children: [
              Row(children: [
                IconButton(
                    onPressed: editProfile,
                    icon: const Icon(Icons.edit_outlined)),
                IconButton(
                    onPressed: () => setState(() => menuAkun = true),
                    icon: const Icon(Icons.monetization_on,
                        color: Colors.amber)),
                const Spacer(),
                IconButton(
                    onPressed: () => open('Notifikasi'),
                    icon: const Icon(Icons.directions_walk)),
                IconButton(
                    onPressed: () => SharePlus.instance.share(
                        ShareParams(text: 'Ikuti @$name di Vitok!')),
                    icon: const Icon(Icons.person_add_alt)),
                IconButton(
                    onPressed: pengaturan, icon: const Icon(Icons.menu)),
              ]),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                pil(
                                    Icons.add,
                                    name == 'kamu' ? 'Tambah nama' : name,
                                    editProfile),
                                Text('@$name',
                                    style: const TextStyle(
                                        color: Colors.black45)),
                                const SizedBox(height: 12),
                                Row(children: [
                                  angka(0, 'Mengikuti'),
                                  angka(0, 'Pengikut'),
                                  angka(posts.where((p) => p.liked).length,
                                      'Suka'),
                                ]),
                              ]),
                        ),
                        GestureDetector(
                          onTap: pilihFoto,
                          child: Stack(children: [
                            CircleAvatar(
                                radius: 46,
                                backgroundImage: foto == null
                                    ? MemoryImage(logo)
                                    : FileImage(foto!) as ImageProvider),
                            const Positioned(
                              right: 0,
                              bottom: 0,
                              child: CircleAvatar(
                                  radius: 13,
                                  backgroundColor: Colors.cyan,
                                  child: Icon(Icons.add,
                                      size: 18, color: Colors.white)),
                            ),
                          ]),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      pil(Icons.add, bio.isEmpty ? 'Tambahkan bio' : bio,
                          editProfile),
                      pil(Icons.shopping_bag, 'Pesanan Anda', bukaKeranjang),
                    ]),
              ),
              Row(children: [
                for (var t = 0; t < 4; t++)
                  Expanded(
                    child: IconButton(
                      onPressed: () => setState(() => tabProfil = t),
                      icon: Icon(ikon[t],
                          color:
                              tabProfil == t ? Colors.black : Colors.black38),
                    ),
                  ),
              ]),
              const Divider(height: 1),
              if (tabProfil == 1)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('Video privat belum tersedia',
                      textAlign: TextAlign.center),
                )
              else
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                  childAspectRatio: .75,
                  children: [
                    for (final i in daftar)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            tab = 0;
                            following = false;
                            page = i;
                          });
                          pages.jumpToPage(i);
                        },
                        child: ColoredBox(
                          color: Colors.black,
                          child: Stack(fit: StackFit.expand, children: [
                            AbsorbPointer(
                                child: Video(posts[i].file,
                                    active: false,
                                    key: ObjectKey(posts[i]))),
                            Positioned(
                              left: 6,
                              bottom: 6,
                              child: Text('▷ ${posts[i].views}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ]),
                        ),
                      ),
                    if (tabProfil == 0)
                      InkWell(
                        onTap: addVideo,
                        child: const ColoredBox(
                            color: Color(0xFFF2F2F2),
                            child: Icon(Icons.add, color: red, size: 40)),
                      ),
                  ],
                ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget navItem(int i, IconData icon, String label) => Expanded(
        child: InkWell(
          onTap: () => setState(() => tab = i),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, color: tab == i ? red : Colors.white),
            Text(label,
                style: TextStyle(
                    fontSize: 11, color: tab == i ? red : Colors.white)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: tab, children: [
        feed(),
        shop(),
        const Center(child: Text('Kotak Masuk\nBelum ada pesan')),
        profile(),
      ]),
      bottomNavigationBar: SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (bannerReady)
            SizedBox(width: 320, height: 50, child: AdWidget(ad: banner!)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(children: [
              navItem(0, Icons.home_filled, 'Beranda'),
              navItem(1, Icons.shopping_bag_outlined, 'Shop'),
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: 50,
                    height: 34,
                    child: IconButton.filled(
                        padding: EdgeInsets.zero,
                        style: IconButton.styleFrom(
                            backgroundColor: red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: addVideo,
                        icon: const Icon(Icons.add)),
                  ),
                ),
              ),
              navItem(2, Icons.chat_bubble_outline, 'Kotak Masuk'),
              navItem(3, Icons.person_outline, 'Profil'),
            ]),
          ),
        ]),
      ),
    );
  }
}

class Video extends StatefulWidget {
  const Video(this.file, {required this.active, super.key});
  static bool bisu = false;
  final File file;
  final bool active;
  @override
  State<Video> createState() => _VideoState();
}

class _VideoState extends State<Video> {
  late final VideoPlayerController c = VideoPlayerController.file(widget.file);

  @override
  void initState() {
    super.initState();
    c.setLooping(true);
    c.initialize().then((_) {
      if (!mounted) return;
      setState(() {});
      sync();
    });
  }

  void sync() {
    c.setVolume(Video.bisu ? 0 : 1);
    widget.active ? c.play() : c.pause();
  }

  @override
  void didUpdateWidget(Video old) {
    super.didUpdateWidget(old);
    c.setVolume(Video.bisu ? 0 : 1);
    if (old.active != widget.active) sync();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => c.value.isInitialized
      ? GestureDetector(
          onTap: () => c.value.isPlaying ? c.pause() : c.play(),
          child: FittedBox(
              fit: c.value.aspectRatio < 1 ? BoxFit.cover : BoxFit.contain,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                  width: c.value.size.width,
                  height: c.value.size.height,
                  child: VideoPlayer(c))),
        )
      : const Center(child: CircularProgressIndicator());
}
