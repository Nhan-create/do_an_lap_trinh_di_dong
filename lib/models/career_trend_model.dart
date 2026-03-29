import 'job_model.dart';

class CareerTrendModel {
  final String id;
  final String industry;
  final String jobTitle;
  final double growthRate; // Percentage
  final int totalJobPostings;
  final SalaryRange salaryRange;
  final List<SkillDemand> topSkills;
  final String demandLevel; // HIGH, MEDIUM, LOW
  
  CareerTrendModel({
    required this.id,
    required this.industry,
    required this.jobTitle,
    required this.growthRate,
    required this.totalJobPostings,
    required this.salaryRange,
    required this.topSkills,
    required this.demandLevel,
  });
}

class SkillDemand {
  final String skillName;
  final double demandPercent;
  
  SkillDemand({
    required this.skillName,
    required this.demandPercent,
  });
}

// Sample data
class CareerTrendData {
  static List<CareerTrendModel> getTrends() {
    return [
      CareerTrendModel(
        id: '1',
        industry: 'Cong nghe thong tin',
        jobTitle: 'Mobile Developer',
        growthRate: 45.5,
        totalJobPostings: 1250,
        salaryRange: SalaryRange(min: 8, max: 25),
        topSkills: [
          SkillDemand(skillName: 'Flutter/React Native', demandPercent: 85),
          SkillDemand(skillName: 'Firebase', demandPercent: 72),
          SkillDemand(skillName: 'RESTful API', demandPercent: 68),
          SkillDemand(skillName: 'Git', demandPercent: 90),
        ],
        demandLevel: 'HIGH',
      ),
      CareerTrendModel(
        id: '2',
        industry: 'Marketing',
        jobTitle: 'Digital Marketing Specialist',
        growthRate: 38.2,
        totalJobPostings: 980,
        salaryRange: SalaryRange(min: 5, max: 18),
        topSkills: [
          SkillDemand(skillName: 'SEO/SEM', demandPercent: 88),
          SkillDemand(skillName: 'Google Analytics', demandPercent: 76),
          SkillDemand(skillName: 'Content Marketing', demandPercent: 82),
          SkillDemand(skillName: 'Social Media', demandPercent: 95),
        ],
        demandLevel: 'HIGH',
      ),
      CareerTrendModel(
        id: '3',
        industry: 'Thiet ke',
        jobTitle: 'UI/UX Designer',
        growthRate: 42.1,
        totalJobPostings: 750,
        salaryRange: SalaryRange(min: 6, max: 20),
        topSkills: [
          SkillDemand(skillName: 'Figma', demandPercent: 92),
          SkillDemand(skillName: 'Adobe XD', demandPercent: 65),
          SkillDemand(skillName: 'User Research', demandPercent: 58),
          SkillDemand(skillName: 'Prototyping', demandPercent: 70),
        ],
        demandLevel: 'MEDIUM',
      ),
      CareerTrendModel(
        id: '4',
        industry: 'Phan tich du lieu',
        jobTitle: 'Data Analyst',
        growthRate: 51.3,
        totalJobPostings: 890,
        salaryRange: SalaryRange(min: 7, max: 22),
        topSkills: [
          SkillDemand(skillName: 'Python', demandPercent: 87),
          SkillDemand(skillName: 'SQL', demandPercent: 95),
          SkillDemand(skillName: 'Excel', demandPercent: 78),
          SkillDemand(skillName: 'Power BI', demandPercent: 68),
        ],
        demandLevel: 'HIGH',
      ),
      CareerTrendModel(
        id: '5',
        industry: 'Kinh doanh',
        jobTitle: 'Business Development',
        growthRate: 28.5,
        totalJobPostings: 650,
        salaryRange: SalaryRange(min: 5, max: 15),
        topSkills: [
          SkillDemand(skillName: 'Negotiation', demandPercent: 82),
          SkillDemand(skillName: 'CRM Software', demandPercent: 65),
          SkillDemand(skillName: 'Market Research', demandPercent: 58),
          SkillDemand(skillName: 'Communication', demandPercent: 92),
        ],
        demandLevel: 'MEDIUM',
      ),
    ];
  }
  
  static Map<String, List<double>> getGrowthChartData() {
    return {
      'IT': [15, 18, 22, 28, 35, 45],
      'Marketing': [12, 15, 19, 25, 32, 38],
      'Design': [10, 14, 18, 24, 32, 42],
      'Data': [8, 12, 18, 28, 40, 51],
    };
  }
}
