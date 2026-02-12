class JobModel {
  final String title;
  final String classes;
  final String salary;
  final String jobType;
  final String postedAgo;
  final String lastDate;
  final String image;
  final String description;
  final String exp;
  final List<String> keyResponsibilities;
  final List<String> qualifications;

  JobModel({
    required this.title,
    required this.classes,
    required this.salary,
    required this.jobType,
    required this.postedAgo,
    required this.lastDate,
    required this.image,
    required this.description,
    required this.exp,
    required this.keyResponsibilities,
    required this.qualifications,
  });
}
