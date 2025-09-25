import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/community/repositories/community_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel for AddCommunityView
class AddCommunityViewModel extends BaseAppViewModel {
  final _dialogService = locator<DialogService>();
  final _navigationService = locator<NavigationService>();
  final _communityRepository = locator<CommunityRepositoryImpl>();

  final formKey = GlobalKey<FormState>();
  final communityNameController = TextEditingController();

  String? validateCommunityName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Community name is required';
    }
    if (value.trim().length < 3) {
      return 'Community name must be at least 3 characters';
    }
    if (value.trim().length > 50) {
      return 'Community name must be less than 50 characters';
    }
    return null;
  }

  Future<void> createCommunity() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setBusy(true);

    try {
      final communityName = communityNameController.text.trim();

      // Validate community name
      if (communityName.isEmpty) {
        throw Exception('Community name cannot be empty');
      }

      if (communityName.length < 3) {
        throw Exception('Community name must be at least 3 characters');
      }

      if (communityName.length > 50) {
        throw Exception('Community name must be less than 50 characters');
      }

      // Check if community with this name already exists
      final existingCommunity =
          await _communityRepository.getCommunityByName(communityName);
      if (existingCommunity != null) {
        throw Exception('A community with this name already exists');
      }

      // Create the community
      await _communityRepository.createCommunity(communityName);

      // Show success dialog
      await _dialogService.showDialog(
        title: 'Success',
        description: 'Community "$communityName" created successfully!',
        buttonTitle: 'OK',
        barrierDismissible: false,
      );

      // Clear the form
      communityNameController.clear();

      // Navigate back to dashboard
      _navigationService.back();
    } catch (e) {
      // Show error dialog
      await _dialogService.showDialog(
        title: 'Error',
        description: e.toString().replaceFirst('Exception: ', ''),
        buttonTitle: 'OK',
      );
    } finally {
      setBusy(false);
    }
  }

  void goBack() {
    _navigationService.back();
  }

  @override
  void dispose() {
    communityNameController.dispose();
    super.dispose();
  }
}
