import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsdate

type
  UIGestureRecognizerState* {.size: sizeof(NSInteger).} = enum
    UIGestureRecognizerStatePossible = 0
    UIGestureRecognizerStateBegan = 1
    UIGestureRecognizerStateChanged = 2
    UIGestureRecognizerStateEnded = 3
    UIGestureRecognizerStateCancelled = 4
    UIGestureRecognizerStateFailed = 5

  UISwipeGestureRecognizerDirection* {.size: sizeof(uint).} = enum
    UISwipeGestureRecognizerDirectionRight = 1 shl 0
    UISwipeGestureRecognizerDirectionLeft = 1 shl 1
    UISwipeGestureRecognizerDirectionUp = 1 shl 2
    UISwipeGestureRecognizerDirectionDown = 1 shl 3

  UIGestureRecognizer* = ptr object of NSObject
  UITapGestureRecognizer* = ptr object of UIGestureRecognizer
  UIPanGestureRecognizer* = ptr object of UIGestureRecognizer
  UIPinchGestureRecognizer* = ptr object of UIGestureRecognizer
  UIRotationGestureRecognizer* = ptr object of UIGestureRecognizer
  UISwipeGestureRecognizer* = ptr object of UIGestureRecognizer
  UILongPressGestureRecognizer* = ptr object of UIGestureRecognizer

const UIGestureRecognizerStateRecognized* = UIGestureRecognizerStateEnded

proc `or`*(a, b: UISwipeGestureRecognizerDirection): UISwipeGestureRecognizerDirection {.inline.} =
  cast[UISwipeGestureRecognizerDirection](uint(ord(a)) or uint(ord(b)))

proc initWithTarget*(g: UIGestureRecognizer, target: NSObject, action: SEL): UIGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UITapGestureRecognizer, target: NSObject, action: SEL): UITapGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UIPanGestureRecognizer, target: NSObject, action: SEL): UIPanGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UIPinchGestureRecognizer, target: NSObject, action: SEL): UIPinchGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UIRotationGestureRecognizer, target: NSObject, action: SEL): UIRotationGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UISwipeGestureRecognizer, target: NSObject, action: SEL): UISwipeGestureRecognizer {.objc: "initWithTarget:action:".}
proc initWithTarget*(g: UILongPressGestureRecognizer, target: NSObject, action: SEL): UILongPressGestureRecognizer {.objc: "initWithTarget:action:".}

proc state*(g: UIGestureRecognizer): UIGestureRecognizerState {.objc: "state".}
proc delegate*(g: UIGestureRecognizer): NSObject {.objc: "delegate".}
proc setDelegate*(g: UIGestureRecognizer, d: NSObject) {.objc: "setDelegate:".}
proc isEnabled*(g: UIGestureRecognizer): BOOL {.objc: "isEnabled".}
proc setEnabled*(g: UIGestureRecognizer, enabled: BOOL) {.objc: "setEnabled:".}
proc cancelsTouchesInView*(g: UIGestureRecognizer): BOOL {.objc: "cancelsTouchesInView".}
proc setCancelsTouchesInView*(g: UIGestureRecognizer, v: BOOL) {.objc: "setCancelsTouchesInView:".}
proc delaysTouchesBegan*(g: UIGestureRecognizer): BOOL {.objc: "delaysTouchesBegan".}
proc setDelaysTouchesBegan*(g: UIGestureRecognizer, v: BOOL) {.objc: "setDelaysTouchesBegan:".}
proc delaysTouchesEnded*(g: UIGestureRecognizer): BOOL {.objc: "delaysTouchesEnded".}
proc setDelaysTouchesEnded*(g: UIGestureRecognizer, v: BOOL) {.objc: "setDelaysTouchesEnded:".}
proc numberOfTouches*(g: UIGestureRecognizer): NSUInteger {.objc: "numberOfTouches".}
proc locationInView*(g: UIGestureRecognizer, view: NSObject): CGPoint {.objc: "locationInView:".}
proc requireGestureRecognizerToFail*(g: UIGestureRecognizer, other: UIGestureRecognizer) {.objc: "requireGestureRecognizerToFail:".}

