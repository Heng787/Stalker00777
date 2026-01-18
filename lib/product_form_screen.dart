import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ProductFormScreen extends StatefulWidget {
  final Map? product; // If null = Add Mode. If not null = Edit Mode.
  ProductFormScreen({this.product});

  @override
  _ProductFormScreenState createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController catCtrl = TextEditingController();
  TextEditingController descCtrl = TextEditingController();
  TextEditingController qtyCtrl = TextEditingController();
  TextEditingController priceCtrl = TextEditingController();

  File? _imageFile;
  final picker = ImagePicker();
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill data if we are editing
    if (widget.product != null) {
      nameCtrl.text = widget.product!['product_name'];
      catCtrl.text = widget.product!['category'];
      descCtrl.text = widget.product!['description'];
      qtyCtrl.text = widget.product!['qty'].toString();
      priceCtrl.text = widget.product!['unit_price'].toString();
    }
  }

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      if (pickedFile != null) _imageFile = File(pickedFile.path);
    });
  }

  Future saveData() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isSaving = true);

    // IP ADDRESS CHECK (Must match the one in List Screen)
    String baseUrl = "http://192.168.100.105/midterm_api";

    String url = widget.product == null
        ? "$baseUrl/add_product.php"
        : "$baseUrl/update_product.php";
    var request = http.MultipartRequest('POST', Uri.parse(url));

    request.fields['product_name'] = nameCtrl.text;
    request.fields['category'] = catCtrl.text;
    request.fields['description'] = descCtrl.text;
    request.fields['qty'] = qtyCtrl.text;
    request.fields['unit_price'] = priceCtrl.text;

    if (widget.product != null) {
      request.fields['product_id'] = widget.product!['product_id'].toString();
    }

    if (_imageFile != null) {
      request.files.add(
        await http.MultipartFile.fromPath('product_image', _imageFile!.path),
      );
    }

    try {
      var response = await request.send();
      if (response.statusCode == 200) {
        Navigator.pop(context); // Go back to list on success
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Error saving product")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Connection Error")));
    } finally {
      setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.product == null ? "Add New Product" : "Edit Product",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Picker Box
              GestureDetector(
                onTap: getImage,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey[300]!),
                    image: _imageFile != null
                        ? DecorationImage(
                            image: FileImage(_imageFile!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _imageFile == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo,
                              size: 50,
                              color: Colors.indigo,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Tap to upload image",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 25),

              // Fields
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: "Product Name",
                  prefixIcon: Icon(Icons.shopping_bag_outlined),
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: catCtrl,
                      decoration: const InputDecoration(
                        labelText: "Category",
                        prefixIcon: Icon(Icons.category_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      controller: qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Quantity",
                        prefixIcon: Icon(Icons.numbers),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Unit Price (\$)",
                  prefixIcon: Icon(Icons.attach_money),
                ),
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Description",
                  prefixIcon: Icon(Icons.description_outlined),
                ),
              ),
              const SizedBox(height: 30),

              // Button
              ElevatedButton(
                onPressed: isSaving ? null : saveData,
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save Product",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
