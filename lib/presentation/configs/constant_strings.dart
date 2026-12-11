import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:khaled_fouad/data/model/certificate.dart';
import 'package:khaled_fouad/data/model/experience.dart';
import 'package:khaled_fouad/data/model/project_info.dart';
import 'package:khaled_fouad/data/model/quote.dart';
import 'package:khaled_fouad/data/model/route_model.dart';
import 'package:khaled_fouad/data/model/showcase_project.dart';
import 'package:khaled_fouad/data/model/social_media.dart';
import 'package:khaled_fouad/data/portfolio_projects.dart';
import 'package:khaled_fouad/presentation/configs/configs.dart';
import 'package:khaled_fouad/presentation/route/routes.dart';

/// constant strings are prefixed with [ks]
const String ksFontFamily = "Poppins";

const String ksFlutterDeveloperAnd = "Software Tester";
const String ksAiMlEnthusiast = "Manual, API & Automation";
const String ksAiEnthusiast = "a software tester";
const String ksTechNerd = "curious about quality";
const String ksFlutterDev = "a Flutter developer";
const String coffeeAddict = "coffee addict";
const String ksIntrovert = "a problem solver";
const String ksIm = "I'm";
const String ksIntro = """
I test workflows, APIs and applications with clear scenarios and actionable defect reports. My development background helps me understand how systems behave and where they can fail.
  """;
const String ksSeeMyWork = "See my work";
const String ksBrowseProjects = "Browse My Projects";
const String ksWhatElse = "Testing projects and applications I've built.";
const String ksSayHello = "Just say Hello to collaborate!";
const String ksHome = "Home";
const String ksAbout = "About";
const String ksExperience = "My Experience";
const String ksCertificates = "Certificates";
const String ksProject = "My Projects";
const String ksViewProject = "View Project";
const String ksCraftedWithLove = "Crafted with Love";
const String ksRecentProjects = "Selected work";
const String ksCraftedProjects = 'From test design to business applications';
// const String ksContact = "Contact Me";
const String ksAboutMe = "About Me";
const String ksBgStory = "Background Story";
const String ksTools = "Tools & Technology";
const String ksAllAboutMe = "All About Me";
const String ksGithub = "Github";
const String ksLinkedIn = "LinkedIn";
const String ksDiscord = "Discord";
const String ksSendMessage = 'Send Message';

const String ksSlash = "/";
const String ksLetsWork = "Let's work together!";
const String ksFreelanceAvailability = "Let's talk software quality";
const String ksContactInfo = "- Contact Info";
const String ksWorkEmail = "khaledfouad687@gmail.com";
const String ksWorkPhone = "+201204301549";
const String ksCreditTo = "- Big Thanks";
const String ksDavidCobbina = "Ye Lwin Oo";
// const String ksDavidCobbinaWebsite = "https://davidcobbina.com/";
// const String ksJuliusG = "Design by Julius G";
// const String ksJuliusGWebsite =
//     "https://www.behance.net/gallery/63574251/Personal-Portfolio-Website-Design";
const String ksBuildUsing = "Build using ";
const String ksWithMuch = " with much ";
const String ksCC = "© 2026 Khaled Fouad";
const String ksYoung = "There is no power nor strength except with God";
const String ksNobody = "Quality in every workflow";
const String ksSpecialization =
    "I focus on manual, API, performance and automation testing, with practical experience in gold e-commerce platforms, ERP dashboards and banking workflows, alongside a background in Flutter development.";
const String ksWhoAmI = 'Who Am I?';
const String ksWhatILove = "What I Love To Do";
const String ksBriefAboutMe =
    "I'm Khaled Fouad, a Software Tester based in Cairo. I turn requirements into test scenarios, investigate defects and validate fixes across web, mobile and API workflows.";
const String ksMyLife =
    "I graduated from Ain Shams University with a Bachelor of Computer and Information Science (2019–2023). My graduation project was graded Excellent, and I have completed military service.";
const String ksProfession =
    "I currently work as a Software Tester at Meras Global co., testing gold e-commerce platforms and ERP dashboards, including API and performance testing. My previous experience includes FAB Misr banking workflows at Valleysoft, BDD automation support at Areeb Technology and hands-on training at NTI.";

const String ksMyTools =
    "My toolkit supports test design, API validation, defect investigation and automation. ";
const String ksWeapon = "Testing with ";
const String ksFlutter = "Java, SQL and Postman";

