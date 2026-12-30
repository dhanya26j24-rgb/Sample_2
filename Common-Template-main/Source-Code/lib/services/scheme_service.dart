import '../models/scheme_model.dart';

class SchemeService {
  List<SchemeModel> getSampleSchemes() {
    return const [
      SchemeModel(
        id: 'sch-01',
        title: 'Digital Citizen Scholarship Scheme',
        department: 'Department of Higher Education',
        overview:
            'Financial assistance program supporting meritorious students pursuing undergraduate and postgraduate studies in recognized institutions.',
        eligibility: [
          'Resident citizen enrolled in a recognized institution.',
          'Minimum 75% marks in the previous qualifying examination.',
          'Annual family income below ₹5,00,000.',
        ],
        benefits: [
          'Annual tuition fee grant up to ₹50,000.',
          'Book and digital learning allowance of ₹5,000 per year.',
          'Direct Benefit Transfer (DBT) to the student bank account.',
        ],
        requiredDocuments: [
          'Aadhaar / Government Photo ID',
          'Latest Academic Marksheet',
          'Income Certificate',
          'Bank Passbook Copy',
          'Bonafide Student Certificate',
        ],
        applicationSteps: [
          'Register or log in on the official scholarship portal.',
          'Complete the online application form with personal and academic details.',
          'Upload scanned copies of all required documents.',
          'Submit the application and save the acknowledgement number.',
        ],
        importantDates: [
          'Applications Open: January 15, 2027',
          'Submission Deadline: March 31, 2027',
          'Verification Window: April 1 – April 30, 2027',
        ],
        officialLink: 'https://scholarships.gov.in',
      ),
    ];
  }
}
