import ../objc/runtime
import ../core_graphics/cggeometry

type UIColor* = ptr object of NSObject

proc colorWithRed*(c: typedesc[UIColor], red, green, blue, alpha: CGFloat): UIColor {.objc: "colorWithRed:green:blue:alpha:".}
proc colorWithWhite*(c: typedesc[UIColor], white, alpha: CGFloat): UIColor {.objc: "colorWithWhite:alpha:".}
proc colorWithHue*(c: typedesc[UIColor], hue, saturation, brightness, alpha: CGFloat): UIColor {.objc: "colorWithHue:saturation:brightness:alpha:".}
proc initWithRed*(c: UIColor, red, green, blue, alpha: CGFloat): UIColor {.objc: "initWithRed:green:blue:alpha:".}
proc initWithWhite*(c: UIColor, white, alpha: CGFloat): UIColor {.objc: "initWithWhite:alpha:".}

proc blackColor*(c: typedesc[UIColor]): UIColor {.objc: "blackColor".}
proc whiteColor*(c: typedesc[UIColor]): UIColor {.objc: "whiteColor".}
proc grayColor*(c: typedesc[UIColor]): UIColor {.objc: "grayColor".}
proc redColor*(c: typedesc[UIColor]): UIColor {.objc: "redColor".}
proc greenColor*(c: typedesc[UIColor]): UIColor {.objc: "greenColor".}
proc blueColor*(c: typedesc[UIColor]): UIColor {.objc: "blueColor".}
proc cyanColor*(c: typedesc[UIColor]): UIColor {.objc: "cyanColor".}
proc yellowColor*(c: typedesc[UIColor]): UIColor {.objc: "yellowColor".}
proc magentaColor*(c: typedesc[UIColor]): UIColor {.objc: "magentaColor".}
proc orangeColor*(c: typedesc[UIColor]): UIColor {.objc: "orangeColor".}
proc purpleColor*(c: typedesc[UIColor]): UIColor {.objc: "purpleColor".}
proc brownColor*(c: typedesc[UIColor]): UIColor {.objc: "brownColor".}
proc clearColor*(c: typedesc[UIColor]): UIColor {.objc: "clearColor".}

proc labelColor*(c: typedesc[UIColor]): UIColor {.objc: "labelColor".}
proc secondaryLabelColor*(c: typedesc[UIColor]): UIColor {.objc: "secondaryLabelColor".}
proc systemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc: "systemBackgroundColor".}
proc secondarySystemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc: "secondarySystemBackgroundColor".}
proc tertiarySystemBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc: "tertiarySystemBackgroundColor".}
proc systemGroupedBackgroundColor*(c: typedesc[UIColor]): UIColor {.objc: "systemGroupedBackgroundColor".}
proc separatorColor*(c: typedesc[UIColor]): UIColor {.objc: "separatorColor".}
proc linkColor*(c: typedesc[UIColor]): UIColor {.objc: "linkColor".}
proc systemBlueColor*(c: typedesc[UIColor]): UIColor {.objc: "systemBlueColor".}
proc systemGreenColor*(c: typedesc[UIColor]): UIColor {.objc: "systemGreenColor".}
proc systemRedColor*(c: typedesc[UIColor]): UIColor {.objc: "systemRedColor".}
proc systemOrangeColor*(c: typedesc[UIColor]): UIColor {.objc: "systemOrangeColor".}
proc systemPurpleColor*(c: typedesc[UIColor]): UIColor {.objc: "systemPurpleColor".}
proc systemGrayColor*(c: typedesc[UIColor]): UIColor {.objc: "systemGrayColor".}
proc systemPinkColor*(c: typedesc[UIColor]): UIColor {.objc: "systemPinkColor".}
proc systemIndigoColor*(c: typedesc[UIColor]): UIColor {.objc: "systemIndigoColor".}
proc systemTealColor*(c: typedesc[UIColor]): UIColor {.objc: "systemTealColor".}
proc systemMintColor*(c: typedesc[UIColor]): UIColor {.objc: "systemMintColor".}
proc systemCyanColor*(c: typedesc[UIColor]): UIColor {.objc: "systemCyanColor".}
proc systemBrownColor*(c: typedesc[UIColor]): UIColor {.objc: "systemBrownColor".}

proc getRed*(c: UIColor, red, green, blue, alpha: ptr CGFloat): BOOL {.objc: "getRed:green:blue:alpha:".}
proc getWhite*(c: UIColor, white, alpha: ptr CGFloat): BOOL {.objc: "getWhite:alpha:".}

proc colorWithCGColor*(c: typedesc[UIColor], cgColor: pointer): UIColor {.objc: "colorWithCGColor:".}
proc cgColor*(c: UIColor): pointer {.objc: "CGColor".}
