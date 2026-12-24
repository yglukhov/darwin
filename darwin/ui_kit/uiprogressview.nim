import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uiview, uicolor, uiimage]

type
  UIProgressViewStyle* {.size: sizeof(NSInteger).} = enum
    UIProgressViewStyleDefault = 0
    UIProgressViewStyleBar = 1

  UIProgressView* = ptr object of UIView

proc initWithFrame*(v: UIProgressView, frame: CGRect): UIProgressView {.objc: "initWithFrame:".}
proc initWithProgressViewStyle*(v: UIProgressView, style: UIProgressViewStyle): UIProgressView {.objc: "initWithProgressViewStyle:".}

proc progressViewStyle*(v: UIProgressView): UIProgressViewStyle {.objc.}
proc setProgressViewStyle*(v: UIProgressView, s: UIProgressViewStyle) {.objc: "setProgressViewStyle:".}
proc progress*(v: UIProgressView): cfloat {.objc.}
proc setProgress*(v: UIProgressView, p: cfloat) {.objc: "setProgress:".}
proc setProgressAnimated*(v: UIProgressView, p: cfloat, animated: BOOL) {.objc: "setProgress:animated:".}
proc setProgress*(v: UIProgressView, p: cfloat, animated: BOOL) {.inline.} =
  v.setProgressAnimated(p, animated)
proc progressTintColor*(v: UIProgressView): UIColor {.objc.}
proc setProgressTintColor*(v: UIProgressView, c: UIColor) {.objc: "setProgressTintColor:".}
proc trackTintColor*(v: UIProgressView): UIColor {.objc.}
proc setTrackTintColor*(v: UIProgressView, c: UIColor) {.objc: "setTrackTintColor:".}
proc progressImage*(v: UIProgressView): UIImage {.objc.}
proc setProgressImage*(v: UIProgressView, img: UIImage) {.objc: "setProgressImage:".}
