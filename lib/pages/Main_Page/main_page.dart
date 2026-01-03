import 'package:flutter/material.dart';
import 'package:wallpaper_app/screens/login_screen.dart';
import 'package:wallpaper_app/service/pexels_api.dart';

class MainPage extends StatefulWidget {
  final String userName;
  const MainPage({super.key, required this.userName});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with SingleTickerProviderStateMixin {
  List<String> wallpapers = [];
  bool isLoading = true;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    fetchWallpapers();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  void fetchWallpapers() async {
    try {
      List<String> results = await PexelsApi.fetchWallpapers(
        query: "nature",
        perPage: 30,
      );
      setState(() {
        wallpapers = results;
        isLoading = false;
      });

      _controller.forward();
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error fetching wallpapers: $e");
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AnimatedOpacity(
          opacity: isLoading ? 0 : 1,
          duration: const Duration(milliseconds: 800),
          child: Text("Welcome, ${widget.userName}"),
        ),
        centerTitle: true,
        actions: [
          // Guest Login button
          if (widget.userName == "Guest")
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text("Login", style: TextStyle(color: Colors.white)),
            ),

          // Profile icon for registered users
          if (widget.userName != "Guest")
            IconButton(
              icon: const Icon(Icons.account_circle),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Profile"),
                    content: Text("Hello, ${widget.userName}!"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : FadeTransition(
              opacity: _fadeAnimation,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  itemCount: wallpapers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                              milliseconds: 400,
                            ),
                            pageBuilder: (_, __, ___) => WallpaperDetailPage(
                              imageUrl: wallpapers[index],
                            ),
                            transitionsBuilder: (_, animation, __, child) {
                              return ScaleTransition(
                                scale: Tween<double>(begin: 0.9, end: 1.0)
                                    .animate(
                                      CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      ),
                                    ),
                                child: child,
                              );
                            },
                          ),
                        );
                      },
                      child: Hero(
                        tag: wallpapers[index],
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            wallpapers[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}

class WallpaperDetailPage extends StatelessWidget {
  final String imageUrl;
  const WallpaperDetailPage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wallpaper")),
      body: Center(
        child: Hero(
          tag: imageUrl,
          child: Image.network(imageUrl, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
