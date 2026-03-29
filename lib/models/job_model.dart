class JobModel {
  final String id;
  final String title;
  final String companyName;
  final String location;
  final String jobType; // Part-time, Internship, Full-time
  final SalaryRange salary;
  final String description;
  final List<String> requirements;
  final List<String> responsibilities;
  final List<String> skills;
  final DateTime postedDate;
  final DateTime? expiryDate;
  final int applicantCount;
  final bool isRemote;
  final bool isHybrid;
  
  // AI Matching
  final double? matchScore; // 0-100
  final List<String>? matchedSkills;
  final List<String>? missingSkills;
  
  JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.location,
    required this.jobType,
    required this.salary,
    required this.description,
    required this.requirements,
    required this.responsibilities,
    required this.skills,
    required this.postedDate,
    this.expiryDate,
    this.applicantCount = 0,
    this.isRemote = false,
    this.isHybrid = false,
    this.matchScore,
    this.matchedSkills,
    this.missingSkills,
  });
  
  String get timeAgo {
    final difference = DateTime.now().difference(postedDate);
    if (difference.inDays > 0) {
      return '${difference.inDays} ngày trước';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} giờ trước';
    } else {
      return '${difference.inMinutes} phút trước';
    }
  }
  
  bool get hasMatchScore => matchScore != null && matchScore! > 0;
}

class SalaryRange {
  final double min;
  final double max;
  final String currency;
  
  SalaryRange({
    required this.min,
    required this.max,
    this.currency = 'trieu',
  });
  
  String get displayText {
    if (min == max) {
      return '${min.toStringAsFixed(0)} $currency';
    }
    return '${min.toStringAsFixed(0)}-${max.toStringAsFixed(0)} $currency';
  }
}

// Sample data
class JobData {
  static List<JobModel> getSampleJobs() {
    return [
      JobModel(
        id: '1',
        title: 'Flutter Developer Intern',
        companyName: 'TechViet Solutions',
        location: 'Quận 1, TP.HCM',
        jobType: 'Internship',
        salary: SalaryRange(min: 5, max: 8),
        description: 'Chúng tôi đang tìm kiếm sinh viên năng động, đam mê lập trình mobile để tham gia team phát triển ứng dụng Flutter. Bạn sẽ được làm việc với dự án thực tế và học hỏi từ senior developers.',
        requirements: [
          'Sinh viên năm 3, 4 ngành CNTT',
          'Có kiến thức cơ bản về Flutter/Dart',
          'Biết sử dụng Git',
          'Có khả năng làm việc nhóm',
        ],
        responsibilities: [
          'Phát triển tính năng mới cho ứng dụng mobile',
          'Fix bugs và optimize performance',
          'Viết unit tests',
          'Code review',
        ],
        skills: ['Flutter', 'Dart', 'Firebase', 'Git'],
        postedDate: DateTime.now().subtract(const Duration(hours: 2)),
        applicantCount: 15,
        isRemote: true,
        matchScore: 92,
        matchedSkills: ['Flutter', 'Firebase', 'Git'],
        missingSkills: ['CI/CD'],
      ),
      JobModel(
        id: '2',
        title: 'Marketing Intern - Content Creator',
        companyName: 'Digital Marketing Agency',
        location: 'Quận 3, TP.HCM',
        jobType: 'Part-time',
        salary: SalaryRange(min: 3, max: 5),
        description: 'Tìm kiếm sinh viên năng động có đam mê với Marketing, Social Media. Công việc bao gồm viết content, quản lý fanpage, và hỗ trợ các chiến dịch marketing.',
        requirements: [
          'Sinh viên Marketing, Truyền thông',
          'Có khả năng viết content tốt',
          'Sáng tạo, nhiệt huyết',
          'Biết sử dụng Canva/Photoshop',
        ],
        responsibilities: [
          'Viết content cho social media',
          'Quản lý fanpage',
          'Lên kế hoạch content',
          'Phân tích insights',
        ],
        skills: ['Content Writing', 'Social Media', 'Canva', 'SEO'],
        postedDate: DateTime.now().subtract(const Duration(hours: 5)),
        applicantCount: 28,
        matchScore: 78,
        matchedSkills: ['Content Writing', 'Social Media'],
        missingSkills: ['SEO', 'Google Ads'],
      ),
      JobModel(
        id: '3',
        title: 'UI/UX Designer - Part-time',
        companyName: 'Creative Studio',
        location: 'Quận Bình Thạnh, TP.HCM',
        jobType: 'Part-time',
        salary: SalaryRange(min: 6, max: 10),
        description: 'Cơ hội tuyệt vời cho sinh viên ngành Thiết kế. Làm việc với các dự án startup, thiết kế giao diện web/app hiện đại. Thời gian linh hoạt, phù hợp lịch học.',
        requirements: [
          'Sinh viên Thiết kế đồ họa, CNTT',
          'Thành thạo Figma/Adobe XD',
          'Có portfolio cá nhân',
          'Hiểu về UX principles',
        ],
        responsibilities: [
          'Thiết kế UI cho web/mobile app',
          'Tạo wireframe và prototype',
          'Design system',
          'Collaborate với developers',
        ],
        skills: ['Figma', 'Adobe XD', 'UI Design', 'UX Research'],
        postedDate: DateTime.now().subtract(const Duration(days: 1)),
        applicantCount: 42,
        isHybrid: true,
        matchScore: 85,
        matchedSkills: ['Figma', 'UI Design'],
        missingSkills: ['User Research'],
      ),
      JobModel(
        id: '4',
        title: 'Data Analyst Intern',
        companyName: 'FinTech Startup',
        location: 'Quận 7, TP.HCM',
        jobType: 'Internship',
        salary: SalaryRange(min: 4, max: 7),
        description: 'Làm việc với Big Data, phân tích insights từ dữ liệu khách hàng. Yêu cầu biết Python, SQL, có tư duy logic tốt. Được training từ senior analysts.',
        requirements: [
          'Sinh viên CNTT, Toán, Thống kê',
          'Biết Python, SQL cơ bản',
          'Có kiến thức về statistics',
          'Tư duy logic tốt',
        ],
        responsibilities: [
          'Phân tích dữ liệu khách hàng',
          'Tạo reports và dashboards',
          'Data cleaning',
          'Support business decisions',
        ],
        skills: ['Python', 'SQL', 'Excel', 'Power BI'],
        postedDate: DateTime.now().subtract(const Duration(days: 2)),
        applicantCount: 35,
        matchScore: 88,
        matchedSkills: ['Python', 'SQL', 'Excel'],
        missingSkills: ['Power BI'],
      ),
    ];
  }
}
