import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray
import ./[uiview, uiviewcontroller, uiwindowscene, uiscreen, uikittypes]

type UIWindow* = ptr object of UIView

proc initWithWindowScene*(w: UIWindow, scene: UIWindowScene): UIWindow {.objc: "initWithWindowScene:".}
proc initWithFrame*(w: UIWindow, frame: CGRect): UIWindow {.objc: "initWithFrame:".}

proc windowScene*(w: UIWindow): UIWindowScene {.objc: "windowScene".}
proc setWindowScene*(w: UIWindow, scene: UIWindowScene) {.objc: "setWindowScene:".}
proc screen*(w: UIWindow): UIScreen {.objc: "screen".}
proc setScreen*(w: UIWindow, s: UIScreen) {.objc: "setScreen:".}
proc windowLevel*(w: UIWindow): UIWindowLevel {.objc: "windowLevel".}
proc setWindowLevel*(w: UIWindow, level: UIWindowLevel) {.objc: "setWindowLevel:".}

proc rootViewController*(w: UIWindow): UIViewController {.objc: "rootViewController".}
proc setRootViewController*(w: UIWindow, vc: UIViewController) {.objc: "setRootViewController:".}

proc isKeyWindow*(w: UIWindow): BOOL {.objc: "isKeyWindow".}
proc makeKeyWindow*(w: UIWindow) {.objc: "makeKeyWindow".}
proc resignKeyWindow*(w: UIWindow) {.objc: "resignKeyWindow".}
proc makeKeyAndVisible*(w: UIWindow) {.objc: "makeKeyAndVisible".}

proc scaleFactor*(w: UIWindow): CGFloat {.inline.} =
  w.contentScaleFactor()

proc windows*(s: UIWindowScene): NSArray[UIWindow] {.objc: "windows".}
proc keyWindow*(s: UIWindowScene): UIWindow {.objc: "keyWindow".}
proc window*(v: UIView): UIWindow {.objc: "window".}
