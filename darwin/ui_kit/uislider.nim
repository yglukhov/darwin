import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uicontrol, uicolor, uiimage]

type UISlider* = ptr object of UIControl

proc initWithFrame*(s: UISlider, frame: CGRect): UISlider {.objc: "initWithFrame:".}

proc value*(s: UISlider): cfloat {.objc: "value".}
proc setValue*(s: UISlider, v: cfloat) {.objc: "setValue:".}
proc setValueAnimated*(s: UISlider, v: cfloat, animated: BOOL) {.objc: "setValue:animated:".}
proc setValue*(s: UISlider, v: cfloat, animated: BOOL) {.inline.} =
  s.setValueAnimated(v, animated)
proc minimumValue*(s: UISlider): cfloat {.objc: "minimumValue".}
proc setMinimumValue*(s: UISlider, v: cfloat) {.objc: "setMinimumValue:".}
proc maximumValue*(s: UISlider): cfloat {.objc: "maximumValue".}
proc setMaximumValue*(s: UISlider, v: cfloat) {.objc: "setMaximumValue:".}
proc isContinuous*(s: UISlider): BOOL {.objc: "isContinuous".}
proc setContinuous*(s: UISlider, b: BOOL) {.objc: "setContinuous:".}
proc minimumValueImage*(s: UISlider): UIImage {.objc: "minimumValueImage".}
proc setMinimumValueImage*(s: UISlider, img: UIImage) {.objc: "setMinimumValueImage:".}
proc maximumValueImage*(s: UISlider): UIImage {.objc: "maximumValueImage".}
proc setMaximumValueImage*(s: UISlider, img: UIImage) {.objc: "setMaximumValueImage:".}
proc minimumTrackTintColor*(s: UISlider): UIColor {.objc: "minimumTrackTintColor".}
proc setMinimumTrackTintColor*(s: UISlider, c: UIColor) {.objc: "setMinimumTrackTintColor:".}
proc maximumTrackTintColor*(s: UISlider): UIColor {.objc: "maximumTrackTintColor".}
proc setMaximumTrackTintColor*(s: UISlider, c: UIColor) {.objc: "setMaximumTrackTintColor:".}
proc thumbTintColor*(s: UISlider): UIColor {.objc: "thumbTintColor".}
proc setThumbTintColor*(s: UISlider, c: UIColor) {.objc: "setThumbTintColor:".}
