import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray
import ./[uiview, uiviewcontroller, uiwindowscene, uiscreen, uikittypes]

type UIWindow* = ptr object of UIView

proc initWithWindowScene*(w: UIWindow, scene: UIWindowScene): UIWindow {.objc: "initWithWindowScene:".}
proc initWithFrame*(w: UIWindow, frame: CGRect): UIWindow {.objc: "initWithFrame:".}

proc windowScene*(w: UIWindow): UIWindowScene {.objc.}
proc setWindowScene*(w: UIWindow, scene: UIWindowScene) {.objc: "setWindowScene:".}
proc screen*(w: UIWindow): UIScreen {.objc.}
proc setScreen*(w: UIWindow, s: UIScreen) {.objc: "setScreen:".}
proc windowLevel*(w: UIWindow): UIWindowLevel {.objc.}
proc setWindowLevel*(w: UIWindow, level: UIWindowLevel) {.objc: "setWindowLevel:".}

proc rootViewController*(w: UIWindow): UIViewController {.objc.}
proc setRootViewController*(w: UIWindow, vc: UIViewController) {.objc: "setRootViewController:".}

proc isKeyWindow*(w: UIWindow): BOOL {.objc.}
proc makeKeyWindow*(w: UIWindow) {.objc.}
proc resignKeyWindow*(w: UIWindow) {.objc.}
proc makeKeyAndVisible*(w: UIWindow) {.objc.}

proc scaleFactor*(w: UIWindow): CGFloat {.inline.} =
  w.contentScaleFactor()

proc windows*(s: UIWindowScene): NSArray[UIWindow] {.objc.}
proc keyWindow*(s: UIWindowScene): UIWindow {.objc.}
proc window*(v: UIView): UIWindow {.objc.}
