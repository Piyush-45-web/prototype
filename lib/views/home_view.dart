import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final deptController = TextEditingController();

  void handleLogin() {
    String username = usernameController.text.trim();
    String email = emailController.text.trim();
    String dept = deptController.text.trim();

    if (username == "admin" &&
        email == "admin@example.com" &&
        dept == "BCA") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
      );

    } 
    if (username == "user" &&
        email == "user@example.com" &&
        dept == "BCA") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const UserHomeScreen()),
      );}
    else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Credentials")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( //  Scaffold
      body: SingleChildScrollView( // 
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children:[
              
              Container(
                width:double.infinity,
                height:double.infinity,
                color: const Color.fromARGB(255, 255, 255, 255),
              ),

              Container(
                width:410,
                height:450,
                decoration: BoxDecoration(
                  color:const Color.fromARGB(255, 6, 6, 255),
                  borderRadius: BorderRadius.circular(60)
                ),
              ),

              Positioned(
                top:170,
                left:35,
                child:Container(
                  width:330,
                  height:560,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color:Colors.black.withOpacity(0.5),
                        blurRadius: 10
                      )
                    ],
                  ),
                  child:Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[

                      const SizedBox(height:15),

                      const Text("Username",
                      style:TextStyle(fontSize:16,fontWeight:FontWeight.bold)),
                      const SizedBox(height:10),

                      TextField(
                        controller: usernameController,
                        decoration: InputDecoration(
                          labelText:"Enter Username",
                          border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),

                      const SizedBox(height:20),

                      const Text("Enter College mail",
                      style:TextStyle(fontSize:16,fontWeight:FontWeight.bold)),
                      const SizedBox(height:15),

                      TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText:"Enter Email",
                          border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),

                      const SizedBox(height:20),

                      const Text("Select Department",
                      style:TextStyle(fontSize:16,fontWeight:FontWeight.bold)),
                      const SizedBox(height:15),

                      TextField(
                        controller: deptController,
                        decoration: InputDecoration(
                          labelText:"Enter your Department",
                          border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),

                      const SizedBox(height:30),

                      SizedBox(
                        width:300,
                        height:50,
                        child:ElevatedButton(
                          onPressed: handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:const Color.fromARGB(255, 37, 43, 233)
                          ),
                          child:const Text("LOG IN",
                          style:TextStyle(fontSize: 18,color:Colors.white)),
                        ),
                      ),

                      const SizedBox(height:10),

                      Row(
                        children:[
                          const Expanded(child: Divider(thickness:1,color:Colors.grey)),
                          Padding(
                            padding:const EdgeInsets.symmetric(horizontal:10),
                            child: Text("OR",
                            style:TextStyle(color:Colors.grey[600],fontSize:20)),
                          ),
                          const Expanded(child: Divider(thickness:1,color:Colors.grey)),
                        ],
                      ),

                      const SizedBox(height:10),

                      SizedBox(
                        width:300,
                        height:50,
                        child:ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:const Color.fromARGB(255, 255, 189, 9)
                          ),
                          child:const Text("SIGN UP",
                          style:TextStyle(fontSize: 18,color:Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top:770,
                left:40,
                child:SizedBox(
                  width:320,
                  height:50,
                  child:ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor:Colors.white
                    ),
                    child:Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children:[
                        Image.asset('assets/images/google.png',height:35),
                        const SizedBox(width:5),
                        const Text("CONTINUE WITH GOOGLE",
                        style:TextStyle(fontSize: 18,color:Colors.black))
                      ]
                    ),
                  ),
                ),
              ),

              Positioned(
                top:10,
                left:20,
                child:Image.asset(
                  'assets/images/inbuzz.png',
                  height:190,
                  width:350,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ADMIN panel CODE 
class EventItem {
  final String title;
  final String organizer;
  final String date;
  final String time;

  EventItem({
    required this.title,
    required this.organizer,
    required this.date,
    required this.time,
  });
}

// ── Dummy Data ───────────────────────────────────────────────
final List<EventItem> upcomingEvents = [
  EventItem(
    title: 'AI Workshop',
    organizer: 'by School of Computer Sciences and Application',
    date: '27 March',
    time: '10:20am',
  ),
  EventItem(
    title: 'Mehfil-e-Ghazal 2.0',
    organizer: 'by The Literacy Club',
    date: '27 March',
    time: '11:30am',
  ),
  EventItem(
    title: 'Health Ageing',
    organizer: 'by The Health Club',
    date: '27 March',
    time: '1:40am',
  ),
];

// ── Colors ───────────────────────────────────────────────────
const kNavy = Color(0xFF2D3A8C);
const kBg = Color(0xFFF5F6FA);
const kCardBg = Color(0xFFEEF0F8);
const kTextDark = Color(0xFF1A1A2E);
const kTextGrey = Color(0xFF888AAA);

// ── Main Screen ──────────────────────────────────────────────
class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _navIndex = 0;
  final List<EventItem> _events = List.from(upcomingEvents);

  void _showAddEventDialog() {
    final titleCtrl = TextEditingController();
    final orgCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    final timeCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add Event',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field('Event Title', titleCtrl),
              _field('Organizer', orgCtrl),
              _field('Date (e.g. 27 March)', dateCtrl),
              _field('Time (e.g. 10:20am)', timeCtrl),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kNavy,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                setState(() {
                  _events.add(EventItem(
                    title: titleCtrl.text,
                    organizer: 'by ${orgCtrl.text}',
                    date: dateCtrl.text,
                    time: timeCtrl.text,
                  ));
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(int index) {
    final e = _events[index];
    final titleCtrl = TextEditingController(text: e.title);
    final orgCtrl = TextEditingController(text: e.organizer.replaceFirst('by ', ''));
    final dateCtrl = TextEditingController(text: e.date);
    final timeCtrl = TextEditingController(text: e.time);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Edit Event',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field('Event Title', titleCtrl),
              _field('Organizer', orgCtrl),
              _field('Date', dateCtrl),
              _field('Time', timeCtrl),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kNavy,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              setState(() {
                _events[index] = EventItem(
                  title: titleCtrl.text,
                  organizer: 'by ${orgCtrl.text}',
                  date: dateCtrl.text,
                  time: timeCtrl.text,
                );
              });
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top Bar ─────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Admin',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: kTextDark,
                    ),
                  ),
                  const Icon(Icons.person_outline_rounded,
                      size: 30, color: kTextDark),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // ── Stats Card ───────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 18),
                decoration: BoxDecoration(
                  color: kNavy,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    _statRow('Total Events', '${_events.length + 13}'),
                    const SizedBox(height: 12),
                    _statRow('Total Participants', '310'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // ── Events / Add + Row ────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Events',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: kTextDark,
                      ),
                    ),
                    GestureDetector(
                      onTap: _showAddEventDialog,
                      child: const Text(
                        'Add +',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: kTextDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // ── Upcoming Events Section ───────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                  decoration: BoxDecoration(
                    color: kCardBg,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Upcoming events',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: kTextDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _events.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (ctx, i) => _EventCard(
                            event: _events[i],
                            onEdit: () => _showEditDialog(i),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),

      // ── Bottom Nav ────────────────────────────────────────
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: kNavy,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, 'Home'),
              _navItem(1, 'Events'),
              _navItem(2, 'Scan'),
              _navItem(3, 'Users'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.white, fontSize: 15, height: 1.4)),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _navItem(int index, String label) {
    final selected = _navIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _navIndex = index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF8890CC),
            fontWeight:
                selected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

// ── Event Card ───────────────────────────────────────────────
class _EventCard extends StatelessWidget {
  final EventItem event;
  final VoidCallback onEdit;

  const _EventCard({required this.event, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title + organizer
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: kTextDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      event.organizer,
                      style: const TextStyle(
                        fontSize: 12,
                        color: kTextGrey,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              // Date + time
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    event.date,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: kTextDark,
                    ),
                  ),
                  Text(
                    event.time,
                    style: const TextStyle(
                        fontSize: 12, color: kTextGrey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Edit button
          GestureDetector(
            onTap: onEdit,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.edit_outlined, size: 14, color: kTextGrey),
                SizedBox(width: 4),
                Text(
                  'Edit',
                  style: TextStyle(fontSize: 13, color: kTextGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



//user page code
// COLORS
// ═══════════════════════════════════════════════════════════════
const kkNavy     = Color(0xFF2D3A8C);
const kYellow   = Color(0xFFF5C518);
const kkBg       = Color(0xFFF0F2F8);
const kkTextDark = Color(0xFF1A1A2E);
const kkTextGrey = Color(0xFF888AAA);

// ═══════════════════════════════════════════════════════════════
// MODEL
// ═══════════════════════════════════════════════════════════════
class EventItems {
  final String id;
  final String title;
  final String organizer;
  final String date;
  final String time;

  const EventItems({
    required this.id,
    required this.title,
    required this.organizer,
    required this.date,
    required this.time,
  });
}

// ═══════════════════════════════════════════════════════════════
// DUMMY DATA
// ═══════════════════════════════════════════════════════════════
const List<EventItems> UpcomingEvents = [
  EventItems(id: '1', title: 'Genesis Grid',   organizer: 'by Corporenza',       date: '27 March', time: '10:20am'),
  EventItems(id: '2', title: 'Data Viz',        organizer: 'by Insvaganza',       date: '10 April', time: '11:00am'),
  EventItems(id: '3', title: 'DesignOthon',     organizer: 'by Computing Club',   date: '6 May',    time: '2:00pm'),
  EventItems(id: '4', title: 'Hands-on React',  organizer: 'Workshop',            date: '15 May',   time: '10:00am'),
  EventItems(id: '5', title: 'AI Symposium',    organizer: 'by Tech Society',     date: '20 May',   time: '9:00am'),
  EventItems(id: '6', title: 'Cloud Bootcamp',  organizer: 'by AWS Club',         date: '1 June',   time: '10:00am'),
];

// ═══════════════════════════════════════════════════════════════
// APP ROOT
// ═══════════════════════════════════════════════════════════════
class InBuzzUserApp extends StatelessWidget {
  const InBuzzUserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InBuzz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kkNavy),
        scaffoldBackgroundColor: kkNavy,
      ),
      home: const UserHomeScreen(),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// USER HOME SCREEN
// ═══════════════════════════════════════════════════════════════
class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  List<EventItem> get _filtered => upcomingEvents
      .where((e) =>
          _query.isEmpty ||
          e.title.toLowerCase().contains(_query.toLowerCase()) ||
          e.organizer.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  // Opens event detail bottom sheet when a tile is tapped
  void _openEventDetail(EventItem event, bool isFeatured) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.92,
        expand: false,
        builder: (_, scrollCtrl) => SingleChildScrollView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Event header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isFeatured ? kYellow : kkNavy,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(event.title,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isFeatured ? kkTextDark : Colors.white)),
                    const SizedBox(height: 6),
                    Text(event.organizer,
                        style: TextStyle(
                            fontSize: 14,
                            color: isFeatured
                                ? kkTextDark.withOpacity(0.7)
                                : Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Details
              _detailRow(Icons.calendar_today_rounded, 'Date', event.date),
              _detailRow(Icons.access_time_rounded, 'Time', event.time),
              _detailRow(Icons.location_on_rounded, 'Venue', 'Seminar Hall'),
              _detailRow(Icons.school_rounded, 'Department', 'Open for All'),

              const SizedBox(height: 24),

              // Register button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Registered for ${event.title}!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kkNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Register Now',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 12),

              // Set reminder button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reminder set!')),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kkNavy,
                    side: const BorderSide(color: kkNavy, width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  icon: const Icon(Icons.notifications_outlined, size: 18),
                  label: const Text('Set Reminder',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(children: [
        Container(
          width: 38, height: 38,
          decoration: BoxDecoration(
              color: kkBg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: kkNavy, size: 20),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: kkTextGrey)),
          Text(value,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: kkTextDark)),
        ]),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Navy is the scaffold background — shows as the top colored area
      backgroundColor: kkNavy,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Navy Section ─────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Row(
                children: [
                  // Search bar
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: (v) => setState(() => _query = v),
                              decoration: const InputDecoration(
                                hintText: 'Search events',
                                hintStyle: TextStyle(
                                    color: kkTextGrey, fontSize: 14),
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 18),
                              ),
                            ),
                          ),
                          // Yellow search circle button (inside the bar, right side)
                          Container(
                            width: 44,
                            height: 44,
                            margin: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: kYellow,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.search_rounded,
                                color: Colors.black87, size: 22),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Profile icon — outlined circle
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.person_rounded,
                        color: Colors.white, size: 26),
                  ),
                ],
              ),
            ),

            // ── White Card sliding up ─────────────────────────
            // Expanded so it fills the rest of the screen
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: kkBg,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
                      child: Text(
                        'Upcoming events',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kkTextDark,
                        ),
                      ),
                    ),

                    // Event list
                    Expanded(
                      child: ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: _filtered.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12),
                        itemBuilder: (ctx, i) {
                          final event = _filtered[i];
                          final isFeatured = i == 0 && _query.isEmpty;
                          return _EventTile(
                            event: event,
                            isFeatured: isFeatured,
                            onTap: () => _openEventDetail(event, isFeatured),
                          );
                        },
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
}

// ═══════════════════════════════════════════════════════════════
// EVENT TILE
// First tile is yellow (featured), rest are white
// ═══════════════════════════════════════════════════════════════
class _EventTile extends StatelessWidget {
  final EventItem event;
  final bool isFeatured;
  final VoidCallback onTap;

  const _EventTile({
    required this.event,
    required this.isFeatured,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      splashColor: kkNavy.withOpacity(0.08),
      highlightColor: kkNavy.withOpacity(0.04),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          // Yellow for first/featured, white for rest
          color: isFeatured ? kYellow : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isFeatured
                  ? kYellow.withOpacity(0.3)
                  : Colors.black.withOpacity(0.05),
              blurRadius: isFeatured ? 12 : 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + organizer
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      // Dark text on yellow, dark text on white
                      color: kkTextDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.organizer,
                    style: TextStyle(
                      fontSize: 12,
                      color: isFeatured
                          ? kkTextDark.withOpacity(0.6)
                          : kkTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            // Date + time aligned to right
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  event.date,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isFeatured ? kkTextDark : kkTextDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  event.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isFeatured
                        ? kkTextDark.withOpacity(0.6)
                        : kkTextGrey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}