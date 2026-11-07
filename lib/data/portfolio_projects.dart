import 'package:flutter/material.dart';
import 'model/project_info.dart';
import 'model/showcase_project.dart';

ShowcaseProject _project({
  required String title,
  required String id,
  required String summary,
  required String description,
  required List<String> tools,
  required List<String> tags,
  String image = '',
  String? url,
  bool testing = true,
  List<ProjectScreenshot> screenshots = const [],
  List<ProjectSection> sections = const [],
}) =>
    ShowcaseProject(
      title: title,
      heroTag: id,
      image: image,
      shortDescription: summary,
      description: description,
      isTesting: testing,
      screenshots: screenshots,
      sections: sections,
      link: ProjectInfo(
          icon: Icons.open_in_new,
          label: 'Project resources',
          isLink: true,
          contents: [if (url != null) url]),
      tags: ProjectInfo(
          icon: Icons.tag, label: 'Focus', isTag: true, contents: tags),
      tech: ProjectInfo(
          icon: Icons.code, label: 'Tools & technologies', contents: tools),
      author: ProjectInfo(
          icon: Icons.person_outline,
          label: 'Portfolio by',
          contents: ['Khaled Fouad']),
      platform: ProjectInfo(
          icon: Icons.devices,
          label: 'Environment',
          contents: [
            testing ? 'Web / API / Database' : 'Android administration app'
          ]),
    );