const String ksMobile = 'Manual & API testing';
const String ksWebAndOther = 'Automation & development';
final List<String> ksMobileTech = [
  'Test design',
  'Regression testing',
  'Postman',
  'Jira',
  'SQL',
  'UAT support'
];
final List<String> ksWebTech = [
  'Java',
  'Selenium',
  'TestNG',
  'Cucumber',
  'Gherkin',
  'JMeter basics',
];
final List<String> ksotherWebTech = [
  'Ruby',
  'Git / GitHub',
  'CI/CD exposure',
  'Flutter / Dart',
];
const String ksCoding = "Software Engineering";
const String ksCodingMobile = "Software\nEngineering";
const String ksCoffee = "Coffee";
const String ksReading = "Reading";
const String ksMovie = "Movies";
const String ksExplore = "Exploring more...";
const String ksExploreMobile = "Exploring\nmore...";

final List<RouteModel> ksMenu = [
  RouteModel(label: ksHome, route: Routes.home),
  RouteModel(label: ksProject, route: Routes.projects),
  RouteModel(label: ksExperience, route: Routes.experience),
  RouteModel(label: ksCertificates, route: Routes.certificates),
  RouteModel(label: ksAbout, route: Routes.about),
  // RouteModel(label: ksContact, route: Routes.contact),
];

// const String ksAwardsAndActivities = "Awards & Activities";
// const String ksAward = "Award I've won";
// const String ksAwardName = "Design Award by WIT (Web Innovative Talent Award)";
// const String ksAwardLink = "https://witaward.com/result/2020";
// const String ksAwardDetails = """
// - The biggest web development contest in Myanmar ( collaboration with Japan )
// - This project aims for foreigners and Myanmar citizens who are enthusiastic about Myanmar culture, cuisine, handicrafts and who want to pay a visit to famous places in Myanmar and who want to enhance their knowledge about various ethnic groups in Myanmar.
// """;
// const String ksActivities = "Activities I've joined";
// final List<Activity> ksActivityList = [
//   Activity(
//     title: ksAward,
//     name: ksAwardName,
//     icon: kiTrophy,
//     details: ksAwardDetails,
//     link: ksAwardLink,
//   ),
//   Activity(
//     title: ksActivities,
//     name:
//         "TFI SCALE Program (Temasek Foundation International Specialists' Community Action andLeadership Exchange Program - Singapore)",
//     icon: kiActivity,
//     details:
//         "This is a five-week Exchange Program with Singapore Polytechnic ( 3-weeks in Singapore and 2-weeks in Myanmar Learnt data analytics, design thinking and co-operation skills and applied them on the Coffee Farm Project",
//   ),
//   Activity(
//     name:
//         "JST Japan-Asia Youth Program (Sakura Science Exchange Program - Japan)",
//     icon: kiActivity,
//     details:
//         "This is a 9-days Exchange Program at Miyakonojo College, Miyazaki, Japan\nLearnt basic IOT and made the POINT Traffic Control System ( Traffic lights control system with extended functionalities such as alerts when driver recklessly drive while red light is on )",
//   ),
// ];

