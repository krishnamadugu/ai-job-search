# Search Queries for Job Scraper

## Candidate and filters
- Source: `CLAUDE.md` and `01-candidate-profile.md`.
- Roles: Flutter Developer, Flutter Engineer, Mobile Engineer (Flutter), Cross-Platform Mobile Developer, Dart Developer, Flutter Web Developer.
- Locations: Hyderabad; Bengaluru; India-based remote. Consider remote roles abroad only when the employer explicitly offers visa sponsorship and the role can be performed from India or after relocation.
- India work authorization: authorized, no sponsorship needed. Abroad: sponsorship required; verify per country before applying.
- Compensation: current ₹10 LPA; target strictly above ₹10 LPA when comparable compensation is stated. Keep undisclosed roles, flagged as pay unknown.
- Languages: English (professional), Hindi (native), Telugu (native). Search primarily in English.

## Portal CLIs
Read each installed `.agents/skills/*/SKILL.md` and follow its flags. If none exists, use WebSearch. Do not pass `site:` syntax to a portal CLI.

## Priority 1: Flutter application engineering
Plain terms:
```
Flutter Developer
Flutter Engineer
Mobile Engineer Flutter
Dart Developer
```
WebSearch:
```
site:linkedin.com/jobs "Flutter Developer" Hyderabad
site:linkedin.com/jobs "Flutter Developer" Bengaluru
"Flutter Engineer" remote India
"Mobile Engineer" Flutter India remote
```

## Priority 2: Real-time and performance-focused Flutter
Plain terms:
```
Flutter BLoC
Flutter gRPC
Flutter Firebase
```
WebSearch:
```
Flutter BLoC developer Hyderabad OR Bengaluru
Flutter gRPC mobile engineer India
Flutter Firebase developer remote India
```

## Priority 3: Cross-platform and Flutter Web
Plain terms:
```
Cross-Platform Mobile Developer
Flutter Web Developer
Mobile Application Developer Dart
```
WebSearch:
```
"Cross-Platform Mobile Developer" Flutter Hyderabad OR Bengaluru
"Flutter Web Developer" remote India
```

## Priority 4: Overseas remote with sponsorship
Search only when authorization and work location are explicit. Do not infer sponsorship from silence.
```
Flutter developer remote visa sponsorship
Mobile engineer Flutter relocation sponsorship
```

## Location and pay review
- Ideal: Hyderabad, Bengaluru, remote from India.
- Conditional: remote abroad with sponsorship and permitted working location, or relocation with sponsorship.
- Exclude: roles requiring unsupported work authorization, or disclosed comparable compensation at or below ₹10 LPA.
- Flag: compensation undisclosed, ambiguous remote geography, or sponsorship not stated.
