import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uicontrol, uicolor, uiimage]

type UISlider* = ptr object of UIControl

proc initWithFrame*(s: UISlider, frame: CGRect): UISlider {.objc: "initWithFrame:".}

proc value*(s: UISlider): cfloat {.objc.}
proc setValue*(s: UISlider, v: cfloat) {.objc: "setValue:".}
proc setValueAnimated*(s: UISlider, v: cfloat, animated: BOOL) {.objc: "setValue:animated:".}
proc setValue*(s: UISlider, v: cfloat, animated: BOOL) {.inline.} =
  s.setValueAnimated(v, animated)
proc minimumValue*(s: UISlider): cfloat {.objc.}
proc setMinimumValue*(s: UISlider, v: cfloat) {.objc: "setMinimumValue:".}
proc maximumValue*(s: UISlider): cfloat {.objc.}
proc setMaximumValue*(s: UISlider, v: cfloat) {.objc: "setMaximumValue:".}
proc isContinuous*(s: UISlider): BOOL {.objc.}
proc setContinuous*(s: UISlider, b: BOOL) {.objc: "setContinuous:".}
proc minimumValueImage*(s: UISlider): UIImage {.objc.}
proc setMinimumValueImage*(s: UISlider, img: UIImage) {.objc: "setMinimumValueImage:".}
proc maximumValueImage*(s: UISlider): UIImage {.objc.}
proc setMaximumValueImage*(s: UISlider, img: UIImage) {.objc: "setMaximumValueImage:".}
proc minimumTrackTintColor*(s: UISlider): UIColor {.objc.}
proc setMinimumTrackTintColor*(s: UISlider, c: UIColor) {.objc: "setMinimumTrackTintColor:".}
proc maximumTrackTintColor*(s: UISlider): UIColor {.objc.}
proc setMaximumTrackTintColor*(s: UISlider, c: UIColor) {.objc: "setMaximumTrackTintColor:".}
proc thumbTintColor*(s: UISlider): UIColor {.objc.}
proc setThumbTintColor*(s: UISlider, c: UIColor) {.objc: "setThumbTintColor:".}