final List<Experience> ksExperiences = [
  Experience(
    company: 'Meras Global co.',
    position: 'Software Tester',
    startDate: DateTime(2026, 10),
    endDate: null,
    responsibilities: [
      'Test e-commerce platforms for selling gold and ERP dashboards.',
      'Perform API testing for the applications and their services.',
      'Perform performance testing to assess application responsiveness and stability.',
    ],
  ),
  Experience(
    company: 'Areeb Technology',
    position: 'Software Testing Intern · Hybrid',
    startDate: DateTime(2026, 3),
    endDate: DateTime(2026, 6),
    responsibilities: [
      'Wrote and maintained BDD test scenarios using Cucumber and Gherkin for workflow validation.',
      'Contributed to Ruby test automation activities and script maintenance.',
      'Used Git for collaboration and gained practical exposure to CI/CD validation.',
    ],
  ),
  Experience(
    company: 'Valleysoft | Center of Excellence',
    position: 'Software Tester (QC Engineer Intern)',
    startDate: DateTime(2026, 1),
    endDate: DateTime(2026, 2),
    responsibilities: [
      'Executed manual functional and system testing for FAB Misr banking process automation.',
      'Tested SME Loan and Account Opening journeys, including positive, negative, boundary and role-based scenarios.',
      'Validated UI rules, workflow transitions and data integrity in a BPM-oriented environment.',
      'Reported and tracked defects in Jira with reproduction steps, severity, priority and business impact.',
    ],
  ),
  Experience(
    company: 'National Telecommunication Institute (NTI)',
    position: 'Software Testing Scholarship Trainee',
    startDate: DateTime(2025, 10),
    endDate: DateTime(2026, 1),
    responsibilities: [
      'Practiced ISTQB-aligned test design, test data preparation, execution and defect reporting.',
      'Performed API testing with Postman and basic UI automation with Selenium and TestNG.',
      'Gained exposure to performance testing basics with JMeter.',
    ],
  ),
  Experience(
    company: 'Freelance',
    position: 'Flutter Developer & QC',
    type: JobType.remote,
    startDate: DateTime(2025, 4),
    endDate: DateTime(2025, 10),
    responsibilities: [
      'Built and delivered cross-platform web and mobile applications.',
      'Designed and executed functional, UI and regression test cases before delivery.',
      'Reported defects and re-tested fixes to validate application stability.',
    ],
  ),
  Experience(
    company: 'EraaSoft',
    position: 'Flutter Developer Intern',
    startDate: DateTime(2023, 9),
    endDate: DateTime(2023, 12),
    responsibilities: [
      'Built cross-platform applications using reusable widgets and structured state management.',
      'Integrated REST APIs and collaborated using GitHub, code reviews and Agile sprint activities.',
    ],
  ),
];
final List<Certificate> ksCertificateList = [
  Certificate(
    name: "QC Internship — Certificate of Appreciation (Areeb Technology)",
    image: kaAreebCerti,
    link: "",
  ),
  Certificate(
    name: "Software Testing Engineer — Digital Egypt Youth (NTI)",
    image: kaNtiCerti,
    link: "",
  ),
  Certificate(
    name: "Flutter Diploma (Amit)",
    image: kaAmitCerti,
    link: "",
  ),

  Certificate(
    name: "UX NanoDegree (Udacity)",
    image: kaUxCerti,
    link: "",
  ),
  Certificate(
    name: "Flutter Workshop (Orange Digital Center)",
    image: kaOdcCerti,
    link: "",
  ),
  Certificate(
    name: "Machine Learning Summer Training (ASU)",
    image: kaMachineLearningCerti,
    link: "",
  ),
  // Certificate(
  //   name: "TF SCALE Leadership Exchange Program",
  //   image: kaTMESEKCerti,
  //   link: "",
  // ),
];

const String _nikolaTesla = "Nikola Tesla";
const String _kentBeck = "Kent Beck";
const String _linusTorvalds = "Linus Torvalds";
const String _donaldKnuth = "Donald Knuth";
const String _albertEinstein = "Albert Einstein";
const String _alanTuring = "Alan Turing";
const String _johnLennon = "John Lennon";
const String _steveJobs = "Steve Jobs";
const String _kurtCobain = "Kurt Cobain";
const String _jamesClear = "James Clear";
final List<Quote> ksQuotes = [
  Quote(
    name:
        "Our virtues and our failings are inseparable, like force and matter. When they separate, man is no more.",
    author: _nikolaTesla,
  ),
  Quote(
    name:
        "I’m not a great programmer. I’m just a good programmer with great habits.",
    author: _kentBeck,
  ),
  Quote(
    name: "I'm generally a very pragmatic person: that which works, works.",
    author: _linusTorvalds,
  ),
  Quote(
    name: "Premature optimization is the root of all evil.",
    author: _donaldKnuth,
  ),
  Quote(
    name:
        "Everyday life is like programming, I guess. If you love something you can put beauty into it.",
    author: _donaldKnuth,
  ),
  Quote(
    name: "A person who never made a mistake never tried anything new.",
    author: _albertEinstein,
  ),
  Quote(
    name: "I have no special talent. I am only passionately curious.",
    author: _albertEinstein,
  ),
  Quote(
    name:
        "Sometimes it is the people who no one imagines anything of who do the things that no one can imagine.",
    author: _alanTuring,
  ),
  Quote(
    name: "Life is what happens when you're busy making other plans.",
    author: _johnLennon,
  ),
  Quote(
    name: "The duty of youth is to challenge corruption.",
    author: _kurtCobain,
  ),
  Quote(
    name: "Stay hungry, stay foolish.",
    author: _steveJobs,
  ),
  Quote(
    name: "It's hard to build momentum if you're dividing your attention.",
    author: _jamesClear,
  ),
  Quote(
    name: "Deconstruction creates knowledge. Recombination creates value.",
    author: _jamesClear,
  ),
];

const String ksFacebookLink =
    'https://www.facebook.com/profile.php?id=100009032951419';
const String ksGithubLink = 'https://github.com/KhaledFouad';
const String ksLinkedInLink =
    'https://www.linkedin.com/in/khaled-fouad-870508243/';
