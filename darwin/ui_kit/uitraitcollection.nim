import ../objc/runtime
import ./uikittypes

type UITraitCollection* = ptr object of NSObject

proc userInterfaceStyle*(t: UITraitCollection): UIUserInterfaceStyle {.objc: "userInterfaceStyle".}
proc horizontalSizeClass*(t: UITraitCollection): UIUserInterfaceSizeClass {.objc: "horizontalSizeClass".}
proc verticalSizeClass*(t: UITraitCollection): UIUserInterfaceSizeClass {.objc: "verticalSizeClass".}
