import 'package:flutter/material.dart';

void main() => runApp(const PocketPlayerApp());

class PocketPlayerApp extends StatelessWidget {
  const PocketPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFB9A4FF);
    return MaterialApp(
      title: 'Pocket Player',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
          surface: const Color(0xFF111116),
        ),
        scaffoldBackgroundColor: const Color(0xFF111116),
        cardTheme: CardThemeData(
          color: const Color(0xFF1B1A22),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const LibraryScreen(),
    );
  }
}

class Track {
  const Track({
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    required this.color,
  });

  final String title;
  final String artist;
  final String album;
  final String duration;
  final Color color;
}

const sampleTracks = <Track>[
  Track(title: 'Midnight City', artist: 'M83', album: 'Hurry Up, We’re Dreaming', duration: '4:03', color: Color(0xFF6B5CA5)),
  Track(title: 'Intro', artist: 'The xx', album: 'xx', duration: '2:07', color: Color(0xFF426C78)),
  Track(title: 'A Walk', artist: 'Tycho', album: 'Dive', duration: '5:16', color: Color(0xFF9B725C)),
  Track(title: 'Open Eye Signal', artist: 'Jon Hopkins', album: 'Immunity', duration: '7:48', color: Color(0xFF536B55)),
  Track(title: 'Weightless', artist: '低音', album: 'Ambient Works', duration: '6:32', color: Color(0xFF765D7C)),
];

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _destination = 0;
  int _trackIndex = 0;
  bool _playing = false;

  void _selectTrack(int index) {
    setState(() {
      _trackIndex = index;
      _playing = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 760;
    final track = sampleTracks[_trackIndex];
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (wide)
              NavigationRail(
                selectedIndex: _destination,
                onDestinationSelected: (value) => setState(() => _destination = value),
                labelType: NavigationRailLabelType.all,
                backgroundColor: const Color(0xFF15141B),
                destinations: const [
                  NavigationRailDestination(icon: Icon(Icons.library_music_outlined), selectedIcon: Icon(Icons.library_music), label: Text('Library')),
                  NavigationRailDestination(icon: Icon(Icons.queue_music_outlined), selectedIcon: Icon(Icons.queue_music), label: Text('Playlists')),
                  NavigationRailDestination(icon: Icon(Icons.folder_open_outlined), selectedIcon: Icon(Icons.folder_open), label: Text('Folders')),
                  NavigationRailDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: Text('Settings')),
                ],
              ),
            Expanded(
              child: Column(
                children: [
                  Expanded(child: _destination == 0 ? _library(context) : _placeholder(context)),
                  _MiniPlayer(
                    track: track,
                    playing: _playing,
                    onTap: () => _openPlayer(context),
                    onToggle: () => setState(() => _playing = !_playing),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _destination,
              onDestinationSelected: (value) => setState(() => _destination = value),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.library_music_outlined), selectedIcon: Icon(Icons.library_music), label: 'Library'),
                NavigationDestination(icon: Icon(Icons.queue_music_outlined), selectedIcon: Icon(Icons.queue_music), label: 'Playlists'),
                NavigationDestination(icon: Icon(Icons.folder_open_outlined), selectedIcon: Icon(Icons.folder_open), label: 'Folders'),
                NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
              ],
            ),
    );
  }

  Widget _library(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(color: const Color(0xFF292438), borderRadius: BorderRadius.circular(13)),
                      child: const Icon(Icons.graphic_eq_rounded, color: Color(0xFFB9A4FF)),
                    ),
                    const SizedBox(width: 12),
                    Text('POCKET PLAYER', style: Theme.of(context).textTheme.labelLarge?.copyWith(letterSpacing: 2.2, fontWeight: FontWeight.w800)),
                    const Spacer(),
                    IconButton(tooltip: 'Search', onPressed: () {}, icon: const Icon(Icons.search_rounded)),
                    IconButton(tooltip: 'More options', onPressed: () {}, icon: const Icon(Icons.more_horiz_rounded)),
                  ],
                ),
                const SizedBox(height: 34),
                Text('Your library', style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -1.2)),
                const SizedBox(height: 8),
                Text('Your music, all in one place.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white60)),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    _LibraryFilter(label: 'Songs', selected: true),
                    _LibraryFilter(label: 'Albums'),
                    _LibraryFilter(label: 'Artists'),
                    _LibraryFilter(label: 'Recently added'),
                  ],
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Text('Recently played', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                    const Spacer(),
                    TextButton(onPressed: () {}, child: const Text('See all')),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
          sliver: SliverList.separated(
            itemCount: sampleTracks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) => _TrackTile(
              track: sampleTracks[index],
              selected: index == _trackIndex,
              onTap: () => _selectTrack(index),
            ),
          ),
        ),
      ],
    );
  }

  Widget _placeholder(BuildContext context) {
    const labels = ['Playlists', 'Folders', 'Settings'];
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.hourglass_empty_rounded, size: 42),
          const SizedBox(height: 14),
          Text(labels[_destination - 1], style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          const Text('This section will be added in a later build.', style: TextStyle(color: Colors.white60)),
        ],
      ),
    );
  }

  void _openPlayer(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1921),
      builder: (sheetContext) => _NowPlayingSheet(
        track: sampleTracks[_trackIndex],
        playing: _playing,
        onToggle: () => setState(() => _playing = !_playing),
      ),
    );
  }
}