final List<ShowcaseProject> portfolioProjects = [
  _project(
    title: 'El Fouad Admin',
    id: 'el-fouad-admin',
    testing: false,
    summary:
        'Arabic coffee business management: inventory, recipes, roasting, sales and supply planning.',
    image: 'assets/images/projects/elfouad/inventory-demo.png',
    description:
        'An Arabic, right-to-left administration app for El Fouad coffee operations. It brings stock control, products and recipes, green coffee and roasting, sales statistics, expenses and supply workflows into one place. Explore the app screens below alongside the business rules that matter when testing the system.',
    tools: [
      'Flutter',
      'Dart',
      'BLoC / Cubit',
      'Firebase Auth',
      'Cloud Firestore',
      'FCM',
      'Supabase Storage',
      'PDF / Excel'
    ],
    tags: [
      'Business application',
      'Inventory',
      'Arabic / RTL',
      'QA test design'
    ],
    screenshots: const [
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/inventory-demo.png',
          title: 'Inventory & low-stock visibility',
          caption:
              'Original app interface rendered locally with fictional demo data. Shows stock in grams, selling and cost prices, profit margins and minimum-stock thresholds.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/stocktake-demo.png',
          title: 'Stocktaking & quantity reconciliation',
          caption:
              'Original stocktaking interface with fictional inventory. Administrators can compare recorded quantities with physical counts and enter actual stock values.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/inventory-log-demo.png',
          title: 'Inventory adjustment history',
          caption:
              'Original app interface with fictional change records. Before-and-after values make stock, price and minimum-threshold adjustments traceable.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/products-demo.png',
          title: 'Product & drink management',
          caption:
              'Original product screen with fictional espresso, Turkish coffee and latte entries, showing selling prices, costs and product management controls.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/recipes-demo.png',
          title: 'Blend recipes & ingredient ratios',
          caption:
              'Original recipes interface with fictional coffee blends. An expanded recipe shows ingredient percentages, calculated pricing and preparation controls.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/green-coffee-demo.png',
          title: 'Green coffee lots & available stock',
          caption:
              'Original app interface with fictional green coffee lots. The overview separates available green and roasted quantities before the roasting workflow.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/roasting-demo.png',
          title: 'Roasting batches in progress',
          caption:
              'Original roasting interface with a fictional batch. Tracks input weight and cost while a batch is in progress, with a control to record completion.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/roast-completed-demo.png',
          title: 'Roast output, loss & batch cost',
          caption:
              'Original completed-batch interface with fictional values. Compares input with actual roasted output and displays weight loss, percentage loss and batch cost details.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/supply-demo.png',
          title: 'Wholesale supply & invoice history',
          caption:
              'Original supply history with fictional customers and invoices. Shows discounts, payment status, cost and profit, with invoice export and management controls.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/expenses-demo.png',
          title: 'Expense tracking',
          caption:
              'Original app interface with fictional demo expenses. Monthly totals, categories and individual entries help administrators track operating costs.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/forecast-demo.png',
          title: 'Coffee supply planning',
          caption:
              'Original app interface rendered with a fictional forecast result. Compares required quantities with available stock and highlights shortages for a 30-day coverage period.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/statistics.png',
          title: 'Sales & operational statistics',
          caption:
              'Actual Arabic interface with monthly period selection, beans and drinks tabs, and sales, cost, profit and expense cards. The selected period in this capture has no sales.'),
      ProjectScreenshot(
          asset: 'assets/images/projects/elfouad/data-recovery.png',
          title: 'Data validation & recovery',
          caption:
              'Actual confirmation dialog explaining incomplete statistics data before a repair. It gives the administrator a clear choice to continue or cancel.'),
    ],
    sections: const [
      ProjectSection('What the app does', [
        'Tracks coffee beans by weight and other inventory by item count, with adjustment history and low-stock alerts.',
        'Separates green and roasted coffee stock, and supports roasting, supply invoices, discounts and PDF output.',
        'Manages products, recipes, ingredients and packaging costs alongside expense receipts.',
        'Shows operational sales, costs, profits and expenses using daily archives and current-day data.',
        'Estimates supply needs from historical demand, available stock, recipes and a chosen coverage period.',
        'Includes notifications, archive restoration and biometric device access.',
      ]),
      ProjectSection('Testing focus', [
        'Inventory integrity: grams versus item counts, stock adjustments, recipe consumption and low-stock thresholds.',
        'Roasting reconciliation: input and output weights, percentage loss, batch cost and the transition from green to roasted stock.',
        'Time boundaries: the 04:00 operational day, month transitions and consistency between archived and live statistics.',
        'Supply planning: missing recipe inputs, nested recipes and insufficient stock.',
        'Financial rules: expenses, invoice discounts, totals and exported documents.',
        'Recovery and access: incomplete summaries, user permissions, offline states and restore flows.',
      ]),
      ProjectSection('Quality documentation', [
        'The project contains a manual test strategy, coverage and traceability matrices, and references to existing automated tests.',
        'Coverage connects business requirements to scenarios for inventory, finance, reporting and recovery workflows.',
      ]),
    ],
  ),
  _project(
      title: 'Noon UI Automation',
      id: 'noon-automation',
      summary:
          'End-to-end guest shopping flows with Page Object Model and data-driven tests.',
      description:
          'A Java UI automation project for Noon.com guest-user journeys. Uses Selenium WebDriver, TestNG and Maven, with Page Object Model, explicit waits and TestNG DataProvider for repeatable test inputs.',
      tools: ['Java', 'Selenium WebDriver', 'TestNG', 'Maven'],
      tags: ['UI automation', 'POM', 'Data-driven testing'],
      url: 'https://github.com/KhaledFouad/Noon_Automation'),
  _project(
      title: 'Spotify API Testing',
      id: 'spotify-api-testing',
      summary:
          'Postman coverage for authentication, response status and JSON schemas.',
      description:
          'A Postman collection for Spotify Web API testing, covering authentication, HTTP status codes and JSON schema validation. Focuses on verifying API responses and documenting expected behavior.',
      tools: ['Postman', 'REST APIs', 'JSON'],
      tags: ['API testing', 'Authentication', 'Schema validation'],
      url: 'https://github.com/KhaledFouad/Spotify-API-testing'),
  _project(
      title: 'Swag Labs UI Automation',
      id: 'swag-labs-automation',
      summary:
          'Java and Selenium tests organized into configurable TestNG suites.',
      description:
          'A Java-based UI automation project built with Selenium, Maven and TestNG. Tests are organized under src, with suite execution managed through TestNG configuration.',
      tools: ['Java', 'Selenium', 'TestNG', 'Maven'],
      tags: ['UI automation', 'Test suites'],
      url: 'https://github.com/KhaledFouad/Swag_Labs'),
  _project(
      title: 'Swagger Petstore API Testing',
      id: 'petstore-api-testing',
      summary: 'Positive and negative scenarios for pets, store and users.',
      description:
          'A Postman testing collection for Swagger Petstore. Includes positive and negative scenarios across pets, store and user endpoints, response validation and defect documentation in Jira.',
      tools: ['Postman', 'Jira', 'REST APIs'],
      tags: ['API testing', 'Negative testing', 'Defect reporting'],
      url: 'https://github.com/KhaledFouad/Swagger-API-Testing-'),
  _project(
      title: 'Banking Loan Database Testing',
      id: 'banking-loan-testing',
      summary:
          '60 SQL test cases and UAT scenarios for loan management workflows.',
      description:
          'Designed a database test plan and executed 60 SQL test cases in MySQL Workbench. Created UAT scenarios covering customer onboarding, loan setup, repayments and late-fee handling.',
      tools: ['SQL', 'MySQL Workbench', 'UAT'],
      tags: ['Database testing', 'Banking workflows', 'Test design'],
      url:
          'https://drive.google.com/drive/folders/1hQUARhwTvsrnhaWD-K400mR1Mp9_t0RT?usp=sharing'),
];
