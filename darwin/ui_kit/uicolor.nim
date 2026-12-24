import ../objc/runtime
import ../core_graphics/cggeometry

type UIColor* = ptr object of NSObject

proc colorWithRed*(c: typedesc[UIColor], red, green, blue, alpha: CGFloat): UIColor {.objc: "colorWithRed:green:blue:alpha:".}
proc colorWithWhite*(c: typedesc[UIColor], white, alpha: CGFloat): UIColor {.objc: "colorWithWhite:alpha:".}
proc colorWithHue*(c: typedesc[UIColor], hue, saturation, brightness, alpha: CGFloat): UIColor {.objc: "colorWithHue:saturation:brightness:alpha:".}
proc initWithRed*(c: UIColor, red, green, blue, alpha: CGFloat): UIColor {.objc: "initWithRed:green:blue:alpha:".}
proc initWithWhite*(c: UIColor, white, alpha: CGFloat): UIColor {.objc: "initWithWhite:alpha:".}

proc blackColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc whiteColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc grayColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc redColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc greenColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc blueColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc cyanColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc yellowColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc magentaColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc orangeColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc purpleColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc brownColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc clearColor*(c: typedesc[UIColor]): UIColor {.objc.}

proc labelColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc secondaryLabelColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc secondarySystemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc tertiarySystemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemGroupedBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc separatorColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc linkColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemBlueColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemGreenColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemRedColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemOrangeColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemPurpleColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemGrayColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemPinkColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemIndigoColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemTealColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemMintColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemCyanColor*(c: typedesc[UIColor]): UIColor {.objc.}
proc systemBrownColor*(c: typedesc[UIColor]): UIColor {.objc.}

proc getRed*(c: UIColor, red, green, blue, alpha: ptr CGFloat): BOOL {.objc: "getRed:green:blue:alpha:".}
proc getWhite*(c: UIColor, white, alpha: ptr CGFloat): BOOL {.objc: "getWhite:alpha:".}

proc colorWithCGColor*(c: typedesc[UIColor], cgColor: pointer): UIColor {.objc: "colorWithCGColor:".}
proc cgColor*(c: UIColor): pointer {.objc: "CGColor".}
