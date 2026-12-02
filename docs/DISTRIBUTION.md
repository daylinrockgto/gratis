# Distribution

There are four ways to put the Apple app on a device. They differ in who can install it and how much Apple reviews.

| Route | Who gets it | Apple review | Notes |
| --- | --- | --- | --- |
| Run from Xcode | Devices paired with the Mac | None | Fastest. Used all through development |
| TestFlight internal | Up to 100 people who are users on the App Store Connect team | None | Each build lasts 90 days |
| TestFlight external | Up to 10,000 people by email or public link | The first build of each version is reviewed | Needs a beta description and review contact details |
| App Store | Anyone | Full App Review | Needs screenshots, a privacy policy and review notes |

## The plan

1. Run from Xcode on the Simulator and on Daylin's own Apple TV until the app is right.
2. Upload to TestFlight and use internal testing for daily use.
3. Decide on external testing or a public listing after the app is finished. Nothing in the build has to change for either.

## Review rules to plan for

These apply to external TestFlight and to the App Store. Read the current App Review Guidelines before any submission.

- Guideline 2.1 expects a working demo account and a live server during review, because the app is useless without a sign in.
- Guideline 4.1 bars using another developer's name, icon or brand. The app must be Gratis throughout, with Jellyfin and Swiftfin credited and not imitated.
- Guideline 4.3 turns away apps that are the same as an app already on the store. Gratis has to offer its own experience, not a recoloured copy.
- Section 5.2 covers intellectual property and third party content. The reviewer sees whatever the demo account can see.

Whether to submit for public release is Daylin's decision. Do not prepare a submission, write store copy or create a demo account without being asked.

## Before the first upload

- Register the bundle identifier and create the app record in App Store Connect. Add the tvOS platform first.
- Uploads must come from a current Xcode and SDK. Apple raises that floor every spring.
- Answer the export compliance question. The app uses standard HTTPS only.
- Set the version and build numbers. Each upload needs a higher build number.

## Android TV, later

Google Play needs its own developer account and its own review. Fire TV devices use the Amazon Appstore and do not have Google Play, so a Play listing reaches Google TV and Android TV sets only. Plan that split when the Android work starts.
