import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Zmienna symulująca wybraną metodę płatności (dla RadioListTile)
    final int selectedPaymentIndex = 0;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          'Wybierz płatność',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Column(
        children: [
          // --- Lista Metod Płatności ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildPaymentOptionCard(
                  index: 0,
                  groupValue: selectedPaymentIndex,
                  icon: Icons.money,
                  label: "Gotówka",
                ),
                const SizedBox(height: 12),
                _buildPaymentOptionCard(
                  index: 1,
                  groupValue: selectedPaymentIndex,
                  icon: Icons.credit_card,
                  label: "Karta przy odbiorze",
                ),
                const SizedBox(height: 12),
                _buildPaymentOptionCard(
                  index: 2,
                  groupValue: selectedPaymentIndex,
                  icon: Icons.phone_android,
                  label: "BLIK",
                ),
              ],
            ),
          ),

          // --- Sekcja Dolna (Podsumowanie i Przycisk) ---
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
                    const Divider(),
                    const SizedBox(height: 16),
                    
                    // Wiersz sumy
                    const Row(
                      children: [
                        Text(
                          "Suma:",
                          style: TextStyle(fontSize: 16),
                        ),
                        Spacer(),
                        Text(
                          "37 zł",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Przycisk "Złóż zamówienie"
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: Nawigacja do ConfirmationScreen
                          print("Złożono zamówienie");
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
                          "Złóż zamówienie",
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

  // Helper widget budujący kartę opcji płatności
  Widget _buildPaymentOptionCard({
    required int index,
    required int groupValue,
    required IconData icon,
    required String label,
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
          // Logika zmiany metody płatności
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: RadioListTile<int>(
            value: index,
            groupValue: groupValue,
            onChanged: (val) {
              // Logika zmiany metody płatności
            },
            activeColor: Colors.blue,
            secondary: Icon(
              icon,
              size: 32,
              color: isSelected ? Colors.blue : Colors.grey[600],
            ),
            title: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blue.shade900 : Colors.black87,
              ),
            ),
            controlAffinity: ListTileControlAffinity.trailing, // Radio po prawej stronie
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
      ),
    );
  }
}