proc numberOfTapsRequired*(g: UITapGestureRecognizer): NSUInteger {.objc: "numberOfTapsRequired".}
proc setNumberOfTapsRequired*(g: UITapGestureRecognizer, n: NSUInteger) {.objc: "setNumberOfTapsRequired:".}
proc numberOfTouchesRequired*(g: UITapGestureRecognizer): NSUInteger {.objc: "numberOfTouchesRequired".}
proc setNumberOfTouchesRequired*(g: UITapGestureRecognizer, n: NSUInteger) {.objc: "setNumberOfTouchesRequired:".}

proc translationInView*(g: UIPanGestureRecognizer, view: NSObject): CGPoint {.objc: "translationInView:".}
proc setTranslation*(g: UIPanGestureRecognizer, translation: CGPoint, view: NSObject) {.objc: "setTranslation:inView:".}
proc velocityInView*(g: UIPanGestureRecognizer, view: NSObject): CGPoint {.objc: "velocityInView:".}
proc minimumNumberOfTouches*(g: UIPanGestureRecognizer): NSUInteger {.objc: "minimumNumberOfTouches".}
proc setMinimumNumberOfTouches*(g: UIPanGestureRecognizer, n: NSUInteger) {.objc: "setMinimumNumberOfTouches:".}
proc maximumNumberOfTouches*(g: UIPanGestureRecognizer): NSUInteger {.objc: "maximumNumberOfTouches".}
proc setMaximumNumberOfTouches*(g: UIPanGestureRecognizer, n: NSUInteger) {.objc: "setMaximumNumberOfTouches:".}

proc scale*(g: UIPinchGestureRecognizer): CGFloat {.objc: "scale".}
proc setScale*(g: UIPinchGestureRecognizer, s: CGFloat) {.objc: "setScale:".}
proc velocity*(g: UIPinchGestureRecognizer): CGFloat {.objc: "velocity".}

proc rotation*(g: UIRotationGestureRecognizer): CGFloat {.objc: "rotation".}
proc setRotation*(g: UIRotationGestureRecognizer, r: CGFloat) {.objc: "setRotation:".}
proc velocity*(g: UIRotationGestureRecognizer): CGFloat {.objc: "velocity".}

proc direction*(g: UISwipeGestureRecognizer): UISwipeGestureRecognizerDirection {.objc: "direction".}
proc setDirection*(g: UISwipeGestureRecognizer, d: UISwipeGestureRecognizerDirection) {.objc: "setDirection:".}
proc numberOfTouchesRequired*(g: UISwipeGestureRecognizer): NSUInteger {.objc: "numberOfTouchesRequired".}
proc setNumberOfTouchesRequired*(g: UISwipeGestureRecognizer, n: NSUInteger) {.objc: "setNumberOfTouchesRequired:".}

proc minimumPressDuration*(g: UILongPressGestureRecognizer): NSTimeInterval {.objc: "minimumPressDuration".}
proc setMinimumPressDuration*(g: UILongPressGestureRecognizer, d: NSTimeInterval) {.objc: "setMinimumPressDuration:".}
proc numberOfTapsRequired*(g: UILongPressGestureRecognizer): NSUInteger {.objc: "numberOfTapsRequired".}
proc setNumberOfTapsRequired*(g: UILongPressGestureRecognizer, n: NSUInteger) {.objc: "setNumberOfTapsRequired:".}
proc numberOfTouchesRequired*(g: UILongPressGestureRecognizer): NSUInteger {.objc: "numberOfTouchesRequired".}
proc setNumberOfTouchesRequired*(g: UILongPressGestureRecognizer, n: NSUInteger) {.objc: "setNumberOfTouchesRequired:".}
proc allowableMovement*(g: UILongPressGestureRecognizer): CGFloat {.objc: "allowableMovement".}
proc setAllowableMovement*(g: UILongPressGestureRecognizer, d: CGFloat) {.objc: "setAllowableMovement:".}
