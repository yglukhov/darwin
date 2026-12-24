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
proc viewControllers*(nav: UINavigationController): NSArray[UIViewController] {.objc: "viewControllers".}
proc setViewControllers*(nav: UINavigationController, vcs: NSArray[UIViewController]) {.objc: "setViewControllers:".}
proc setViewControllersAnimated*(nav: UINavigationController, vcs: NSArray[UIViewController], animated: BOOL) {.objc: "setViewControllers:animated:".}
proc topViewController*(nav: UINavigationController): UIViewController {.objc: "topViewController".}
proc visibleViewController*(nav: UINavigationController): UIViewController {.objc: "visibleViewController".}
proc navigationBar*(nav: UINavigationController): UINavigationBar {.objc: "navigationBar".}
proc isNavigationBarHidden*(nav: UINavigationController): BOOL {.objc: "isNavigationBarHidden".}
proc setNavigationBarHidden*(nav: UINavigationController, hidden: BOOL) {.objc: "setNavigationBarHidden:".}
proc setNavigationBarHidden*(nav: UINavigationController, hidden: BOOL, animated: BOOL) {.objc: "setNavigationBarHidden:animated:".}

proc navigationItem*(vc: UIViewController): UINavigationItem {.objc: "navigationItem".}
proc setTitle*(item: UINavigationItem, title: NSString) {.objc: "setTitle:".}
proc title*(item: UINavigationItem): NSString {.objc: "title".}
proc setLargeTitleDisplayMode*(item: UINavigationItem, mode: UINavigationItemLargeTitleDisplayMode) {.objc: "setLargeTitleDisplayMode:".}

proc leftBarButtonItem*(item: UINavigationItem): UIBarButtonItem {.objc: "leftBarButtonItem".}
proc setLeftBarButtonItem*(item: UINavigationItem, barItem: UIBarButtonItem) {.objc: "setLeftBarButtonItem:".}
proc rightBarButtonItem*(item: UINavigationItem): UIBarButtonItem {.objc: "rightBarButtonItem".}
proc setRightBarButtonItem*(item: UINavigationItem, barItem: UIBarButtonItem) {.objc: "setRightBarButtonItem:".}
proc titleView*(item: UINavigationItem): UIView {.objc: "titleView".}
proc setTitleView*(item: UINavigationItem, v: UIView) {.objc: "setTitleView:".}
proc prompt*(item: UINavigationItem): NSString {.objc: "prompt".}
proc setPrompt*(item: UINavigationItem, prompt: NSString) {.objc: "setPrompt:".}
proc hidesBackButton*(item: UINavigationItem): BOOL {.objc: "hidesBackButton".}
proc setHidesBackButton*(item: UINavigationItem, hidden: BOOL) {.objc: "setHidesBackButton:".}

proc barTintColor*(bar: UINavigationBar): UIColor {.objc: "barTintColor".}
proc setBarTintColor*(bar: UINavigationBar, color: UIColor) {.objc: "setBarTintColor:".}
proc isTranslucent*(bar: UINavigationBar): BOOL {.objc: "isTranslucent".}
proc setTranslucent*(bar: UINavigationBar, translucent: BOOL) {.objc: "setTranslucent:".}
proc prefersLargeTitles*(bar: UINavigationBar): BOOL {.objc: "prefersLargeTitles".}
proc setPrefersLargeTitles*(bar: UINavigationBar, prefers: BOOL) {.objc: "setPrefersLargeTitles:".}
