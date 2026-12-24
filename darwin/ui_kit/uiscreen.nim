import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray

type UIScreen* = ptr object of NSObject

proc mainScreen*(n: typedesc[UIScreen]): UIScreen {.objc.}
proc mainScreen*(): UIScreen {.inline.} = UIScreen.mainScreen()
proc screens*(n: typedesc[UIScreen]): NSArray[UIScreen] {.objc.}

proc bounds*(s: UIScreen): CGRect {.objc.}
proc nativeBounds*(s: UIScreen): CGRect {.objc.}
proc scale*(s: UIScreen): CGFloat {.objc.}
proc nativeScale*(s: UIScreen): CGFloat {.objc.}
proc brightness*(s: UIScreen): CGFloat {.objc.}
proc setBrightness*(s: UIScreen, b: CGFloat) {.objc: "setBrightness:".}

proc scaleFactor*(s: UIScreen): CGFloat {.inline.} =
  if s.respondsToSelector("nativeScale"):
    result = s.nativeScale()
  else:
    result = 1
