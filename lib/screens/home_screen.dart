import 'package:flutter/material.dart';
import '../widgets/property_card.dart';
import '../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(backgroundColor: Colors.black, radius: 20),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'KEYRON Brokers',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 2. SEARCH BAR
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'What would you like?',
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 3. MAIN ACTION BUTTONS
              Row(
                children: [
                  Expanded(child: _buildMainButton('House for Sales')),
                  const SizedBox(width: 15),
                  Expanded(child: _buildMainButton('House for Rental')),
                ],
              ),
              const SizedBox(height: 20),

              // 4. PRICE FILTERS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterPill('ETB3.5 - 4.3'),
                    _buildFilterPill('ETB4.5 - 5.3'),
                    _buildFilterPill('ETB5.5 - 4.3'),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // 5. ATTRIBUTE FILTERS
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildFilterPill('Location'),
                  _buildFilterPill('Bedrooms'),
                  _buildFilterPill('Condition'),
                  _buildFilterPill('Furnishing'),
                ],
              ),
              const SizedBox(height: 20),

              // 6. AMENITIES ICONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildAmenityIcon(Icons.chair, 'Dining Room'),
                  _buildAmenityIcon(Icons.bed, 'Bedroom'),
                  _buildAmenityIcon(Icons.weekend, 'Living Room'),
                  _buildAmenityIcon(Icons.kitchen, 'Kitchen'),
                ],
              ),
              const SizedBox(height: 20),

              // 7. PROPERTY GRID
              const Text(
                'All',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.65, 
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return const PropertyCard(); // Using the widget we created!
                },
              ),
            ],
          ),
        ),
      ),
      
      // 8. BOTTOM NAVIGATION
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: const CustomBottomNav(), // Using the widget we created!
    );
  }

  // --- HELPER WIDGETS (Keep these inside HomeScreen) ---

  Widget _buildMainButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF800020),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildFilterPill(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildAmenityIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.orangeAccent, size: 35),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ],
    );
  }
}
