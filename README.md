# Lab L2 - 67118687

Flutter grade calculation and responsive result cards. No extra runtime packages.

## Run

```sh
flutter pub get
flutter run -d chrome
```

## Verify

```sh
flutter analyze
flutter test
```

32 tests cover grade boundaries, invalid scores, Student, averages, responsive layout and the intentional missing-Expanded experiment. The intentional overflow is caught by its test; production ResultCard retains Expanded.

Portrait: 412 x 844. Landscape: 844 x 412. LayoutBuilder selects Row when available width > 600; otherwise Column. Portrait scrolls if needed.

The course uses package:flutter/material.dart. Flutter 3.50 marks it deprecated, so that import alone has a compatibility suppression; no Material package is added. The submission sources remain compatible with the course style. The generated project currently specifies Dart ^3.14.0.

The original L2 starter and worksheet section 4 were unavailable. Read the answers disclosure and compare with the original worksheet before submitting.

## Submission

Attach the five ID-prefixed files separately and add the pushed repository URL. Keep lib/main.dart and lib/grade.dart named normally inside the project; the prefixed Dart files are submission copies.

