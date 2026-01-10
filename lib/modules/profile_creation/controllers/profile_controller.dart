import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  // Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final numberController = TextEditingController();
  final prnController = TextEditingController();
  final skillsTextController = TextEditingController();

  // Observables
  final selectedCollege = ''.obs;
  final selectedDepartment = ''.obs;

  final skills = <String>[].obs;
  final isConfirmed = false.obs;
  final collegeIdImagePath = ''.obs;

  // Dropdown Data
  final List<String> availableColleges = [
    'Sankalchand ...',
    'L.J. Institute ...',
    'Vishwakarma...',
    'Ahmedabad ...',
  ];

  final List<String> availableDepartments = [
    'Computer Science & Engineering',
    'Electrical Engineering',
    'Information Technology',
    'Civil Engineering',
    'Mechanical Engineering',
  ];

  @override
  void onInit() {
    super.onInit();
  }

  void selectCollege(String college) {
    selectedCollege.value = college;
    Get.back();
  }

  void selectDepartment(String department) {
    selectedDepartment.value = department;
    Get.back();
  }

  void addSkillFromInput() {
    final skill = skillsTextController.text.trim();
    if (skill.isNotEmpty && !skills.contains(skill)) {
      skills.add(skill);
      skillsTextController.clear();
    }
  }

  void removeSkill(String skill) {
    skills.remove(skill);
  }

  void mockImageUpload() {
    collegeIdImagePath.value = "id_card_uploaded.png";
    Get.back();
    Get.snackbar("Uploaded", "College ID uploaded successfully");
  }

  // --- NAVIGATION LOGIC ---

  // 1. Submit Logic
  void submitForm() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        selectedCollege.isEmpty ||
        selectedDepartment.isEmpty ||
        !isConfirmed.value) {
      Get.snackbar("Error", "Please complete all required fields.");
      return;
    }

    Get.snackbar("Success", "Profile submitted!");

    // Navigate to Home and clear history
    Get.offAllNamed('/home');
  }

  // 2. Skip Logic (Added this)
  void skipProfile() {
    Get.snackbar("Skipped", "Profile creation skipped.");

    // Navigate to Home and clear history so user can't go back to profile
    Get.offAllNamed('/home');
  }
}