final List<SocialMedia> ksSocialMedia = [
  SocialMedia(
    link: ksFacebookLink,
    icon: FaIcon(
      FontAwesomeIcons.facebook,
      color: kSecondary,
      size: s18,
    ),
  ),
  SocialMedia(
    link: ksGithubLink,
    icon: FaIcon(
      FontAwesomeIcons.github,
      color: kSecondary,
      size: s18,
    ),
  ),
  SocialMedia(
    link: ksLinkedInLink,
    icon: FaIcon(
      FontAwesomeIcons.linkedin,
      color: kSecondary,
      size: s18,
    ),
  ),
  // SocialMedia(
  //   link: ksMediumLink,
  //   icon: FaIcon(
  //     FontAwesomeIcons.medium,
  //     color: kSecondary,
  //     size: s18,
  //   ),
  // ),
  // SocialMedia(
  //   link: ksStackoverflowLink,
  //   icon: FaIcon(
  //     FontAwesomeIcons.stackOverflow,
  //     color: kSecondary,
  //     size: s18,
  //   ),
  // ),
  // SocialMedia(
  //   link: ksDiscordLink,
  //   icon: FaIcon(
  //     FontAwesomeIcons.discord,
  //     color: kSecondary,
  //     size: s18,
  //   ),
  // ),
];

const String _FLUTTER = 'Flutter';
const String _DART = 'Dart';
// const String _HTML = 'Html';
// const String _CSS = 'Css';
// const String _JAVASCRIPT = 'Javascript';
// const String _GRAPHQL = "GraphQL";
const String _ME = 'Khaled Fouad';

