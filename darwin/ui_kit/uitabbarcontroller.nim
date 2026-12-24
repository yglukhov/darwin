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

proc title*(item: UITabBarItem): NSString {.objc: "title".}
proc setTitle*(item: UITabBarItem, title: NSString) {.objc: "setTitle:".}
proc image*(item: UITabBarItem): UIImage {.objc: "image".}
proc setImage*(item: UITabBarItem, image: UIImage) {.objc: "setImage:".}
proc selectedImage*(item: UITabBarItem): UIImage {.objc: "selectedImage".}
proc setSelectedImage*(item: UITabBarItem, image: UIImage) {.objc: "setSelectedImage:".}
proc badgeValue*(item: UITabBarItem): NSString {.objc: "badgeValue".}
proc setBadgeValue*(item: UITabBarItem, value: NSString) {.objc: "setBadgeValue:".}
proc tag*(item: UITabBarItem): NSInteger {.objc: "tag".}
proc setTag*(item: UITabBarItem, tag: NSInteger) {.objc: "setTag:".}
proc isEnabled*(item: UITabBarItem): BOOL {.objc: "isEnabled".}
proc setEnabled*(item: UITabBarItem, enabled: BOOL) {.objc: "setEnabled:".}

proc barTintColor*(bar: UITabBar): UIColor {.objc: "barTintColor".}
proc setBarTintColor*(bar: UITabBar, color: UIColor) {.objc: "setBarTintColor:".}
proc isTranslucent*(bar: UITabBar): BOOL {.objc: "isTranslucent".}
proc setTranslucent*(bar: UITabBar, translucent: BOOL) {.objc: "setTranslucent:".}
proc items*(bar: UITabBar): NSArray[UITabBarItem] {.objc: "items".}

proc viewControllers*(c: UITabBarController): NSArray[UIViewController] {.objc: "viewControllers".}
proc setViewControllers*(c: UITabBarController, vcs: NSArray[UIViewController]) {.objc: "setViewControllers:".}
proc setViewControllersAnimated*(c: UITabBarController, vcs: NSArray[UIViewController], animated: BOOL) {.objc: "setViewControllers:animated:".}
proc selectedViewController*(c: UITabBarController): UIViewController {.objc: "selectedViewController".}
proc setSelectedViewController*(c: UITabBarController, vc: UIViewController) {.objc: "setSelectedViewController:".}
proc selectedIndex*(c: UITabBarController): NSUInteger {.objc: "selectedIndex".}
proc setSelectedIndex*(c: UITabBarController, index: NSUInteger) {.objc: "setSelectedIndex:".}
proc tabBar*(c: UITabBarController): UITabBar {.objc: "tabBar".}

proc tabBarItem*(vc: UIViewController): UITabBarItem {.objc: "tabBarItem".}
