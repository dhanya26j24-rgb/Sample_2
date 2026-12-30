class SchemeModel {
  final String id;
  final String title;
  final String department;
  final String overview;
  final List<String> eligibility;
  final List<String> benefits;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final List<String> importantDates;
  final String officialLink;

  const SchemeModel({
    required this.id,
    required this.title,
    required this.department,
    required this.overview,
    required this.eligibility,
    required this.benefits,
    required this.requiredDocuments,
    required this.applicationSteps,
    required this.importantDates,
    required this.officialLink,
  });
}
