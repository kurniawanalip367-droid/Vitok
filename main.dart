import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

// ID IKLAN UJI dari Google. Ganti dengan ID Anda hanya saat rilis.
const bannerId = 'ca-app-pub-3940256099942544/6300978111';
const interstitialId = 'ca-app-pub-3940256099942544/1033173712';
const red = Color(0xFFFF2348);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(MaterialApp(
    title: 'Vitok',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.black,
      colorScheme: const ColorScheme.dark(primary: red),
    ),
    home: const Home(),
  ));
}

class Post {
  Post(this.file);
  final File file;
  bool liked = false;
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
    setState(() => page = i);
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

  Widget action(IconData icon, String label, VoidCallback tap,
          [Color? color]) =>
      Column(children: [
        IconButton(
            onPressed: tap, icon: Icon(icon, size: 34, color: color)),
        Text(label),
      ]);

  Widget feed() {
    if (posts.isEmpty) {
      return const Center(child: Text('Tekan + untuk menambah video'));
    }
    return PageView.builder(
      controller: pages,
      scrollDirection: Axis.vertical,
      onPageChanged: onPage,
      itemCount: posts.length,
      itemBuilder: (_, i) {
        final p = posts[i];
        return Stack(fit: StackFit.expand, children: [
          Video(p.file, active: tab == 0 && i == page, key: ObjectKey(p)),
          Positioned(
            right: 8,
            bottom: 24,
            child: Column(children: [
              action(Icons.favorite, p.liked ? '1' : '0',
                  () => setState(() => p.liked = !p.liked),
                  p.liked ? red : null),
              action(Icons.comment, '${p.comments.length}', () => comment(p)),
              action(
                  Icons.share,
                  'Bagikan',
                  () => SharePlus.instance
                      .share(ShareParams(files: [XFile(p.file.path)]))),
            ]),
          ),
        ]);
      },
    );
  }

  Widget shop() => ListView(children: [
        for (final item in ['Lampu meja', 'Botol minum', 'Tas selempang'])
          ListTile(
            leading: const Icon(Icons.shopping_bag, color: red),
            title: Text(item),
            subtitle: const Text('Cari di marketplace'),
            onTap: () => launchUrl(
              Uri.https('www.tokopedia.com', '/search', {'q': item}),
              mode: LaunchMode.externalApplication,
            ),
          ),
      ]);

  @override
  Widget build(BuildContext context) {
    final likes = posts.where((p) => p.liked).length;
    return Scaffold(
      appBar: AppBar(title: const Text('VITOK')),
      body: IndexedStack(index: tab, children: [
        feed(),
        shop(),
        Center(child: Text('Video: ${posts.length}\nDisukai: $likes')),
      ]),
      bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
        if (bannerReady)
          SizedBox(width: 320, height: 50, child: AdWidget(ad: banner!)),
        NavigationBar(
          selectedIndex: tab < 2 ? tab : 3,
          onDestinationSelected: (i) {
            if (i == 2) {
              addVideo();
            } else {
              setState(() => tab = i == 3 ? 2 : i);
            }
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
            NavigationDestination(icon: Icon(Icons.store), label: 'Shop'),
            NavigationDestination(
                icon: Icon(Icons.add_box, color: red), label: 'Buat'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ]),
    );
  }
}

class Video extends StatefulWidget {
  const Video(this.file, {required this.active, super.key});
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

  void sync() => widget.active ? c.play() : c.pause();

  @override
  void didUpdateWidget(Video old) {
    super.didUpdateWidget(old);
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
          child: Center(
              child: AspectRatio(
                  aspectRatio: c.value.aspectRatio, child: VideoPlayer(c))),
        )
      : const Center(child: CircularProgressIndicator());
}
