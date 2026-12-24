import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray

type UIScreen* = ptr object of NSObject

proc mainScreen*(n: typedesc[UIScreen]): UIScreen {.objc: "mainScreen".}
proc mainScreen*(): UIScreen {.inline.} = UIScreen.mainScreen()
proc screens*(n: typedesc[UIScreen]): NSArray[UIScreen] {.objc: "screens".}

proc bounds*(s: UIScreen): CGRect {.objc: "bounds".}
proc nativeBounds*(s: UIScreen): CGRect {.objc: "nativeBounds".}
proc scale*(s: UIScreen): CGFloat {.objc: "scale".}
proc nativeScale*(s: UIScreen): CGFloat {.objc: "nativeScale".}
proc brightness*(s: UIScreen): CGFloat {.objc: "brightness".}
proc setBrightness*(s: UIScreen, b: CGFloat) {.objc: "setBrightness:".}

proc scaleFactor*(s: UIScreen): CGFloat {.inline.} =
  if s.respondsToSelector("nativeScale"):
    result = s.nativeScale()
  else:
    result = 1
