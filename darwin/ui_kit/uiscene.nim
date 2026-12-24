import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsstring

type
  UIScene* = ptr object of NSObject
  UISceneSession* = ptr object of NSObject

  UISceneSizeRestrictions* = ptr object of NSObject

  UISceneActivationState* {.size: sizeof(NSInteger).} = enum
    UISceneActivationStateUnattached = -1
    UISceneActivationStateForegroundActive = 0
    UISceneActivationStateForegroundInactive = 1
    UISceneActivationStateBackground = 2

proc session*(s: UIScene): UISceneSession {.objc.}
proc delegate*(s: UIScene): NSObject {.objc.}
proc setDelegate*(s: UIScene, d: NSObject) {.objc: "setDelegate:".}
proc activationState*(s: UIScene): UISceneActivationState {.objc.}
proc title*(s: UIScene): NSString {.objc.}
proc setTitle*(s: UIScene, t: NSString) {.objc: "setTitle:".}

proc minimumSize*(r: UISceneSizeRestrictions): CGSize {.objc.}
proc maximumSize*(r: UISceneSizeRestrictions): CGSize {.objc.}
proc setMinimumSize*(r: UISceneSizeRestrictions, s: CGSize) {.objc: "setMinimumSize:".}
proc setMaximumSize*(r: UISceneSizeRestrictions, s: CGSize) {.objc: "setMaximumSize:".}
