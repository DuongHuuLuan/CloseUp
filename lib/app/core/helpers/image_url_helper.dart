import 'package:pocketbase/pocketbase.dart';

Future<String> getPocketbaseImageUrl(
  PocketBase pb,
  RecordModel recordModel,
  String fieldNameOrPath, {
  String? defaultValue,
  bool withToken = false,
}) async {
  final token = withToken ? await pb.files.getToken() : null;
  final featuredImageName = recordModel.getStringValue(
    fieldNameOrPath,
    defaultValue,
  );
  return pb.files
      .getURL(recordModel, featuredImageName, token: token)
      .toString();
}
