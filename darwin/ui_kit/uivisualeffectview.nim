import ../objc/runtime
import ../core_graphics/cggeometry
import ./uiview

type
  UIBlurEffectStyle* {.size: sizeof(NSInteger).} = enum
    UIBlurEffectStyleExtraLight = 0
    UIBlurEffectStyleLight = 1
    UIBlurEffectStyleDark = 2
    UIBlurEffectStyleRegular = 4
    UIBlurEffectStyleProminent = 5
    UIBlurEffectStyleSystemUltraThinMaterial = 6
    UIBlurEffectStyleSystemThinMaterial = 7
    UIBlurEffectStyleSystemMaterial = 8
    UIBlurEffectStyleSystemThickMaterial = 9
    UIBlurEffectStyleSystemChromeMaterial = 10

  UIBlurEffect* = ptr object of NSObject

  UIVisualEffectView* = ptr object of UIView

proc effectWithStyle*(cls: typedesc[UIBlurEffect], style: UIBlurEffectStyle): UIBlurEffect {.objc: "effectWithStyle:".}

proc initWithEffect*(v: UIVisualEffectView, effect: UIBlurEffect): UIVisualEffectView {.objc: "initWithEffect:".}
proc initWithFrame*(v: UIVisualEffectView, frame: CGRect): UIVisualEffectView {.objc: "initWithFrame:".}
proc effect*(v: UIVisualEffectView): UIBlurEffect {.objc: "effect".}
proc setEffect*(v: UIVisualEffectView, effect: UIBlurEffect) {.objc: "setEffect:".}
proc contentView*(v: UIVisualEffectView): UIView {.objc: "contentView".}
