import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray
import ./uiview

type
  UIControlEvents* {.size: sizeof(uint).} = enum
    UIControlEventTouchDown = 1 shl 0
    UIControlEventTouchDownRepeat = 1 shl 1
    UIControlEventTouchDragInside = 1 shl 2
    UIControlEventTouchDragOutside = 1 shl 3
    UIControlEventTouchDragEnter = 1 shl 4
    UIControlEventTouchDragExit = 1 shl 5
    UIControlEventTouchUpInside = 1 shl 6
    UIControlEventTouchUpOutside = 1 shl 7
    UIControlEventTouchCancel = 1 shl 8
    UIControlEventValueChanged = 1 shl 12
    UIControlEventPrimaryActionTriggered = 1 shl 13
    UIControlEventMenuActionTriggered = 1 shl 14
    UIControlEventEditingDidBegin = 1 shl 16
    UIControlEventEditingChanged = 1 shl 17
    UIControlEventEditingDidEnd = 1 shl 18
    UIControlEventEditingDidEndOnExit = 1 shl 19
    UIControlEventAllTouchEvents = 0x00000FFF
    UIControlEventAllEditingEvents = 0x000F0000
    UIControlEventApplicationReserved = 0x0F000000
    UIControlEventSystemReserved = 0xF0000000
    UIControlEventAllEvents = 0xFFFFFFFF

  UIControlState* {.size: sizeof(uint).} = enum
    UIControlStateNormal = 0
    UIControlStateHighlighted = 1 shl 0
    UIControlStateDisabled = 1 shl 1
    UIControlStateSelected = 1 shl 2
    UIControlStateFocused = 1 shl 3
    UIControlStateApplication = 0x00FF0000
    UIControlStateReserved = 0xFF000000

  UIControlContentVerticalAlignment* {.size: sizeof(NSInteger).} = enum
    UIControlContentVerticalAlignmentCenter = 0
    UIControlContentVerticalAlignmentTop = 1
    UIControlContentVerticalAlignmentBottom = 2
    UIControlContentVerticalAlignmentFill = 3

  UIControlContentHorizontalAlignment* {.size: sizeof(NSInteger).} = enum
    UIControlContentHorizontalAlignmentCenter = 0
    UIControlContentHorizontalAlignmentLeft = 1
    UIControlContentHorizontalAlignmentRight = 2
    UIControlContentHorizontalAlignmentFill = 3
    UIControlContentHorizontalAlignmentLeading = 4
    UIControlContentHorizontalAlignmentTrailing = 5

  UIControl* = ptr object of UIView

proc `or`*(a, b: UIControlEvents): UIControlEvents {.inline.} =
  cast[UIControlEvents](uint(ord(a)) or uint(ord(b)))

proc `or`*(a, b: UIControlState): UIControlState {.inline.} =
  cast[UIControlState](uint(ord(a)) or uint(ord(b)))

proc initWithFrame*(c: UIControl, frame: CGRect): UIControl {.objc: "initWithFrame:".}

proc isEnabled*(c: UIControl): BOOL {.objc: "isEnabled".}
proc setEnabled*(c: UIControl, enabled: BOOL) {.objc: "setEnabled:".}
proc isSelected*(c: UIControl): BOOL {.objc: "isSelected".}
proc setSelected*(c: UIControl, selected: BOOL) {.objc: "setSelected:".}
proc isHighlighted*(c: UIControl): BOOL {.objc: "isHighlighted".}
proc setHighlighted*(c: UIControl, highlighted: BOOL) {.objc: "setHighlighted:".}
proc contentVerticalAlignment*(c: UIControl): UIControlContentVerticalAlignment {.objc: "contentVerticalAlignment".}
proc setContentVerticalAlignment*(c: UIControl, a: UIControlContentVerticalAlignment) {.objc: "setContentVerticalAlignment:".}
proc contentHorizontalAlignment*(c: UIControl): UIControlContentHorizontalAlignment {.objc: "contentHorizontalAlignment".}
proc setContentHorizontalAlignment*(c: UIControl, a: UIControlContentHorizontalAlignment) {.objc: "setContentHorizontalAlignment:".}
proc state*(c: UIControl): UIControlState {.objc: "state".}
proc isTracking*(c: UIControl): BOOL {.objc: "isTracking".}
proc isTouchInside*(c: UIControl): BOOL {.objc: "isTouchInside".}

proc addTarget*(c: UIControl, target: NSObject, action: SEL, controlEvents: UIControlEvents) {.objc: "addTarget:action:forControlEvents:".}
proc removeTarget*(c: UIControl, target: NSObject, action: SEL, controlEvents: UIControlEvents) {.objc: "removeTarget:action:forControlEvents:".}
proc sendActionsForControlEvents*(c: UIControl, controlEvents: UIControlEvents) {.objc: "sendActionsForControlEvents:".}
proc actionsForTarget*(c: UIControl, target: NSObject, controlEvent: UIControlEvents): NSArray[NSString] {.objc: "actionsForTarget:forControlEvent:".}
proc allControlEvents*(c: UIControl): UIControlEvents {.objc: "allControlEvents".}
