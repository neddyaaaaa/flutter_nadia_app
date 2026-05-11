import 'package:flutter/material.dart';

const kPink       = Color(0xFFE91E8C); 
const kPinkLight  = Color(0xFFFCE4F3); 
const kPinkMid    = Color(0xFFF48CBB); 
const kBlack      = Color(0xFF0D0D0D); 
const kDarkGrey   = Color(0xFF1A1A1A); 
const kWhite      = Colors.white;
const kDivider    = Color(0xFFF0D6E8); 

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPink,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Georgia',
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF0F6),
      appBar: AppBar(
        backgroundColor: kBlack,
        title: const Text(
          'MY PROFILE',
          style: TextStyle(
            color: kPink,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 3.0,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: const ProfileCard(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: kBlack,
        selectedItemColor: kPink,
        unselectedItemColor: Colors.white38,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
          BottomNavigationBarItem(
              icon: Icon(Icons.photo_library_outlined), label: 'Gallery'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: kPink.withValues(alpha:0.25),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          _CardHeader(),
          Divider(height: 1, color: kDivider, thickness: 1),
          _InfoSection(),
          Divider(height: 1, color: kDivider, thickness: 1),
          _ContactSection(),
          Divider(height: 1, color: kDivider, thickness: 1),
          _QuoteSection(),
        ],
      ),
    );
  }
}


class _CardHeader extends StatelessWidget {
  const _CardHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      decoration: const BoxDecoration(
        color: kDarkGrey,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: kPink, width: 3),
              boxShadow: [
                BoxShadow(
                  color: kPink.withValues(alpha:0.4),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFF2A0A1A),
              backgroundImage: AssetImage('assets/nadia.jpg'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'NADIATUL ARFAH',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: kWhite,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            decoration: BoxDecoration(
              color: kPink.withValues(alpha:0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: kPink.withValues(alpha:0.6)),
            ),
            child: const Text(
              'SOFTWARE ENGINEERING STUDENT',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: kPinkMid,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _InfoSection extends StatelessWidget {
  const _InfoSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
      child: Column(
        children: const [
          _InfoRow(
            icon: Icons.cake_outlined,
            label: 'Date of Birth',
            value: '21 October 2001',
          ),
          SizedBox(height: 12),
          _InfoRow(
            icon: Icons.location_on_outlined,
            label: 'Hometown',
            value: 'Ipoh, Perak',
          ),
          SizedBox(height: 12),
          _InfoRow(
            icon: Icons.school_outlined,
            label: 'University',
            value: 'Universiti Pendidikan Sultan Idris',
          ),
          SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: kPinkLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: kPink),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  fontSize: 10,
                  color: kPinkMid,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  color: kBlack,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class _ContactSection extends StatelessWidget {
  const _ContactSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CONTACT',
            style: TextStyle(
              fontSize: 10,
              color: kPinkMid,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _ContactChip(
                icon: Icons.email_outlined,
                label: 'nadiatulbiz@gmail.com',
              ),
              _ContactChip(
                icon: Icons.phone_outlined,
                label: '011-37875740',
              ),
              _ContactChip(
                icon: Icons.camera_alt_outlined,
                label: '@nanadeeyaa_',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  const _ContactChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opening $label...'),
            duration: const Duration(milliseconds: 800),
            backgroundColor: kPink,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: kPinkLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kPinkMid.withValues(alpha:0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: kPink),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: kBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _QuoteSection extends StatelessWidget {
  const _QuoteSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: BoxDecoration(
          color: kBlack,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              '\u201C',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 44,
                color: kPink,
                height: 0.8,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Just a human trying to make computers do cool stuff.',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: kWhite,
                height: 1.7,
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '— Nadiatul Arfah',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: kPink,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}