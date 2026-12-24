import ../objc/runtime
import ../foundation/[nsstring, nsarray]
import ./[uiview, uiviewcontroller, uicolor, uiimage]

type
  UITabBarSystemItem* {.size: sizeof(NSInteger).} = enum
    UITabBarSystemItemMore = 0
    UITabBarSystemItemFavorites = 1
    UITabBarSystemItemFeatured = 2
    UITabBarSystemItemTopRated = 3
    UITabBarSystemItemRecents = 4
    UITabBarSystemItemContacts = 5
    UITabBarSystemItemHistory = 6
    UITabBarSystemItemBookmarks = 7
    UITabBarSystemItemSearch = 8
    UITabBarSystemItemDownloads = 9
    UITabBarSystemItemMostRecent = 10
    UITabBarSystemItemMostViewed = 11

  UITabBarItem* = ptr object of NSObject
  UITabBar* = ptr object of UIView

  UITabBarController* = ptr object of UIViewController

proc initWithTabBarSystemItem*(item: UITabBarItem, systemItem: UITabBarSystemItem, tag: NSInteger): UITabBarItem {.objc: "initWithTabBarSystemItem:tag:".}
proc initWithTitle*(item: UITabBarItem, title: NSString, image: UIImage, tag: NSInteger): UITabBarItem {.objc: "initWithTitle:image:tag:".}
proc initWithTitle*(item: UITabBarItem, title: NSString, image: UIImage, selectedImage: UIImage): UITabBarItem {.objc: "initWithTitle:image:selectedImage:".}

proc title*(item: UITabBarItem): NSString {.objc.}
proc setTitle*(item: UITabBarItem, title: NSString) {.objc: "setTitle:".}
proc image*(item: UITabBarItem): UIImage {.objc.}
proc setImage*(item: UITabBarItem, image: UIImage) {.objc: "setImage:".}
proc selectedImage*(item: UITabBarItem): UIImage {.objc.}
proc setSelectedImage*(item: UITabBarItem, image: UIImage) {.objc: "setSelectedImage:".}
proc badgeValue*(item: UITabBarItem): NSString {.objc.}
proc setBadgeValue*(item: UITabBarItem, value: NSString) {.objc: "setBadgeValue:".}
proc tag*(item: UITabBarItem): NSInteger {.objc.}
proc setTag*(item: UITabBarItem, tag: NSInteger) {.objc: "setTag:".}
proc isEnabled*(item: UITabBarItem): BOOL {.objc.}
proc setEnabled*(item: UITabBarItem, enabled: BOOL) {.objc: "setEnabled:".}

proc barTintColor*(bar: UITabBar): UIColor {.objc.}
proc setBarTintColor*(bar: UITabBar, color: UIColor) {.objc: "setBarTintColor:".}
proc isTranslucent*(bar: UITabBar): BOOL {.objc.}
proc setTranslucent*(bar: UITabBar, translucent: BOOL) {.objc: "setTranslucent:".}
proc items*(bar: UITabBar): NSArray[UITabBarItem] {.objc.}

proc viewControllers*(c: UITabBarController): NSArray[UIViewController] {.objc.}
proc setViewControllers*(c: UITabBarController, vcs: NSArray[UIViewController]) {.objc: "setViewControllers:".}
proc setViewControllersAnimated*(c: UITabBarController, vcs: NSArray[UIViewController], animated: BOOL) {.objc: "setViewControllers:animated:".}
proc selectedViewController*(c: UITabBarController): UIViewController {.objc.}
proc setSelectedViewController*(c: UITabBarController, vc: UIViewController) {.objc: "setSelectedViewController:".}
proc selectedIndex*(c: UITabBarController): NSUInteger {.objc.}
proc setSelectedIndex*(c: UITabBarController, index: NSUInteger) {.objc: "setSelectedIndex:".}
proc tabBar*(c: UITabBarController): UITabBar {.objc.}

proc tabBarItem*(vc: UIViewController): UITabBarItem {.objc.}
