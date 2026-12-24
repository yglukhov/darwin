import ../objc/runtime
import ./[uiscene, uiscreen, uikittypes, uitraitcollection]

type UIWindowScene* = ptr object of UIScene

proc screen*(s: UIWindowScene): UIScreen {.objc: "screen".}
proc interfaceOrientation*(s: UIWindowScene): UIInterfaceOrientation {.objc: "interfaceOrientation".}
proc sizeRestrictions*(s: UIWindowScene): UISceneSizeRestrictions {.objc: "sizeRestrictions".}
proc traitCollection*(s: UIWindowScene): UITraitCollection {.objc: "traitCollection".}
proc isFullScreen*(s: UIWindowScene): BOOL {.objc: "isFullScreen".}
