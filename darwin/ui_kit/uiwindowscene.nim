import ../objc/runtime
import ./[uiscene, uiscreen, uikittypes, uitraitcollection]

type UIWindowScene* = ptr object of UIScene

proc screen*(s: UIWindowScene): UIScreen {.objc.}
proc interfaceOrientation*(s: UIWindowScene): UIInterfaceOrientation {.objc.}
proc sizeRestrictions*(s: UIWindowScene): UISceneSizeRestrictions {.objc.}
proc traitCollection*(s: UIWindowScene): UITraitCollection {.objc.}
proc isFullScreen*(s: UIWindowScene): BOOL {.objc.}
