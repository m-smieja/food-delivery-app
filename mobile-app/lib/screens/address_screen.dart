import 'package:flutter/material.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Zmienna symulująca wybrany adres (dla RadioListTile)
    final int selectedAddressIndex = 0; 

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'Wybierz adres dostawy',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Column(
        children: [
          // --- Lista Adresów ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildAddressCard(
                  index: 0,
                  groupValue: selectedAddressIndex,
                  street: "Słoneczna 15/8",
                  cityZip: "Warszawa, 00-001",
                  note: "Proszę dzwonić domofonem",
                ),
                const SizedBox(height: 12),
                _buildAddressCard(
                  index: 1,
                  groupValue: selectedAddressIndex,
                  street: "Główna 123",
                  cityZip: "Warszawa, 00-002",
                  note: "",
                ),
              ],
            ),
          ),

          // --- Sekcja Przycisków (Dolna) ---
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Przycisk: Dodaj nowy adres
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // Akcja dodawania adresu
                        },
                        icon: const Icon(Icons.add),
                        label: const Text("Dodaj nowy adres"),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: Colors.blue.shade200),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Przycisk: Dalej
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: Nawigacja do PaymentScreen
                          print("Przejście do płatności");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Dalej",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget budujący kartę adresu
  Widget _buildAddressCard({
    required int index,
    required int groupValue,
    required String street,
    required String cityZip,
    required String note,
  }) {
    final bool isSelected = index == groupValue;

    return Card(
      elevation: 0,
      color: isSelected ? Colors.blue.shade50.withOpacity(0.4) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.blue : Colors.grey.shade200,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          // Logika zmiany wybranego adresu
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: RadioListTile<int>(
            value: index,
            groupValue: groupValue,
            onChanged: (val) {
              // Logika zmiany wybranego adresu
            },
            activeColor: Colors.blue,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            title: Text(
              street,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  cityZip,
                  style: TextStyle(color: Colors.grey[700]),
                ),
                if (note.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    note,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontStyle: FontStyle.italic,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}