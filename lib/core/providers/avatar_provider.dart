import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/avatar_model.dart';

final avatarProvider = NotifierProvider<AvatarNotifier, AvatarModel?>(() {
  return AvatarNotifier();
});

class AvatarNotifier extends Notifier<AvatarModel?> {
  @override
  AvatarModel? build() {
    final box = Hive.box<AvatarModel>('avatarBox');
    if (box.isNotEmpty) {
      return box.getAt(0);
    }
    return null;
  }

  Future<void> saveAvatar(AvatarModel avatar) async {
    final box = Hive.box<AvatarModel>('avatarBox');
    if (box.isEmpty) {
      await box.add(avatar);
    } else {
      await box.putAt(0, avatar);
    }
    state = avatar;
  }
}