const String _ANDROID = 'Android';
const String _IOS = 'Ios';
const String _WINDOWS = 'Windows';
const String _WEB = 'Web';
final List<ShowcaseProject> ksShowcaseProjects = [
  ...portfolioProjects,
  ShowcaseProject(
    title: 'Vcare',
    image: kaVcare,
    shortDescription:
        "Flutter app for booking appointments with healthcare providers",
    description: """
        Vcare is A comprehensive healthcare app developed with Flutter for all your medical needs. It's features:
          - Search for doctors in various fields
          - Booking appoinments
        """,
    link: ProjectInfo(
      icon: kiLink,
      label: "Project Links",
      isLink: true,
      contents: [
        "https://github.com/KhaledFouad/Vcare",
      ],
    ),
    heroTag: 'Vcare',
    tags: ProjectInfo(
      icon: kiTag,
      label: 'Tags',
      isTag: true,
      contents: [
        'app',
        _FLUTTER.toLowerCase(),
        _DART.toLowerCase(),
        'state management',
        'API (Dio)'
            'Bloc (Cubit)'
            'MVVM architecture'
            'animation'
      ],
    ),
    tech: ProjectInfo(
      icon: kiChip,
      label: 'Tools & Technologies',
      contents: [
        _FLUTTER.toUpperCase(),
        _DART.toUpperCase(),
      ],
    ),
    author: ProjectInfo(
      icon: kiPerson,
      label: 'Developer',
      contents: [
        _ME,
      ],
    ),
    platform: ProjectInfo(
      icon: kiLaptop,
      label: 'Available Platforms',
      contents: [
        _ANDROID,
        _IOS,
        _WINDOWS,
      ],
    ),
  ),
  ShowcaseProject(
    title: 'ketaby',
    image: kaKetaby,
    shortDescription:
        "a book browsing, searching, purchasing, and Wishlist management Flutter app",
    description: """
        A versatile book app built with Flutter. It provides 4 things:
          1. searching for books
          2. purchasing Books
          3. add books to wishlist 
          4. manage wishlist
        """,
    link: ProjectInfo(
      icon: kiLink,
      label: "Project Links",
      isLink: true,
      contents: [
        "https://github.com/KhaledFouad/ketaby",
      ],
    ),
    heroTag: 'Ketaby',
    tags: ProjectInfo(
      icon: kiTag,
      label: 'Tags',
      isTag: true,
      contents: [
        'app',
        _FLUTTER.toLowerCase(),
        _DART.toLowerCase(),
        'state management',
        'API (Dio)'
            'Bloc (Cubit)'
            'MVVM architecture'
            'animation'
            'dependency injection'
      ],
    ),
    tech: ProjectInfo(
      icon: kiChip,
      label: 'Tools & Technologies',
      contents: [
        _DART.toUpperCase(),
        _FLUTTER.toUpperCase(),
      ],
    ),
    author: ProjectInfo(
      icon: kiPerson,
      label: 'Developer',
      contents: [
        _ME,
      ],
    ),
    platform: ProjectInfo(
      icon: kiLaptop,
      label: 'Available Platforms',
      contents: [
        _ANDROID,
        _IOS,
        _WEB,
      ],
    ),
  ),
  ShowcaseProject(
    title: 'JOBSQUE',
    image: kaJOBSQUE,
    shortDescription:
        "Flutter app which used for browsing and applying to job listings.",
    description: """
        Job finder application. It provides these features :
        - allows the user to browse available jobs provided by companies
        - Users can apply for any available jobs
        - Users can save interesting job listings for later review
        - initiate conversations or respond to messages from potential employers.
        """,
    link: ProjectInfo(
        icon: kiLink,
        label: "Project Links",
        isLink: true,
        contents: [
          "https://github.com/KhaledFouad/JOBSQUE",
        ]),
    heroTag: 'JOBSQUE',
    tags: ProjectInfo(
      icon: kiTag,
      label: 'Tags',
      isTag: true,
      contents: [
        'app',
        _FLUTTER.toLowerCase(),
        _DART.toLowerCase(),
        'state management',
        'API (Dio)'
            'Bloc (Cubit)'
            'MVVM architecture'
            'animation'
      ],
    ),
    tech: ProjectInfo(
      icon: kiChip,
      label: 'Tools & Technologies',
      contents: [
        _DART.toUpperCase(),
        _FLUTTER.toUpperCase(),
      ],
    ),
    author: ProjectInfo(
      icon: kiPerson,
      label: 'Developer',
      contents: [
        _ME,
      ],
    ),
    platform: ProjectInfo(
      icon: kiLaptop,
      label: 'Available Platforms',
      contents: [
        _ANDROID,
        _IOS,
        _WEB,
      ],
    ),
  ),
  ShowcaseProject(
    title: 'Tasks App',
    image: kaTasks,
    shortDescription:
        "A Flutter-powered app for efficient task management and organization.",
    description: """
        Tasks App is a personal management app that includes four parts :
          - taks Managmets
          - To-Do List
          - streamline daily tasks
          - Account Control
        """,
    link: ProjectInfo(
        icon: kiLink,
        label: "Project Links",
        isLink: true,
        contents: [
          "https://github.com/KhaledFouad/tasks_app",
        ]),
    heroTag: 'Tasks App',
    tags: ProjectInfo(
      icon: kiTag,
      label: 'Tags',
      isTag: true,
      contents: [
        'app',
        _FLUTTER.toLowerCase(),
        _DART.toLowerCase(),
        'tasks',
        'to-do',
      ],
    ),
    tech: ProjectInfo(
      icon: kiChip,
      label: 'Tools & Technologies',
      contents: [
        _FLUTTER.toUpperCase(),
        _DART.toUpperCase(),
        'state management',
        'API (Dio)'
            'Bloc (Cubit)'
            'MVVM architecture'
            'animation'
      ],
    ),
    author: ProjectInfo(
      icon: kiPerson,
      label: 'Developer',
      contents: [
        _ME,
      ],
    ),
    platform: ProjectInfo(
      icon: kiLaptop,
      label: 'Available Platforms',
      contents: [_ANDROID, _IOS, _WEB],
    ),
  ),
  ShowcaseProject(
    title: 'AD Detection',
    image: kaBrain,
    shortDescription:
        "an Alzheimer’s disease detection app using Flutter, leveraging an object detection API for accurate analysis.",
    description: """
        Alzheimer's Disease Detection application using YOLOv5 and Flutter.
        Users can upload the brain CT image then disease location and stage will be shown.
        """,
    link: ProjectInfo(
      icon: kiLink,
      label: "Project Links",
      isLink: true,
      contents: [
        "https://github.com/KhaledFouad/AD-Detection",
      ],
    ),
    heroTag: 'AD Detection',
    tags: ProjectInfo(
      icon: kiTag,
      label: 'Tags',
      isTag: true,
      contents: [
        'app',
        _FLUTTER.toLowerCase(),
        _DART.toLowerCase(),
        'api',
        'animation',
      ],
    ),
    tech: ProjectInfo(
      icon: kiChip,
      label: 'Tools & Technologies',
      contents: [
        _FLUTTER.toUpperCase(),
        _DART.toUpperCase(),
        'YOLO v5',
        'RoboFlow'
      ],
    ),
    author: ProjectInfo(
      icon: kiPerson,
      label: 'Developer',
      contents: [
        _ME,
      ],
    ),
    platform: ProjectInfo(
      icon: kiLaptop,
      label: 'Available Platforms',
      contents: [
        _ANDROID,
        _IOS,
        _WEB,
      ],
    ),
  ),
];
