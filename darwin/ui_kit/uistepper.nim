import ../objc/runtime
import ../core_graphics/cggeometry
import ./uicontrol

type UIStepper* = ptr object of UIControl

proc initWithFrame*(s: UIStepper, frame: CGRect): UIStepper {.objc: "initWithFrame:".}

proc value*(s: UIStepper): cdouble {.objc: "value".}
proc setValue*(s: UIStepper, v: cdouble) {.objc: "setValue:".}
proc minimumValue*(s: UIStepper): cdouble {.objc: "minimumValue".}
proc setMinimumValue*(s: UIStepper, v: cdouble) {.objc: "setMinimumValue:".}
proc maximumValue*(s: UIStepper): cdouble {.objc: "maximumValue".}
proc setMaximumValue*(s: UIStepper, v: cdouble) {.objc: "setMaximumValue:".}
proc stepValue*(s: UIStepper): cdouble {.objc: "stepValue".}
proc setStepValue*(s: UIStepper, v: cdouble) {.objc: "setStepValue:".}
proc isContinuous*(s: UIStepper): BOOL {.objc: "isContinuous".}
proc setContinuous*(s: UIStepper, b: BOOL) {.objc: "setContinuous:".}
proc autorepeat*(s: UIStepper): BOOL {.objc: "autorepeat".}
proc setAutorepeat*(s: UIStepper, b: BOOL) {.objc: "setAutorepeat:".}
proc wraps*(s: UIStepper): BOOL {.objc: "wraps".}
proc setWraps*(s: UIStepper, b: BOOL) {.objc: "setWraps:".}
