import ../objc/runtime
import ./uikittypes

type UITraitCollection* = ptr object of NSObject

proc userInterfaceStyle*(t: UITraitCollection): UIUserInterfaceStyle {.objc.}
proc horizontalSizeClass*(t: UITraitCollection): UIUserInterfaceSizeClass {.objc.}
proc verticalSizeClass*(t: UITraitCollection): UIUserInterfaceSizeClass {.objc.}
