import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uicontrol, uicolor]

type UISwitch* = ptr object of UIControl

proc initWithFrame*(s: UISwitch, frame: CGRect): UISwitch {.objc: "initWithFrame:".}

proc isOn*(s: UISwitch): BOOL {.objc: "isOn".}
proc setOn*(s: UISwitch, on: BOOL) {.objc: "setOn:".}
proc setOnAnimated*(s: UISwitch, on: BOOL, animated: BOOL) {.objc: "setOn:animated:".}
proc setOn*(s: UISwitch, on: BOOL, animated: BOOL) {.inline.} =
  s.setOnAnimated(on, animated)
proc onTintColor*(s: UISwitch): UIColor {.objc: "onTintColor".}
proc setOnTintColor*(s: UISwitch, c: UIColor) {.objc: "setOnTintColor:".}
proc thumbTintColor*(s: UISwitch): UIColor {.objc: "thumbTintColor".}
proc setThumbTintColor*(s: UISwitch, c: UIColor) {.objc: "setThumbTintColor:".}
