import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsarray, nsset, nsurl, nsdate]
import ./[uiresponder, uiwindow, uikittypes, uiscene]

type
  UIApplication* = ptr object of UIResponder

  UIApplicationState* {.size: sizeof(NSInteger).} = enum
    UIApplicationStateActive = 0
    UIApplicationStateInactive = 1
    UIApplicationStateBackground = 2

proc UIApplicationMain*(argc: cint, argv: ptr cstring, principalClassName: NSString, delegateClassName: NSString): cint {.importc: "UIApplicationMain".}

proc sharedApplication*(a: typedesc[UIApplication]): UIApplication {.objc.}
proc sharedApplication*(): UIApplication {.inline.} = UIApplication.sharedApplication()

proc delegate*(a: UIApplication): NSObject {.objc.}
proc setDelegate*(a: UIApplication, d: NSObject) {.objc: "setDelegate:".}
proc keyWindow*(a: UIApplication): UIWindow {.objc.}
proc windows*(a: UIApplication): NSArray[UIWindow] {.objc.}
proc connectedScenes*(a: UIApplication): NSSet[UIScene] {.objc.}
proc openSessions*(a: UIApplication): NSSet[UISceneSession] {.objc.}
proc applicationState*(a: UIApplication): UIApplicationState {.objc.}
proc isIdleTimerDisabled*(a: UIApplication): BOOL {.objc.}
proc setIdleTimerDisabled*(a: UIApplication, disabled: BOOL) {.objc: "setIdleTimerDisabled:".}
proc applicationIconBadgeNumber*(a: UIApplication): int {.objc.}
proc setApplicationIconBadgeNumber*(a: UIApplication, n: int) {.objc: "setApplicationIconBadgeNumber:".}
proc statusBarHidden*(a: UIApplication): BOOL {.objc: "isStatusBarHidden".}
proc setStatusBarHidden*(a: UIApplication, hidden: BOOL) {.objc: "setStatusBarHidden:".}
proc statusBarStyle*(a: UIApplication): UIStatusBarStyle {.objc.}
proc setStatusBarStyle*(a: UIApplication, style: UIStatusBarStyle) {.objc: "setStatusBarStyle:".}
proc statusBarFrame*(a: UIApplication): CGRect {.objc.}
proc canOpenURL*(a: UIApplication, url: NSURL): BOOL {.objc: "canOpenURL:".}
proc openURL*(a: UIApplication, url: NSURL) {.objc: "openURL:".}
proc backgroundTimeRemaining*(a: UIApplication): NSTimeInterval {.objc.}
