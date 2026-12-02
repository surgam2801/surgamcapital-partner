import 'models.dart';

class MockRepository {
  const MockRepository();

  List<Lead> get leads => const [
    Lead(
      id: 'LD-101',
      name: 'Aarav Mehta',
      city: 'Pune',
      occupation: 'IT Professional',
      source: 'Referral',
      category: 'Hot',
      score: 92,
      lastActivity: 'Called 30 min ago',
      followUp: 'Due now',
    ),
    Lead(
      id: 'LD-102',
      name: 'Kavita Iyer',
      city: 'Mumbai',
      occupation: 'Doctor',
      source: 'Seminar',
      category: 'Warm',
      score: 76,
      lastActivity: 'WhatsApp yesterday',
      followUp: 'Tomorrow, 11:00 AM',
    ),
    Lead(
      id: 'LD-103',
      name: 'Rohan Deshmukh',
      city: 'Nashik',
      occupation: 'Business Owner',
      source: 'Website',
      category: 'New',
      score: 58,
      lastActivity: 'Form submitted 2d ago',
      followUp: 'Not scheduled',
    ),
  ];

  List<Investor> get investors => const [
    Investor(
      id: 'INV-2041',
      name: 'Ananya Sharma',
      status: 'Active',
      portfolioValue: 1850000,
      sipAmount: 25000,
      xirr: 12.8,
      onboardingStage: 'UPI AutoPay',
    ),
    Investor(
      id: 'INV-2048',
      name: 'Vikram Kapoor',
      status: 'Active',
      portfolioValue: 940000,
      sipAmount: 15000,
      xirr: 9.4,
      onboardingStage: 'First SIP Registration',
    ),
    Investor(
      id: 'INV-2062',
      name: 'Meera Nair',
      status: 'Inactive',
      portfolioValue: 320000,
      sipAmount: 5000,
      xirr: 7.1,
      onboardingStage: 'KYC Verification',
    ),
  ];

  List<TrainingModule> get training => const [
    TrainingModule(
      code: 'EP01',
      title: 'Mutual Fund Types: The Big Picture',
      description: 'Understand the major categories and their core roles.',
      duration: '18 min',
      completed: true,
    ),
    TrainingModule(
      code: 'EP02',
      title: 'Equity Funds: Market-Cap Logic',
      description: 'Learn how market cap influences equity fund portfolios.',
      duration: '24 min',
      completed: false,
    ),
    TrainingModule(
      code: 'EP03',
      title: 'Debt Funds: Duration and Credit',
      description: 'Explore interest-rate and credit-risk concepts.',
      duration: '21 min',
      completed: false,
    ),
    TrainingModule(
      code: 'EP04',
      title: 'Hybrid Funds: Balance Logic',
      description: 'See how equity and debt allocations work together.',
      duration: '16 min',
      completed: false,
    ),
  ];
}
