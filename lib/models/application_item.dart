class ApplicationItem {
  final int id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String imagePath;
  final String iconName;

  const ApplicationItem({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.imagePath,
    required this.iconName,
  });
}