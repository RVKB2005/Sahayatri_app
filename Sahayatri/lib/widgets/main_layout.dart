import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/screens/tourists/bookmarks_page.dart';
import 'package:sahayatri/screens/tourists/chat_page.dart';
import 'package:sahayatri/screens/tourists/home_page.dart';
import 'package:sahayatri/screens/tourists/map_page.dart';
import 'package:sahayatri/screens/tourists/marketplace.dart';
import 'package:sahayatri/screens/tourists/profile_page.dart';
import 'package:sahayatri/screens/tourists/explore_page.dart';
import 'package:sahayatri/screens/tourists/emergency.dart';
import 'package:sahayatri/screens/travel/guidelist.dart';
import 'package:sahayatri/providers/guide_provider.dart';
import 'package:sahayatri/screens/tourists/trip_connections_page.dart';
import 'package:sahayatri/screens/guide/guide_certification_hub.dart';
import 'package:sahayatri/services/voice_service.dart';
import 'package:sahayatri/services/command_handler.dart';
import 'package:sahayatri/widgets/voice_control_fab.dart';
import 'package:sahayatri/i18n/strings.g.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  late CommandHandler _cmd;
  late VoiceService _voice;

  static final List<Widget> _pages = [
    const HomePage(),
    const MapPage(),
    const MarketplacePage(),
    const BookmarksPage(),
    const ChatPage(),
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _registerVoiceCommands();
    });
  }

  void _registerVoiceCommands() {
    _cmd = Provider.of<CommandHandler>(context, listen: false);
    _voice = Provider.of<VoiceService>(context, listen: false);
    _cmd.clear();

    // Navigation commands
    _cmd.register(r'(go to |open |show )?home', (args) async {
      await _voice.speak("Going to home");
      setState(() => _selectedIndex = 0);
    }, description: "Go to home");

    _cmd.register(r'(go to |open |show )?map', (args) async {
      await _voice.speak("Opening map");
      setState(() => _selectedIndex = 1);
    }, description: "Open map");

    _cmd.register(r'(go to |open |show )?(marketplace|market|shop)', (args) async {
      await _voice.speak("Opening marketplace");
      setState(() => _selectedIndex = 2);
    }, description: "Open marketplace");

    _cmd.register(r'(go to |open |show )?(bookmarks|saved|favorites)', (args) async {
      await _voice.speak("Opening bookmarks");
      setState(() => _selectedIndex = 3);
    }, description: "Open bookmarks");

    _cmd.register(r'(go to |open |show )?chat', (args) async {
      await _voice.speak("Opening chat");
      setState(() => _selectedIndex = 4);
    }, description: "Open chat");

    _cmd.register(r'(go to |open |show )?profile', (args) async {
      await _voice.speak("Opening profile");
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
    }, description: "Open profile");

    _cmd.register(r'(go to |open |show )?(guides|guide list)', (args) async {
      await _voice.speak("Opening guides");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => GuideProvider(),
            child: const GuideListScreen(),
          ),
        ),
      );
    }, description: "Open guides");

    _cmd.register(r'(go to |open |show )?explore', (args) async {
      await _voice.speak("Opening explore");
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ExplorePage()));
    }, description: "Open explore");

    _cmd.register(r'emergency|help|sos', (args) async {
      await _voice.speak("Opening emergency services");
      Navigator.push(context, MaterialPageRoute(builder: (_) => EmergencyPage()));
    }, description: "Emergency help");

    _cmd.register(r'(go to |open |show )?(trip connections|group trips|trips)', (args) async {
      await _voice.speak("Opening trip connections");
      Navigator.push(context, MaterialPageRoute(builder: (_) => const TripConnectionsPage()));
    }, description: "Open trip connections");

    _cmd.register(r'(go to |open |show )?(guide certification|become guide|certification)', (args) async {
      await _voice.speak("Opening guide certification");
      Navigator.push(context, MaterialPageRoute(builder: (_) => const GuideCertificationHub()));
    }, description: "Open guide certification");

    _cmd.register(r'(go )?back', (args) async {
      if (Navigator.of(context).canPop()) {
        await _voice.speak("Going back");
        Navigator.of(context).pop();
      } else if (_selectedIndex != 0) {
        await _voice.speak("Going to home");
        setState(() => _selectedIndex = 0);
      }
    }, description: "Go back");

    _cmd.register(r'(what can you do|help|commands)', (args) async {
      final commands = _cmd.getAvailableCommands();
      await _voice.speak("You can say: ${commands.take(5).join(', ')}");
    }, description: "List commands");
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          if (_selectedIndex != 0) {
            setState(() {
              _selectedIndex = 0;
            });
          } else {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(context.t.dialogs.exit_app),
                content: Text(context.t.dialogs.exit_confirm),
                actions: [
                  TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(context.t.common.no)),
                  TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(context.t.common.yes)),
                ],
              ),
            ).then((shouldExit) {
              if (shouldExit == true) {
                SystemNavigator.pop();
              }
            });
          }
        }
      },
      child: Scaffold(
        body: _pages[_selectedIndex],
        floatingActionButton: VoiceControlFab(
          commandHandler: Provider.of<CommandHandler>(context, listen: false),
        ),
        bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.purple,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: context.t.common.bottom_nav.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.map_outlined),
            activeIcon: const Icon(Icons.map),
            label: context.t.common.bottom_nav.map,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.store_outlined),
            activeIcon: const Icon(Icons.store),
            label: context.t.common.bottom_nav.marketplace,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bookmark_border),
            activeIcon: const Icon(Icons.bookmark),
            label: context.t.bookmarks.title,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            activeIcon: const Icon(Icons.chat),
            label: context.t.common.bottom_nav.chat,
          ),
        ],
      ),
      ),
    );
  }
}
