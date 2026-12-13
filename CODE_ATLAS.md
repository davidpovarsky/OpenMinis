# OpenMinis · לקוחות ועוזרים

[תיקיות מימוש](.github/code-atlas/MODULES.md) · [עץ מלא](.github/code-atlas/TREE.txt) · [מפתח נתיבים](.github/code-atlas/paths.tsv) · [הצהרות נבחרות](.github/code-atlas/symbols.tsv)

**בחירת גרסה** · המדריך להלן מתייחס לענף ברירת המחדל `main`. לפני עריכה השוו את ענף העבודה ואת מזהה הגרסה. המפה מתעדת את מבנה הפרויקט ואינה מעניקה הרשאות כתיבה.

**davidpovarsky/OpenMinis** · [עץ הגרסה](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/) · 1,698 נתיבים

`main` · `9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8`

מקור ההשוואה — [OpenMinis/OpenMinis](https://github.com/OpenMinis/OpenMinis/tree/91901db77349579890c2449d607a19e93caf5274) · 91901db77349579890c2449d607a19e93caf5274

## משימה לדוגמה · הצגת הודעה בשיחה ב־iOS

| תפקיד | מקום בעץ | דוגמה או הצהרה | השוואת הדוגמה |
|---|---|---|---|
| מתאמי ספק | [`src/ios/Providers`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers) | [`src/ios/Providers/LLMProvider.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/LLMProvider.swift) [LLMProvider](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/LLMProvider.swift#L3) | זהה למקור |
| ניהול שיחה | [`src/ios/Agent/Chat`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat) | [`src/ios/Agent/Chat/ChatStore.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat/ChatStore.swift) [ChatStore](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat/ChatStore.swift#L431) | נתיב משותף שהשתנה |
| רשימת הודעות | [`src/ios/Agent/MessageList`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/MessageList) | [`src/ios/Agent/MessageList/MessageListLayout.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/MessageList/MessageListLayout.swift) [MessageListLayout](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/MessageList/MessageListLayout.swift#L15) | נתיב משותף שהשתנה |
| מסכים | [`src/ios/Views/Chat`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Chat) | [`src/ios/Views/Chat/AIChatView.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Chat/AIChatView.swift) [AIChatView](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Chat/AIChatView.swift#L169) | ללא התאמה במקור |
| בדיקות | [`src/ios/MinisTests`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests) | [`src/ios/MinisTests/KimiOAuthTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/KimiOAuthTests.swift) [KimiOAuthTests](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/KimiOAuthTests.swift#L6) | נתיב משותף שהשתנה |

בדקו הודעה חלקית ומעבר בין שיחות. לפני טיפול בקובץ תצוגה גדול השוו ל־OpenMinis המקורי. שמרו תלויות תחת deps ללא עריכה ישירה.

## איפה משלבים שינוי

| תפקיד | מקום בעץ | דוגמה או הצהרה | השוואת הדוגמה |
|---|---|---|---|
| מצב הפעלה | [`src/ios/Agent/Session`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Session) | [`src/ios/Agent/Session/MCPStore.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Session/MCPStore.swift) [MCPStore](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Session/MCPStore.swift#L78) | נתיב משותף שהשתנה |
| עיבוד תוכן | [`src/ios/Agent/Markdown`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Markdown) | [`src/ios/Agent/Markdown/KaTeXRenderer.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Markdown/KaTeXRenderer.swift) [KaTeXRenderer](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Markdown/KaTeXRenderer.swift#L7) | נתיב משותף שהשתנה |
| הגדרות | [`src/ios/Views/Settings`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Settings) | [`src/ios/Views/Settings/AboutView.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Settings/AboutView.swift) [AboutView](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Settings/AboutView.swift#L4) | נתיב משותף שהשתנה |
| לקוח Android | [`src/android`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/android) | [`src/android/app/src/main/java/com/openminis/app/MinisApp.kt`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/android/app/src/main/java/com/openminis/app/MinisApp.kt) [MinisApp](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/android/app/src/main/java/com/openminis/app/MinisApp.kt#L60) | נתיב משותף שהשתנה |

הטבלה מתארת סדר בדיקה מומלץ. הדוגמאות בתיקיות הן נקודות עיון. התאימו את השינוי למחלקה או לממשק הקיימים לאחר בדיקת הקריאות והבעלות.

## לפני כתיבה ובדיקות

1. בדקו את הענף ואת השינויים המקומיים. קראו את הוראות המאגר והוראות התיקיות החלות על הקובץ. [`AGENTS.md`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/AGENTS.md)
2. השוו את שורות היעד למקור ולהיסטוריה. שמרו את קוד המקור ואת החוזים הקיימים. הרחבה מקומית שייכת לשכבת הפורק. נתיב חדש או שונה אינו הוכחת בעלות.
3. ודאו שהקובץ נכלל ביעד, בחבילה או ברישום הנכון. [`src/ios/Minis.xcodeproj/project.pbxproj`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Minis.xcodeproj/project.pbxproj)
4. התחילו בבדיקה הקרובה לפעולה, שחזרו את המקרה המקורי והוסיפו מקרה גבול. [`src/ios/MinisTests`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests) · [`scripts/test_compact_orphan_toolcall.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/scripts/test_compact_orphan_toolcall.swift) · [`src/ios/MinisTests/KimiOAuthTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/KimiOAuthTests.swift) · [`src/ios/MinisTests/ContextPolicyTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/ContextPolicyTests.swift) · [`src/ios/MinisTests/TextSegmenterTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/TextSegmenterTests.swift)
5. ודאו שההפרש כולל רק את השינוי שלכם. תעדו גרסה, קבצים ובדיקות בפועל.

```sh
git status --short --branch
git rev-parse HEAD
git log -5 --oneline -- "src/ios/Providers"
git diff --check
```

## עץ ברמה העליונה

```text
  .github/  (3)
  AGENTS.md
  assets/  (3)
  deps/  (395)
  docs/  (4)
  scripts/  (12)
  src/  (1272)
```

## אינדקס לפי שמות ונתיבים

| סוג משוער | כמות | דוגמאות |
|---|---:|---|
| בנייה וכלים | 71 | [`scripts/install_alpine.sh`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/scripts/install_alpine.sh) · [`scripts/prepare_rootfs.sh`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/scripts/prepare_rootfs.sh) |
| תת־מאגר | 2 | [`deps/ish`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/deps/ish) · [`deps/proot`](https://github.com/davidpovarsky/OpenMinis/tree/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/deps/proot) |
| בדיקות | 107 | [`src/ios/MinisTests/KimiOAuthTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/KimiOAuthTests.swift) · [`src/ios/MinisTests/ContextPolicyTests.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/MinisTests/ContextPolicyTests.swift) |
| מימוש נוסף | 315 | [`src/ios/Agent/Chat/ContextPolicy.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat/ContextPolicy.swift) · [`src/ios/Agent/Chat/ChatURLBrokerage.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat/ChatURLBrokerage.swift) |
| שירותים וגישור | 129 | [`src/android/app/src/main/cpp/crash_handler.cpp`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/android/app/src/main/cpp/crash_handler.cpp) · [`src/ios/Debug/DebugServer.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Debug/DebugServer.swift) |
| מצב ובקרים | 76 | [`src/ios/Providers/LLMProvider.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/LLMProvider.swift) · [`src/ios/Providers/AgentProvider.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/AgentProvider.swift) |
| ניווט ופעולות | 33 | [`src/ios/Providers/OAuthRefreshCoordinator.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/OAuthRefreshCoordinator.swift) · [`src/ios/Shared/DeepLinkRouter.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Shared/DeepLinkRouter.swift) |
| אחסון ונתונים | 35 | [`src/ios/Shared/ThumbnailCache.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Shared/ThumbnailCache.swift) · [`src/ios/WebApp/WebAppIconCache.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/WebApp/WebAppIconCache.swift) |
| מודלים וחוזים | 24 | [`src/ios/Agent/Chat/ChatModels.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Agent/Chat/ChatModels.swift) · [`src/ios/Providers/LLMTypes.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Providers/LLMTypes.swift) |
| רכיבי ממשק | 23 | [`src/ios/AgentWidget/AgentLiveActivityWidget.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/AgentWidget/AgentLiveActivityWidget.swift) · [`src/ios/Views/Rootfs/RootfsResetButton.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Rootfs/RootfsResetButton.swift) |
| מסכים ותצוגה | 211 | [`src/ios/Views/Chat/AIChatView.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Chat/AIChatView.swift) · [`src/ios/Views/Settings/AboutView.swift`](https://github.com/davidpovarsky/OpenMinis/blob/9f91b4e13e8974d1d8acb5ef9867e49cf1e683f8/src/ios/Views/Settings/AboutView.swift) |

העץ משקף את גרסת המקור שלפני הוספת המדריך. הסיווג האוטומטי הוא כלי איתור. סימוני ההצהרות נלקחו מסריקה טקסטואלית של קובצי מפתח לפי מזהה Git. היקף הבדיקות במדריך הוא המלצה בלבד.
