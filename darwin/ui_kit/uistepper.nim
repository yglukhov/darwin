import ../objc/runtime
import ../core_graphics/cggeometry
import ./uicontrol

type UIStepper* = ptr object of UIControl

proc initWithFrame*(s: UIStepper, frame: CGRect): UIStepper {.objc: "initWithFrame:".}

proc value*(s: UIStepper): cdouble {.objc.}
proc setValue*(s: UIStepper, v: cdouble) {.objc: "setValue:".}
proc minimumValue*(s: UIStepper): cdouble {.objc.}
proc setMinimumValue*(s: UIStepper, v: cdouble) {.objc: "setMinimumValue:".}
proc maximumValue*(s: UIStepper): cdouble {.objc.}
proc setMaximumValue*(s: UIStepper, v: cdouble) {.objc: "setMaximumValue:".}
proc stepValue*(s: UIStepper): cdouble {.objc.}
proc setStepValue*(s: UIStepper, v: cdouble) {.objc: "setStepValue:".}
proc isContinuous*(s: UIStepper): BOOL {.objc.}
proc setContinuous*(s: UIStepper, b: BOOL) {.objc: "setContinuous:".}
proc autorepeat*(s: UIStepper): BOOL {.objc.}
proc setAutorepeat*(s: UIStepper, b: BOOL) {.objc: "setAutorepeat:".}
proc wraps*(s: UIStepper): BOOL {.objc.}
proc setWraps*(s: UIStepper, b: BOOL) {.objc: "setWraps:".}
