

import 'package:flutter/material.dart';


/// Mimics the md:max-w-md constraints from your HTML template
class MainLayoutWrapper extends StatelessWidget {
  const MainLayoutWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300], // Simulates background behind the layout container
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 448), // md:max-w-md (~448px)
          decoration: const BoxDecoration(
            color: Color(0xFFF4FAFF),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 24,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: const FindTeacherPage(),
        ),
      ),
    );
  }
}

class FindTeacherPage extends StatefulWidget {
  const FindTeacherPage({super.key});

  @override
  State<FindTeacherPage> createState() => _FindTeacherPageState();
}

class _FindTeacherPageState extends State<FindTeacherPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FAFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4FAFF),
        elevation: 1,
        shadowColor: Colors.black26,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111D23)),
          onPressed: () {},
        ),
        title: const Text(
          'Find a Teacher',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111D23),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_outlined, color: Color(0xFF111D23)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0), // base / md mapping
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildCategoryFilters(),
            const SizedBox(height: 24),
            _buildSectionHeader('Recommended Mentors'),
            const SizedBox(height: 12),
            _buildMentorCard(
              name: 'Sarah Jenkins',
              language: 'English Expert',
              rating: '4.9',
              reviews: '124',
              price: '25',
              imageUrl: 'https://unsplash.com',
              isNative: true,
            ),
            const SizedBox(height: 16),
            _buildMentorCard(
              name: 'Amélie Dupont',
              language: 'French Native',
              rating: '4.8',
              reviews: '98',
              price: '28',
              imageUrl: 'https://unsplash.com',
              isNative: true,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE3F0F8), // surface-container
        borderRadius: BorderRadius.circular(12),
      ),
      child: const TextField(
        style: TextStyle(color: Color(0xFF111D23)),
        decoration: InputDecoration(
          hintText: 'Search languages, skills...',
          hintStyle: TextStyle(color: Color(0xFF454651)),
          prefixIcon: Icon(Icons.search, color: Color(0xFF454651)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    final categories = ['All', 'Spanish', 'English', 'Japanese', 'French'];
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4352A5) : const Color(0xFFD7E4EC),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Center(
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF111D23),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111D23),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: const Text(
            'See All',
            style: TextStyle(
              color: Color(0xFF4352A5),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMentorCard({
    required String name,
    required String language,
    required String rating,
    required String reviews,
    required String price,
    required String imageUrl,
    required bool isNative,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE087).withValues(alpha: 0.15), // Tinted container accent
        border: Border.all(color: const Color(0xFFC6C5D3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111D23),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 2),
                        Text(
                          rating,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  language,
                  style: const TextStyle(
                    color: Color(0xFF454651),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$$price/hr',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF006A63),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4352A5),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text('Book'),
                    ),
                  ],)],),)],),);}Widget _buildBottomAppBar() {return BottomNavigationBar(currentIndex: _currentIndex,onTap: (index) {setState(() {_currentIndex = index;});},type: BottomNavigationBarType.fixed,backgroundColor: const Color(0xFFF4FAFF),selectedItemColor: const Color(0xFF4352A5),unselectedItemColor: const Color(0xFF454651),items: const [BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chats'),BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),],);}}