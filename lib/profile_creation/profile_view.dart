import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';
import 'custom_input_field.dart';
import 'selection_dialog.dart';
import 'upload_id_modal.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Setup",
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () =>
                Get.snackbar("Skipped", "Profile creation skipped."),
            child: const Text("Skip", style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),

                // NAME
                CustomInputField(
                  hintText: "Enter your name",
                  controller: controller.nameController,
                ),

                // EMAIL
                CustomInputField(
                  hintText: "Enter your email",
                  controller: controller.emailController,
                ),

                // NUMBER
                CustomInputField(
                  hintText: "+91 6333333333",
                  controller: controller.numberController,
                ),

                // PRN
                CustomInputField(
                  hintText: "Enter your PRN number",
                  controller: controller.prnController,
                ),

                // COLLEGE DROPDOWN
                Obx(() => CustomInputField(
                      hintText: controller.selectedCollege.isEmpty
                          ? "Select College"
                          : controller.selectedCollege.value,
                      readOnly: true,
                      onTap: () {
                        Get.dialog(
                          SelectionDialog(
                            title: "College",
                            items: controller.availableColleges,
                            onSelect: controller.selectCollege,
                          ),
                        );
                      },
                      suffixIcon: const Icon(Icons.keyboard_arrow_down),
                    )),

                // DEPARTMENT DROPDOWN
                Obx(() => CustomInputField(
                      hintText: controller.selectedDepartment.isEmpty
                          ? "Select Department"
                          : controller.selectedDepartment.value,
                      readOnly: true,
                      onTap: () {
                        Get.dialog(
                          SelectionDialog(
                            title: "Department",
                            items: controller.availableDepartments,
                            onSelect: controller.selectDepartment,
                          ),
                        );
                      },
                      suffixIcon: const Icon(Icons.keyboard_arrow_down),
                    )),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomInputField(
                            hintText: "Enter skills...",
                            controller: controller.skillsTextController,
                          ),
                        ),
                        const SizedBox(width: 8),

                        // ⭐ New Stylish Add Button
                        ElevatedButton(
                          onPressed: controller.addSkillFromInput,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFBB02),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 3,
                          ),
                          child: const Text(
                            "Add",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Obx(() => Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: controller.skills.map((skill) {
                            return Chip(
                              label: Text(
                                skill,
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Colors.blue.shade600,
                              deleteIcon: const Icon(Icons.close,
                                  size: 18, color: Colors.white),
                              onDeleted: () => controller.removeSkill(skill),
                            );
                          }).toList(),
                        )),
                  ],
                ),

                SizedBox(height: 16),

                // UPLOAD ID
                GestureDetector(
                  onTap: () {
                    Get.bottomSheet(
                      UploadIdModal(controller: controller),
                      isDismissible: true,
                    );
                  },
                  child: Obx(() => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 15),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey, width: 0.5),
                          color: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Upload college ID",
                                style: TextStyle(fontSize: 16)),
                            Icon(
                              controller.collegeIdImagePath.isEmpty
                                  ? Icons.upload
                                  : Icons.check_circle,
                              color: controller.collegeIdImagePath.isEmpty
                                  ? Colors.black
                                  : Colors.green,
                            ),
                          ],
                        ),
                      )),
                ),

                // CONFIRMATION
                Obx(() => Row(
                      children: [
                        Checkbox(
                          value: controller.isConfirmed.value,
                          onChanged: (v) =>
                              controller.isConfirmed.value = v ?? false,
                        ),
                        const Expanded(
                          child: Text(
                            "I confirm that all the details provided are true.",
                            maxLines: 2,
                          ),
                        )
                      ],
                    )),

                const SizedBox(height: 30),

                // SUBMIT BUTTON
                ElevatedButton(
                  onPressed: controller.submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
