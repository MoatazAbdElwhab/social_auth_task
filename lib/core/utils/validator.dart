abstract class Validator {
  static String? isWebUrlValid(String? url) {
    if (url == null || url.isEmpty) {
      return 'Please enter a valid web URL';
    }
    if (!RegExp(
      r'^(https?:\/\/)(www\.)?[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}(:[0-9]{1,5})?(\/[^\s]*)?$',
    ).hasMatch(url)) {
      return 'Please enter a valid web URL with http or https';
    }
    return null;
  }
}
