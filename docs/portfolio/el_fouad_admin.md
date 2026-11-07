# El Fouad Admin portfolio showcase

The portfolio presents the existing Flutter administration app with a Software Testing focus: what the app does, the business rules worth testing, and a gallery of its interfaces. Project content is maintained in `lib/data/portfolio_projects.dart`.

## Screenshot provenance

Assets live in `assets/images/projects/elfouad/`. Eleven images were rendered from the original app's widgets using isolated, fictional fixtures. Their portfolio captions explicitly identify demo data.

| Asset | Coverage |
| --- | --- |
| inventory-demo.png | Stock, selling/cost prices, margins, minimum quantities |
| stocktake-demo.png | Physical counts and stock reconciliation inputs |
| inventory-log-demo.png | Before/after changes to quantities, prices and thresholds |
| products-demo.png | Drink products and management controls |
| recipes-demo.png | Blend ingredients, ratios and pricing |
| green-coffee-demo.png | Green coffee lots and available green/roasted stock |
| roasting-demo.png | A batch in progress, input weight and cost |
| roast-completed-demo.png | Output weight, loss, unit cost, time and temperatures |
| supply-demo.png | Fictional wholesale invoices, discounts, costs and profits |
| expenses-demo.png | Monthly operating expenses and categories |
| forecast-demo.png | Fictional 30-day demand, stock and shortages |
| statistics.png | Existing app capture of statistics, with no sales in the selected period |
| data-recovery.png | Existing app capture of the statistics repair confirmation |

The last two images came from the app repository's existing temporary captures. A supply capture containing customer information was excluded. The demo invoices use fictional customers and DEMO invoice identifiers.

## Capture method

Source: `C:\Flutter\Flutter Projects\elfouad_admin-main`.

Capture workspace: `%TEMP%\codex-elfouad-portfolio-preview`.

The app source and assets were copied into the capture workspace. A Flutter widget-test harness (`test/portfolio_capture_test.dart` in that workspace) renders the actual page widgets at a logical viewport of 430 x 940, exporting PNGs at 2.5 times that size. It supplies fake Firestore data, mock preferences and the app's normal state providers. It does not connect to production services.

Changes made only in the temporary copy inject the fake database into otherwise direct Firestore accesses, bypass the recipes access gate for rendering, and load local Cairo/Tahoma fonts. The original administration project was not modified. The forecast image uses a supplied fictional forecast result; it is not evidence that forecasting calculations were validated.

The capture test passed for all eleven demo views without widget exceptions. These are rendering checks, not verification of the app's business logic, authentication, invoice exports or production integrations. Existing quality documentation is described without claiming its authorship or execution.

## Portfolio behavior

- El Fouad Admin is featured on the home page and in the Applications filter.
- Its detail URL is `/project_details/el-fouad-admin`.
- The gallery uses two columns on desktop and one on smaller screens.
- Selecting a screenshot opens a zoomable viewer with an explicit close control.
- QA projects are available through the Testing filter and link to the supplied repositories/resources.

Production hosting must serve `index.html` for application routes so that direct links and refreshes work with Flutter's path URL strategy.

## Verification

- `flutter build web --release` completed successfully.
- `flutter analyze` reported 23 informational lints, with no errors or warnings.
- Headless Edge checks passed at desktop (1440 x 1000) and mobile (390 x 844) sizes: all 11 projects, Testing/Applications filters, El Fouad detail navigation and refresh, all 13 gallery images, screenshot viewer open/close, back navigation, menu navigation, home project scrolling and unknown-project handling.
- Those browser runs recorded no JavaScript page errors, console errors or failed HTTP responses.
- `git diff --check` passed.
