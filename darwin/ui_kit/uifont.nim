import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsstring

type UIFont* = ptr object of NSObject

const
  UIFontWeightUltraLight*: CGFloat = -0.8
  UIFontWeightThin*: CGFloat = -0.6
  UIFontWeightLight*: CGFloat = -0.4
  UIFontWeightRegular*: CGFloat = 0.0
  UIFontWeightMedium*: CGFloat = 0.23
  UIFontWeightSemibold*: CGFloat = 0.3
  UIFontWeightBold*: CGFloat = 0.4
  UIFontWeightHeavy*: CGFloat = 0.56
  UIFontWeightBlack*: CGFloat = 0.62

proc systemFontOfSize*(f: typedesc[UIFont], size: CGFloat): UIFont {.objc: "systemFontOfSize:".}
proc systemFontOfSize*(f: typedesc[UIFont], size: CGFloat, weight: CGFloat): UIFont {.objc: "systemFontOfSize:weight:".}
proc boldSystemFontOfSize*(f: typedesc[UIFont], size: CGFloat): UIFont {.objc: "boldSystemFontOfSize:".}
proc italicSystemFontOfSize*(f: typedesc[UIFont], size: CGFloat): UIFont {.objc: "italicSystemFontOfSize:".}
proc monospacedSystemFontOfSize*(f: typedesc[UIFont], size: CGFloat, weight: CGFloat): UIFont {.objc: "monospacedSystemFontOfSize:weight:".}
proc fontWithName*(f: typedesc[UIFont], name: NSString, size: CGFloat): UIFont {.objc: "fontWithName:size:".}
proc preferredFontForTextStyle*(f: typedesc[UIFont], style: NSString): UIFont {.objc: "preferredFontForTextStyle:".}

proc pointSize*(f: UIFont): CGFloat {.objc: "pointSize".}
proc fontName*(f: UIFont): NSString {.objc: "fontName".}
proc familyName*(f: UIFont): NSString {.objc: "familyName".}
proc lineHeight*(f: UIFont): CGFloat {.objc: "lineHeight".}
proc ascender*(f: UIFont): CGFloat {.objc: "ascender".}
proc descender*(f: UIFont): CGFloat {.objc: "descender".}
