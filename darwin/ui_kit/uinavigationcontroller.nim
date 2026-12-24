import ../objc/runtime
import ../foundation/[nsstring, nsarray]
import ./[uiview, uiviewcontroller, uicolor, uibarbuttonitem]

type
  UINavigationBar* = ptr object of UIView
  UINavigationItem* = ptr object of NSObject

  UINavigationItemLargeTitleDisplayMode* {.size: sizeof(NSInteger).} = enum
    UINavigationItemLargeTitleDisplayModeAutomatic = 0
    UINavigationItemLargeTitleDisplayModeAlways = 1
    UINavigationItemLargeTitleDisplayModeNever = 2

  UINavigationController* = ptr object of UIViewController

proc initWithRootViewController*(nav: UINavigationController, root: UIViewController): UINavigationController {.objc: "initWithRootViewController:".}
proc pushViewController*(nav: UINavigationController, vc: UIViewController, animated: BOOL) {.objc: "pushViewController:animated:".}
proc popViewControllerAnimated*(nav: UINavigationController, animated: BOOL): UIViewController {.objc: "popViewControllerAnimated:".}
proc popToRootViewControllerAnimated*(nav: UINavigationController, animated: BOOL): NSArray[UIViewController] {.objc: "popToRootViewControllerAnimated:".}
proc popToViewController*(nav: UINavigationController, vc: UIViewController, animated: BOOL): NSArray[UIViewController] {.objc: "popToViewController:animated:".}
proc viewControllers*(nav: UINavigationController): NSArray[UIViewController] {.objc.}
proc setViewControllers*(nav: UINavigationController, vcs: NSArray[UIViewController]) {.objc: "setViewControllers:".}
proc setViewControllersAnimated*(nav: UINavigationController, vcs: NSArray[UIViewController], animated: BOOL) {.objc: "setViewControllers:animated:".}
proc topViewController*(nav: UINavigationController): UIViewController {.objc.}
proc visibleViewController*(nav: UINavigationController): UIViewController {.objc.}
proc navigationBar*(nav: UINavigationController): UINavigationBar {.objc.}
proc isNavigationBarHidden*(nav: UINavigationController): BOOL {.objc.}
proc setNavigationBarHidden*(nav: UINavigationController, hidden: BOOL) {.objc: "setNavigationBarHidden:".}
proc setNavigationBarHidden*(nav: UINavigationController, hidden: BOOL, animated: BOOL) {.objc: "setNavigationBarHidden:animated:".}

proc navigationItem*(vc: UIViewController): UINavigationItem {.objc.}
proc setTitle*(item: UINavigationItem, title: NSString) {.objc: "setTitle:".}
proc title*(item: UINavigationItem): NSString {.objc.}
proc setLargeTitleDisplayMode*(item: UINavigationItem, mode: UINavigationItemLargeTitleDisplayMode) {.objc: "setLargeTitleDisplayMode:".}

proc leftBarButtonItem*(item: UINavigationItem): UIBarButtonItem {.objc.}
proc setLeftBarButtonItem*(item: UINavigationItem, barItem: UIBarButtonItem) {.objc: "setLeftBarButtonItem:".}
proc rightBarButtonItem*(item: UINavigationItem): UIBarButtonItem {.objc.}
proc setRightBarButtonItem*(item: UINavigationItem, barItem: UIBarButtonItem) {.objc: "setRightBarButtonItem:".}
proc titleView*(item: UINavigationItem): UIView {.objc.}
proc setTitleView*(item: UINavigationItem, v: UIView) {.objc: "setTitleView:".}
proc prompt*(item: UINavigationItem): NSString {.objc.}
proc setPrompt*(item: UINavigationItem, prompt: NSString) {.objc: "setPrompt:".}
proc hidesBackButton*(item: UINavigationItem): BOOL {.objc.}
proc setHidesBackButton*(item: UINavigationItem, hidden: BOOL) {.objc: "setHidesBackButton:".}

proc barTintColor*(bar: UINavigationBar): UIColor {.objc.}
proc setBarTintColor*(bar: UINavigationBar, color: UIColor) {.objc: "setBarTintColor:".}
proc isTranslucent*(bar: UINavigationBar): BOOL {.objc.}
proc setTranslucent*(bar: UINavigationBar, translucent: BOOL) {.objc: "setTranslucent:".}
proc prefersLargeTitles*(bar: UINavigationBar): BOOL {.objc.}
proc setPrefersLargeTitles*(bar: UINavigationBar, prefers: BOOL) {.objc: "setPrefersLargeTitles:".}
