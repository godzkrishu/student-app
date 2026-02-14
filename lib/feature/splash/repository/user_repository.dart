import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserRepository {
  Future<void> uploadProfile(BuildContext context, XFile pickedFile) async {
    try {
      final user = FirebaseAuth.instance.currentUser!;
      final imageUrl = await uploadToCloudinary(pickedFile);
      if (imageUrl == null) {
        throw "Cloudanary Upload failed";
      }
      // Save URL in Firestore
      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(
        {'profilePicUrl': imageUrl},
      );

      // Optional: Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile picture updated successfully!")),
      );
    } catch (e) {
      print("Error uploading profile picture: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update profile picture")),
      );
    }
  }

  Future<String?> uploadToCloudinary(XFile image) async {
    const cloudName = "djyhvbtow";
    const uploadPreset = "flutter-upload";

    final url = Uri.parse(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
    );

    final request = http.MultipartRequest('POST', url);
    request.fields['upload_preset'] = uploadPreset;
    request.files.add(await http.MultipartFile.fromPath('file', image.path));

    final response = await request.send();
    if (response.statusCode == 200) {
      final respStr = await response.stream.bytesToString();
      final data = json.decode(respStr);
      return data['secure_url']; // this is the URL of uploaded image
    } else {
      print('Upload failed with status: ${response.statusCode}');
      return null;
    }
  }
}
