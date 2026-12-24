import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uiview, uicolor]

type
  UIActivityIndicatorViewStyle* {.size: sizeof(NSInteger).} = enum
    UIActivityIndicatorViewStyleWhiteLarge = 0
    UIActivityIndicatorViewStyleWhite = 1
    UIActivityIndicatorViewStyleGray = 2
    UIActivityIndicatorViewStyleMedium = 100
    UIActivityIndicatorViewStyleLarge = 101

  UIActivityIndicatorView* = ptr object of UIView

proc initWithFrame*(v: UIActivityIndicatorView, frame: CGRect): UIActivityIndicatorView {.objc: "initWithFrame:".}
proc initWithActivityIndicatorStyle*(v: UIActivityIndicatorView, style: UIActivityIndicatorViewStyle): UIActivityIndicatorView {.objc: "initWithActivityIndicatorStyle:".}

proc activityIndicatorViewStyle*(v: UIActivityIndicatorView): UIActivityIndicatorViewStyle {.objc: "activityIndicatorViewStyle".}
proc setActivityIndicatorViewStyle*(v: UIActivityIndicatorView, s: UIActivityIndicatorViewStyle) {.objc: "setActivityIndicatorViewStyle:".}
proc color*(v: UIActivityIndicatorView): UIColor {.objc: "color".}
proc setColor*(v: UIActivityIndicatorView, c: UIColor) {.objc: "setColor:".}
proc hidesWhenStopped*(v: UIActivityIndicatorView): BOOL {.objc: "hidesWhenStopped".}
proc setHidesWhenStopped*(v: UIActivityIndicatorView, b: BOOL) {.objc: "setHidesWhenStopped:".}
proc isAnimating*(v: UIActivityIndicatorView): BOOL {.objc: "isAnimating".}
proc startAnimating*(v: UIActivityIndicatorView) {.objc: "startAnimating".}
proc stopAnimating*(v: UIActivityIndicatorView) {.objc: "stopAnimating".}
