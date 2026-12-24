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

proc sharedApplication*(a: typedesc[UIApplication]): UIApplication {.objc: "sharedApplication".}
proc sharedApplication*(): UIApplication {.inline.} = UIApplication.sharedApplication()

proc delegate*(a: UIApplication): NSObject {.objc: "delegate".}
proc setDelegate*(a: UIApplication, d: NSObject) {.objc: "setDelegate:".}
proc keyWindow*(a: UIApplication): UIWindow {.objc: "keyWindow".}
proc windows*(a: UIApplication): NSArray[UIWindow] {.objc: "windows".}
proc connectedScenes*(a: UIApplication): NSSet[UIScene] {.objc: "connectedScenes".}
proc openSessions*(a: UIApplication): NSSet[UISceneSession] {.objc: "openSessions".}
proc applicationState*(a: UIApplication): UIApplicationState {.objc: "applicationState".}
proc isIdleTimerDisabled*(a: UIApplication): BOOL {.objc: "isIdleTimerDisabled".}
proc setIdleTimerDisabled*(a: UIApplication, disabled: BOOL) {.objc: "setIdleTimerDisabled:".}
proc applicationIconBadgeNumber*(a: UIApplication): int {.objc: "applicationIconBadgeNumber".}
proc setApplicationIconBadgeNumber*(a: UIApplication, n: int) {.objc: "setApplicationIconBadgeNumber:".}
proc statusBarHidden*(a: UIApplication): BOOL {.objc: "isStatusBarHidden".}
proc setStatusBarHidden*(a: UIApplication, hidden: BOOL) {.objc: "setStatusBarHidden:".}
proc statusBarStyle*(a: UIApplication): UIStatusBarStyle {.objc: "statusBarStyle".}
proc setStatusBarStyle*(a: UIApplication, style: UIStatusBarStyle) {.objc: "setStatusBarStyle:".}
proc statusBarFrame*(a: UIApplication): CGRect {.objc: "statusBarFrame".}
proc canOpenURL*(a: UIApplication, url: NSURL): BOOL {.objc: "canOpenURL:".}
proc openURL*(a: UIApplication, url: NSURL) {.objc: "openURL:".}
proc backgroundTimeRemaining*(a: UIApplication): NSTimeInterval {.objc: "backgroundTimeRemaining".}