class _LibraryFilter extends StatelessWidget {
  const _LibraryFilter({required this.label, this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {},
        showCheckmark: false,
        side: BorderSide.none,
        backgroundColor: const Color(0xFF22212A),
        selectedColor: const Color(0xFF39314F),
        labelStyle: TextStyle(color: selected ? const Color(0xFFD3C6FF) : Colors.white70, fontWeight: FontWeight.w600),
      );
}

class _TrackTile extends StatelessWidget {
  const _TrackTile({required this.track, required this.selected, required this.onTap});
  final Track track;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        leading: _Artwork(color: track.color, size: 52),
        title: Text(track.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, color: selected ? const Color(0xFFD3C6FF) : Colors.white)),
        subtitle: Text('${track.artist}  ·  ${track.album}', maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(track.duration, style: const TextStyle(color: Colors.white54)),
            const SizedBox(width: 8),
            Icon(selected ? Icons.equalizer_rounded : Icons.more_vert_rounded, color: selected ? const Color(0xFFB9A4FF) : Colors.white54),
          ],
        ),
      );
}

class _Artwork extends StatelessWidget {
  const _Artwork({required this.color, this.size = 56});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color, color.withValues(alpha: 0.45), const Color(0xFF24222C)],
          ),
          borderRadius: BorderRadius.circular(size * 0.22),
        ),
        child: Icon(Icons.album_rounded, size: size * 0.55, color: Colors.white.withValues(alpha: 0.82)),
      );
}

class _MiniPlayer extends StatelessWidget {
  const _MiniPlayer({required this.track, required this.playing, required this.onTap, required this.onToggle});
  final Track track;
  final bool playing;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Material(
        color: const Color(0xFF24212D),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 14, 10),
            child: Row(
              children: [
                _Artwork(color: track.color, size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(track.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(track.artist, style: const TextStyle(color: Colors.white60, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(tooltip: playing ? 'Pause' : 'Play', onPressed: onToggle, icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded)),
                IconButton(tooltip: 'Next track', onPressed: () {}, icon: const Icon(Icons.skip_next_rounded)),
              ],
            ),
          ),
        ),
      );
}

class _NowPlayingSheet extends StatelessWidget {
  const _NowPlayingSheet({required this.track, required this.playing, required this.onToggle});
  final Track track;
  final bool playing;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 24, 28, 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: 28),
              _Artwork(color: track.color, size: 240),
              const SizedBox(height: 28),
              Text(track.title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(track.artist, style: const TextStyle(color: Colors.white60)),
              const SizedBox(height: 28),
              const LinearProgressIndicator(value: 0.28, minHeight: 3),
              const SizedBox(height: 18),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text('1:08', style: TextStyle(color: Colors.white54)), Text('4:03', style: TextStyle(color: Colors.white54))],
              ),
              const SizedBox(height: 14),
              IconButton.filled(onPressed: onToggle, iconSize: 34, icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded)),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
}
