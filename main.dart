import 'dart:convert';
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
const card = Color(0xFF16161D);
final logo = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAMAAABiM0N1AAABBmlDQ1BJQ0MgUHJvZmlsZQAAeJxjYGCSYAACFgMGhty8kqIgdyeFiMgoBQYkkJhcXMCAGzAyMHy7BiIZGC7r4lGHC3CmpBYnA+kPQFxSBLQcaGQKkC2SDmFXgNhJEHYPiF0UEuQMZC8AsjXSkdhJSOzykoISIPsESH1yQRGIfQfItsnNKU1GuJuBJzUvNBhIRwCxDEMxQxCDO4MTGX7ACxDhmb+IgcHiKwMD8wSEWNJMBobtrQwMErcQYipAP/C3MDBsO1+QWJQIFmIBYqa0NAaGT8sZGHgjGRiELzAwcEVj2oGICxx+VQD71Z0hHwjTGXIYUoEingx5DMkMekCWEYMBgyGDGQCSpUCz8yM2qAAAAGBQTFRF///////+/v///f///P//+///+v//+Pr74+PluKCmbWBnJRskDg4YCQ0XCAwXBwsWBgsWBgoV1AAj0QAizwAhlgQbBQkUBQkTBQgSBAgSAwcRAwYPAgYRAgYPAQYPAQUPkb/VKQAABONJREFUeNrtWO1ymzoU5ErIgNAHIh4UKaZ+/7fsHglswBjb+dm5J9NpmsjLanXOamlR/MvFUPO36R/snU+w7crylEqs6xhHPNRJAEg8MjiVR0B8+xyQKQHP60auqylOR0BlsflAzcr041p562OMl/E64i8f27o8oMRZ3Y4hxFzefbd1EouJQjql9FRKK+VB6ani7FQ0/r5cKdsU+bGiaBQBdShjrQFWW/OnlMqybrU2xlisJ6SJEFGqpAO4dQOKkHR4TgmE5I+aFndYG+VtLSh5EEq/8t4ByT6nVHIiZIdUrtNmsZSVVetN57J+gZDGp5RAKCrjBiwOwXf6KhcrQWnU3RAvqYCk3bODK3FkxjiHtRH0rVX57OcOq1tnXMhAcYCIUEnsURJEyAZ6ZvQAukq+WEcCjnoGuoTBGd9Wez2PHlJGu8QdQM5pPHBD2Jrb3gaLY60LjCDfIQSlMxC0vkqxehpRumo33IEUdYA48TWpkgjh5OMsgZub8T4+tZqfBCRv1KUpeNM3JRd8K0HeGQ6lu0AAtnEGJqO5U0oNUDbnc1OXdytIhMwwrcLO4pZQ8Z/IpON0bnYC6s9fTVVOpFhSyM28Bxvb6uE8+EkQpbAB+ur7c19zkTZAY69vAuDsw57foCkxGhlpBdRjfxUphcaTQU2MYvAutBVnO7ZXSa+nzQ1OXzPQF3E6Q3S4KQipNB1UrrPjg0IzpW89bW4JlCqJDiC4hOkwGt51BgqVfM/4aHS18zEDjSugryR6UUsVgOTIuehR+5cEKM1di1bDVE9APb6y6NhILSMEIKCnc52sz+WJy0B8AuonUtgfL6qmvRoy2ZV/PFAa88HB+u6MviY0ItXgs9gfpDrwvkTJkkrxAahPtHB+kvbXYNn4nFAaJajk4XxuFyiJLiE6lsEdnl9ZNCfWODpd/QDUZ+HP5xqT8gPLF+zgUqfptgRkxgegPncBcHAoh4RIbriJAdCORnlYalaIptVe8pIdxgNOBrcFynzICWCZtaRbsTkklCmRBa6A7nQKaiPc706Wu9OxnBNBB2et/rNhRI1NdDxd9/oVodSUmmLAEmiyElZUUnmggFBVvop1GF35rQA03kaEzrzPfRiJTkor4mWiRIpykImywTy0NPm0K4Vt0ZQ5OCx/CcQ5uYnRUx9RB8oaRti0I4UZAgpH8WnZlJRNZkY0qJWgM6cfdhR63HGg2xjcBJStgyfroLYYEFXIP97K3ScyOB0SUJ9b0A2IchaNOoAT/EO8BYSY2xpFQDXZa5XUsc45WD469QJC/C0gPK8JBIQUTzYdbIqFSL2UCtaB6EUHULpzkgORER1sakiJiDLYgcPuUZIj5rKiiXCwleGWnBCI3ic0B07dyvYPUnC+oab8cZWntwlREKCAp0N01s7ZYwL6fmc6lk0Jg8M4EE684eB14bKTP46bkhOlWzib85e7vvaPPTfBPRAuS0L0usM+AiI3wS0/LHAooV0/Uuj+WnGL3lNoGjAd/EOgKZsMa0LyY0KJUpgTXA6oHQgx/jEQ5xQEzJypMWXv+8cDpZ80rSGd2GCd+mQ61q+ullrJ5zczEGKC/QIInYfRRdCDl8FhjX5x3R9TcmRoNiHRC9Uv/68DbqLae/1OoSl614sqBS9+S0kwzjljLP05/RqnYIQzF2PF//Wv1V9vUYViLKdY1wAAAABJRU5ErkJggg==');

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
          [Color color = Colors.white]) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(children: [
          IconButton.filled(
            style: IconButton.styleFrom(
                backgroundColor: Colors.black45,
                fixedSize: const Size(52, 52)),
            onPressed: tap,
            icon: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ]),
      );

  Widget feed() {
    if (posts.isEmpty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Image.memory(logo, width: 88, height: 88)),
          const SizedBox(height: 20),
          const Text('Mulai cerita Anda',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          FilledButton.icon(
              onPressed: addVideo,
              icon: const Icon(Icons.add),
              label: const Text('Pilih video')),
        ]),
      );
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
          const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black54,
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black87
                  ],
                  stops: [0, .2, .65, 1],
                ),
              ),
            ),
          ),
          const Positioned(
            left: 16,
            bottom: 20,
            child: Text('@kamu',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Positioned(
            right: 8,
            bottom: 24,
            child: Column(children: [
              action(Icons.favorite, p.liked ? '1' : '0',
                  () => setState(() => p.liked = !p.liked),
                  p.liked ? red : Colors.white),
              action(Icons.chat_bubble_rounded, '${p.comments.length}', () => comment(p)),
              action(
                  Icons.reply_rounded,
                  'Bagikan',
                  () => SharePlus.instance
                      .share(ShareParams(files: [XFile(p.file.path)]))),
            ]),
          ),
        ]);
      },
    );
  }

  Widget shop() => SafeArea(
        child: ListView(padding: const EdgeInsets.all(16), children: [
          const Text('Shop',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          for (final item in ['Lampu meja', 'Botol minum', 'Tas selempang'])
            Card(
              color: card,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: const CircleAvatar(
                    backgroundColor: Color(0x33FF2348),
                    child: Icon(Icons.shopping_bag_outlined, color: red)),
                title: Text(item),
                subtitle: const Text('Cari di marketplace'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => launchUrl(
                  Uri.https('www.tokopedia.com', '/search', {'q': item}),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            ),
        ]),
      );

  Widget stat(int n, String label) => Column(children: [
        Text('$n',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white60)),
      ]);

  Widget profile(int likes) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(radius: 48, backgroundImage: MemoryImage(logo)),
          const SizedBox(height: 12),
          const Text('@kamu', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            stat(posts.length, 'Video'),
            stat(likes, 'Disukai'),
          ]),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final likes = posts.where((p) => p.liked).length;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: tab != 0
            ? null
            : Row(mainAxisSize: MainAxisSize.min, children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(logo, width: 30, height: 30)),
                const SizedBox(width: 8),
                const Text('VITOK',
                    style: TextStyle(
                        fontWeight: FontWeight.w800, letterSpacing: 4)),
              ]),
      ),
      body: IndexedStack(index: tab, children: [
        feed(),
        shop(),
        profile(likes),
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
