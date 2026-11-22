/// Returns `true` when [source] is a web address (starts with http:// or https://), and `false` when it is a path in the assets folder.
bool isUrl(String source) {
  return source.startsWith('http://') || source.startsWith('https://');
}