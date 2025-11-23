// ============================================================================
// Module 18–19: Admin Panel Screen (Sustainable Eco-Friendly Theme)
// ----------------------------------------------------------------------------
// Earth-toned design with natural colors reflecting sustainable fashion
// ============================================================================

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/screens/admin_order_screen.dart';
import 'package:ecommerce_app/screens/admin_chat_list_screen.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _isLoading = false;
  bool _showAddProduct = false;
  bool _showProductList = false;

  // Sustainable color palette
  static const Color _earthGreen = Color(0xFF7CB342);
  static const Color _deepForest = Color(0xFF33691E);
  static const Color _naturalBeige = Color(0xFFF5F5DC);
  static const Color _sage = Color(0xFF9CCC65);
  static const Color _clay = Color(0xFFBCAAA4);

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // ✅ Add product
  Future<void> _addProduct() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      await _firestore.collection('products').add({
        'name': _nameController.text.trim(),
        'price': double.parse(_priceController.text),
        'imageUrl': _imageController.text.trim(),
        'description': _descriptionController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Text('✅ Product added successfully!'),
            ],
          ),
          backgroundColor: _earthGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );

      _nameController.clear();
      _priceController.clear();
      _imageController.clear();
      _descriptionController.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding product: $e'),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ✅ Delete product
  Future<void> _deleteProduct(String id) async {
    try {
      await _firestore.collection('products').doc(id).delete();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.delete_outline, color: Colors.white),
              SizedBox(width: 12),
              Text('🗑 Product deleted successfully'),
            ],
          ),
          backgroundColor: _deepForest,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete product: $e'),
          backgroundColor: Colors.red[700],
        ),
      );
    }
  }

  // 🌿 Styled Menu Button with Eco Theme
  Widget _buildMenuButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: ElevatedButton.icon(
        icon: Icon(icon, color: _deepForest, size: 22),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: _deepForest,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _earthGreen.withValues(alpha: 0.15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: _earthGreen.withValues(alpha: 0.3), width: 1.5),
          ),
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          alignment: Alignment.centerLeft,
          elevation: 0,
        ),
        onPressed: onPressed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _naturalBeige,
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco, size: 24),
            SizedBox(width: 8),
            Text('Admin Panel'),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: _deepForest,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🌿 Admin Dashboard Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _earthGreen.withValues(alpha: 0.2),
                    _sage.withValues(alpha: 0.15),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _earthGreen.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _earthGreen,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.admin_panel_settings,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sustainable Store',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: _deepForest,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Manage eco-friendly products',
                              style: TextStyle(
                                fontSize: 14,
                                color: _clay,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🟢 TOP SECTION – Admin Quick Actions
            _buildMenuButton(
              icon: Icons.shopping_bag_outlined,
              label: 'Manage Orders',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminOrderScreen()),
                );
              },
            ),
            _buildMenuButton(
              icon: Icons.chat_bubble_outline,
              label: 'Customer Support Chats',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminChatListScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            // 🌱 Divider with leaf decoration
            Row(
              children: [
                Expanded(child: Divider(color: _earthGreen.withValues(alpha: 0.3), thickness: 1)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(Icons.nature, color: _earthGreen, size: 20),
                ),
                Expanded(child: Divider(color: _earthGreen.withValues(alpha: 0.3), thickness: 1)),
              ],
            ),

            const SizedBox(height: 20),

            // 🟢 ADD PRODUCT SECTION
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _earthGreen.withValues(alpha: 0.3), width: 1.5),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  initiallyExpanded: false,
                  tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  childrenPadding: const EdgeInsets.all(16),
                  backgroundColor: Colors.white,
                  collapsedBackgroundColor: Colors.white,
                  iconColor: _earthGreen,
                  collapsedIconColor: _earthGreen,
                  title: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _earthGreen.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.add_box_outlined, color: _earthGreen, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Add New Product',
                        style: TextStyle(
                          fontSize: 18,
                          color: _deepForest,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  onExpansionChanged: (expanded) {
                    setState(() => _showAddProduct = expanded);
                  },
                  children: [
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nameController,
                            style: TextStyle(color: _deepForest),
                            decoration: InputDecoration(
                              labelText: 'Product Name',
                              labelStyle: TextStyle(color: _earthGreen),
                              prefixIcon: Icon(Icons.shopping_bag, color: _earthGreen),
                              filled: true,
                              fillColor: _naturalBeige.withValues(alpha: 0.3),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen, width: 2),
                              ),
                            ),
                            validator: (value) =>
                            value == null || value.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _priceController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            style: TextStyle(color: _deepForest),
                            decoration: InputDecoration(
                              labelText: 'Price (₱)',
                              labelStyle: TextStyle(color: _earthGreen),
                              prefixIcon: Icon(Icons.attach_money, color: _earthGreen),
                              filled: true,
                              fillColor: _naturalBeige.withValues(alpha: 0.3),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen, width: 2),
                              ),
                            ),
                            validator: (value) =>
                            value == null || value.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _imageController,
                            style: TextStyle(color: _deepForest),
                            decoration: InputDecoration(
                              labelText: 'Image URL',
                              labelStyle: TextStyle(color: _earthGreen),
                              prefixIcon: Icon(Icons.image, color: _earthGreen),
                              filled: true,
                              fillColor: _naturalBeige.withValues(alpha: 0.3),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _descriptionController,
                            maxLines: 3,
                            style: TextStyle(color: _deepForest),
                            decoration: InputDecoration(
                              labelText: 'Description',
                              labelStyle: TextStyle(color: _earthGreen),
                              prefixIcon: Icon(Icons.description, color: _earthGreen),
                              filled: true,
                              fillColor: _naturalBeige.withValues(alpha: 0.3),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen.withValues(alpha: 0.3)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: _earthGreen, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.add_circle_outline, size: 20),
                              label: _isLoading
                                  ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                                  : const Text(
                                'Add Product',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _earthGreen,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                              ),
                              onPressed: _isLoading ? null : _addProduct,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 🟢 EXISTING PRODUCTS SECTION
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _earthGreen.withValues(alpha: 0.3), width: 1.5),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  initiallyExpanded: false,
                  tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  childrenPadding: const EdgeInsets.all(12),
                  backgroundColor: Colors.white,
                  collapsedBackgroundColor: Colors.white,
                  iconColor: _earthGreen,
                  collapsedIconColor: _earthGreen,
                  title: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _earthGreen.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.inventory_2_outlined, color: _earthGreen, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Existing Products',
                        style: TextStyle(
                          fontSize: 18,
                          color: _deepForest,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  onExpansionChanged: (expanded) {
                    setState(() => _showProductList = expanded);
                  },
                  children: [
                    StreamBuilder<QuerySnapshot>(
                      stream: _firestore
                          .collection('products')
                          .orderBy('createdAt', descending: true)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(color: _earthGreen),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              children: [
                                Icon(Icons.inventory_2_outlined, size: 48, color: _clay),
                                const SizedBox(height: 12),
                                Text(
                                  'No products available.',
                                  style: TextStyle(color: _clay, fontSize: 16),
                                ),
                              ],
                            ),
                          );
                        }

                        final products = snapshot.data!.docs;

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            final doc = products[index];
                            final data = doc.data() as Map<String, dynamic>;

                            return Card(
                              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                              color: _naturalBeige.withValues(alpha: 0.3),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                  color: _earthGreen.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                leading: (data['imageUrl'] != null &&
                                    (data['imageUrl'] as String).isNotEmpty)
                                    ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    data['imageUrl'],
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                )
                                    : Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: _earthGreen.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 28,
                                    color: _clay,
                                  ),
                                ),
                                title: Text(
                                  data['name'] ?? 'Unnamed Product',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _deepForest,
                                  ),
                                ),
                                subtitle: Text(
                                  '₱${(data['price'] ?? 0)} — ${data['description'] ?? ''}',
                                  style: TextStyle(color: _clay, fontSize: 13),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  color: Colors.red[700],
                                  onPressed: () => _deleteProduct(doc.id),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 🌱 Divider with leaf decoration
            Row(
              children: [
                Expanded(child: Divider(color: _earthGreen.withValues(alpha: 0.3), thickness: 1)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(Icons.spa, color: _earthGreen, size: 20),
                ),
                Expanded(child: Divider(color: _earthGreen.withValues(alpha: 0.3), thickness: 1)),
              ],
            ),

            const SizedBox(height: 16),

            // 🟢 FUTURE SETTINGS PLACEHOLDER
            _buildMenuButton(
              icon: Icons.settings_outlined,
              label: 'System Settings (Coming Soon)',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}