import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:dharmik_task_ftfl/models/user_model.dart';
import 'package:dharmik_task_ftfl/custom_widgets/glass_pill.dart';
import 'package:dharmik_task_ftfl/custom_widgets/compliment_bottom_sheet.dart';

class MainProfileImageCard extends StatelessWidget {
  final Results user;

  const MainProfileImageCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final String imageUrl = user.picture?.large ?? '';
    final String firstName = user.name?.first ?? 'Unknown';
    final String age = user.dob?.age?.toString() ?? '22';
    final String city = user.location?.city ?? 'Unknown City';

    const String distance = '7 km away';
    const String profession = 'Fashion Designer';
    const String height = '5\'4"';
    const String relationshipGoal = 'Serious relationship';

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                Container(color: Colors.grey.shade300),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey.shade300,
              child: const Icon(Icons.error),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.95),
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                    Colors.transparent,
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: const [0.0, 0.35, 0.6, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.refresh, color: Colors.black87, size: 22),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.more_vert,
                color: Colors.black87,
                size: 22,
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    GlassPill(
                      text: '74% Match',
                      indicatorColor: Colors.greenAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    GlassPill(
                      text: '98% Trust',
                      indicatorColor: Colors.greenAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    GlassPill(
                      text: '~5m Reply',
                      indicatorColor: Colors.orangeAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      firstName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      age,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Icon(
                        Icons.verified,
                        color: Colors.blueAccent,
                        size: 22,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildHeaderInfoRow(
                  Icons.location_on_outlined,
                  '$city • $distance',
                ),
                const SizedBox(height: 6),
                _buildHeaderInfoRow(
                  Icons.work_outline,
                  '$profession • $height',
                ),
                const SizedBox(height: 6),
                _buildHeaderInfoRow(Icons.favorite_outline, relationshipGoal),
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 30,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.local_florist,
                color: Colors.redAccent,
                size: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class MainProfileDetails extends StatelessWidget {
  final Results user;

  const MainProfileDetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final String imageUrl = user.picture?.large ?? '';

    return Container(
      color: const Color(0xFFF9F6F0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('ABOUT'),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.only(left: 4, right: 4, bottom: 32),
            child: Text(
              'Building products by day, planning my next trek by night. Looking for someone equally driven and equally curious.',
              style: TextStyle(
                fontSize: 18,
                height: 1.4,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          _buildSectionTitle('THE BASICS'),
          const SizedBox(height: 8),
          _buildSectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(
                  Icons.cake_outlined,
                  'Age',
                  '21 years old\n19 Feb 1999',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(Icons.height, 'Height', '5\'5" (165 cm)'),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.home_outlined,
                  'Lives in',
                  'Koregaon park\nPune, Maharashtra',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.favorite_border,
                  'Love language',
                  'Compliment\nWords of affirmation',
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            height: 280,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Container(color: Colors.grey.shade300),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.error),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(color: Colors.black.withOpacity(0.3)),
                  ),
                  const Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 72,
                    ),
                  ),
                ],
              ),
            ),
          ),

          _buildPromptCard(
            context,
            'The way to win me over is...',
            'A good book rec and a strong chai opinion.',
          ),

          _buildSectionTitle('CAREER & AMBITION'),
          const SizedBox(height: 8),
          _buildSectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(
                  Icons.school_outlined,
                  'Education',
                  'NIFT Pune\nB. Des Fashion Design · 3rd year',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.work_outline,
                  'Work as',
                  'Fashion Design\nFreelance · 2 yrs exp',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.laptop_mac_outlined,
                  'Work style',
                  'Creative · Hybrid',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.trending_up,
                  'Ambition level',
                  'HIGHLY DRIVEN',
                ),
              ],
            ),
          ),

          _buildPromptCard(
            context,
            'My simple pleasures...',
            'Roadside chai after a long trek, no signal, good company.',
          ),

          _buildSectionTitle('INTERESTS & HOBBIES'),
          const SizedBox(height: 8),
          _buildSectionCard(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildChip(Icons.flight_takeoff, 'Travel'),
                _buildChip(Icons.coffee, 'Coffee'),
                _buildChip(Icons.terrain, 'Trekking'),
                _buildChip(Icons.menu_book, 'Books'),
                _buildChip(Icons.self_improvement, 'Yoga'),
                _buildChip(Icons.music_note, 'Indie music'),
                _buildChip(Icons.restaurant, 'Cooking'),
                _buildChip(Icons.camera_alt_outlined, 'Photography'),
              ],
            ),
          ),

          _buildSectionTitle('LIFESTYLE'),
          const SizedBox(height: 8),
          _buildSectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(Icons.restaurant_menu, 'Diet', 'Vegetarian'),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(
                  Icons.local_bar_outlined,
                  'Drinking',
                  'Socially',
                ),
                const Divider(height: 24, color: Colors.black12),
                _buildDetailRow(Icons.smoke_free, 'Smoking', 'Non-smoker'),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFD64A6A),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'DATING GOAL',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Long-term, marriage-open',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'No pressure, no timelines — just looking for the right person to build something real with.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            height: 420,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: Colors.grey.shade300),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.error),
                ),
              ),
            ),
          ),

          _buildPromptCard(
            context,
            'We\'ll get along if...',
            'You can debate me for an hour and still want dessert after.',
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.pinkAccent,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.pinkAccent, size: 22),
        const SizedBox(width: 16),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.pinkAccent, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptCard(BuildContext context, String prompt, String answer) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            prompt,
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            answer,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const ComplimentBottomSheet(),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: const Text('🌹', style: TextStyle(fontSize: 20)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
