import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final typeController = TextEditingController();
  final priceController = TextEditingController();
  final quantityController = TextEditingController();

  String selectedCategory = "Android";

  final List<String> categories = [
    "Android",
    "iOS",
    "Laptops",
    "Others"
  ];

void saveProduct() async {
  if (_formKey.currentState!.validate()) {
    await FirebaseFirestore.instance.collection("products").add({
      "name": nameController.text,
      "category": selectedCategory,
      "price": double.parse(priceController.text),
      "quantity": int.parse(quantityController.text),
      "type": typeController.text,
      "createdAt": Timestamp.now(),
    });

    setState(() {
      nameController.clear();
      priceController.clear();
      quantityController.clear();
      typeController.clear();
      selectedCategory = "Android";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Saved")),
    );
  }
}
  @override
  void dispose() {
    nameController.dispose();
    typeController.dispose();
    priceController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Add Product"),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "New Product",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  _buildField(
                    controller: nameController,
                    label: "Model Name",
                    icon: Icons.inventory,
                    validator: (v) =>
                        v == null || v.isEmpty ? "Enter product name" : null,
                  ),

                  const SizedBox(height: 15),

                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    dropdownColor: const Color(0xFF1A1A1A),
                    items: categories.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Text(cat,
                            style: const TextStyle(color: Colors.white)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCategory = value!;
                      });
                    },
                    decoration: _inputDecoration("Category", Icons.category),
                  ),

                  const SizedBox(height: 15),

                  _buildField(
                    controller: typeController,
                    label: "Type (Battery, Display...)",
                    icon: Icons.settings,
                    validator: (v) =>
                        v == null || v.isEmpty ? "Enter type" : null,
                  ),

                  const SizedBox(height: 15),

                  _buildField(
                    controller: priceController,
                    label: "Price",
                    icon: Icons.currency_rupee,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter price";
                      if (double.tryParse(v) == null) return "Invalid number";
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  _buildField(
                    controller: quantityController,
                    label: "Quantity",
                    icon: Icons.numbers,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter quantity";
                      if (int.tryParse(v) == null) return "Invalid number";
                      return null;
                    },
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveProduct,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC0C0C0), // silver
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Save Product",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //  reusable field
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      validator: validator,
      decoration: _inputDecoration(label, icon),
    );
  }

  //  input style
  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.grey),
      prefixIcon: Icon(icon, color: const Color(0xFFC0C0C0)),
      filled: true,
      fillColor: const Color(0xFF121212),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}