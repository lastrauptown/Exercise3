import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/car.dart';
import '../../providers/app_provider.dart';

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key});

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  final _formKey = GlobalKey<FormState>();
  
  String? _make;
  String? _year;
  String? _color;
  String? _mileage;
  
  // Mock data for dropdowns
  final List<String> _makes = ['Honda', 'Toyota', 'Nissan', 'Mitsubishi'];
  final List<String> _years = List.generate(20, (index) => (2024 - index).toString());
  final List<String> _colors = ['Red', 'Blue', 'Black', 'White', 'Silver'];
  final List<String> _mileages = ['0-10k', '10k-30k', '30k-50k', '50k+'];

  bool _isSuccess = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Create a mock car
      final newCar = Car(
        id: DateTime.now().toString(),
        make: _make!,
        model: 'Model X', // Simplified for demo
        year: int.parse(_year!),
        price: 500000,
        downPayment: 50000,
        mileage: _mileage!,
        location: 'Binan Laguna',
        imageUrl: 'assets/images/honda_city.png', // Placeholder
        color: _color!,
      );

      Provider.of<AppProvider>(context, listen: false).addCar(newCar);

      setState(() {
        _isSuccess = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSuccess) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(Icons.check, size: 80, color: Theme.of(context).primaryColor),
               const SizedBox(height: 16),
               const Text("Your Car has been\nlisted", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
               const SizedBox(height: 32),
               ElevatedButton(
                 onPressed: () => Navigator.pop(context),
                 child: const Text("Done"),
               )
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alpa 96 Car Trading"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add Image Box
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, size: 40),
                      Text("Add image")
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              _buildDropdown("Car Manufacturer", _makes, (val) => setState(() => _make = val)),
              _buildDropdown("Year", _years, (val) => setState(() => _year = val)),
              _buildDropdown("Color", _colors, (val) => setState(() => _color = val)),
              _buildDropdown("Mileage", _mileages, (val) => setState(() => _mileage = val)),
              
              const SizedBox(height: 32),
              
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF333333),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: const Text("Post"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              hintText: 'Value',
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: onChanged,
            validator: (val) => val == null ? 'Required' : null,
          ),
        ],
      ),
    );
  }
}
