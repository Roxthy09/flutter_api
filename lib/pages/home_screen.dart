import 'package:flutter/material.dart';
import 'package:xii_rpl_3/service/auth_service.dart';
import 'package:xii_rpl_3/pages/auth/login_screen.dart';
import 'package:xii_rpl_3/pages/jadwal_sholat/jadwal_screen.dart';
import 'package:xii_rpl_3/model/album_model.dart';
import 'package:xii_rpl_3/service/album_service.dart';

class HomeScreen extends StatelessWidget {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Home"),
          actions: [
            IconButton(
              icon: Icon(Icons.logout),
              onPressed: () async {
                await _authService.logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
            )
          ],
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.library_music), text: 'Album'),
              Tab(icon: Icon(Icons.access_time), text: 'Jadwal Sholat'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            AlbumWidget(),
            JadwalScreen(),
          ],
        ),
      ),
    );
  }
}

class AlbumWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<AlbumModel>>(
      future: AlbumServices.fetchAlbum(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting)
          return Center(child: CircularProgressIndicator());
        if (snapshot.hasError)
          return Center(child: Text('Error: ${snapshot.error}'));

        final albums = snapshot.data ?? [];

        return ListView.builder(
          padding: EdgeInsets.all(12),
          itemCount: albums.length,
          itemBuilder: (context, index) {
            final album = albums[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              elevation: 3,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Text('${album.id}'),
                ),
                title: Text(
                  album.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text('User ID: ${album.userId}'),
              ),
            );
          },
        );
      },
    );
  }
}
