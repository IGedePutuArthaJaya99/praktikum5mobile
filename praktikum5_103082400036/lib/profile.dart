import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget{
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Form Biodata',
          style: const TextStyle(
            color: Colors.lightBlue,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD), Colors.white]
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                _customTextField(
                  hint: 'Nama Lengkap', 
                  icon: Icons.person_2_outlined
                ),
                const SizedBox(height: 16),
                _customTextField(
                  hint: 'NIM', 
                  icon: Icons.badge_outlined
                ),
                const SizedBox(height: 16),
                _customTextField(
                  hint: 'Jurusan', 
                  icon: Icons.school_outlined
                ),
                const SizedBox(height: 16),
                _customTextField(
                  hint: 'Umur', 
                  icon: Icons.cabin_outlined
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _customTextField({required String hint, required IconData icon}){
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16)
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.black87,
            fontSize: 14
          ),
          prefixIcon: Icon(icon, color: Colors.black87),
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16)
          )
        ),
      ),
    );
  }
  
}