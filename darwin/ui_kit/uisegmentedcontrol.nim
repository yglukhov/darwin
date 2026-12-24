import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsarray]
import ./[uicontrol, uicolor, uiimage]

type UISegmentedControl* = ptr object of UIControl

proc initWithFrame*(s: UISegmentedControl, frame: CGRect): UISegmentedControl {.objc: "initWithFrame:".}
proc initWithItems*(s: UISegmentedControl, items: NSArray[NSString]): UISegmentedControl {.objc: "initWithItems:".}

proc numberOfSegments*(s: UISegmentedControl): NSUInteger {.objc: "numberOfSegments".}
proc insertSegmentWithTitle*(s: UISegmentedControl, title: NSString, index: NSUInteger, animated: BOOL) {.objc: "insertSegmentWithTitle:atIndex:animated:".}
proc insertSegmentWithImage*(s: UISegmentedControl, image: UIImage, index: NSUInteger, animated: BOOL) {.objc: "insertSegmentWithImage:atIndex:animated:".}
proc removeSegmentAtIndex*(s: UISegmentedControl, index: NSUInteger, animated: BOOL) {.objc: "removeSegmentAtIndex:animated:".}
proc removeAllSegments*(s: UISegmentedControl) {.objc: "removeAllSegments".}
proc setTitle*(s: UISegmentedControl, title: NSString, index: NSUInteger) {.objc: "setTitle:forSegmentAtIndex:".}
proc titleForSegmentAtIndex*(s: UISegmentedControl, index: NSUInteger): NSString {.objc: "titleForSegmentAtIndex:".}
proc selectedSegmentIndex*(s: UISegmentedControl): NSInteger {.objc: "selectedSegmentIndex".}
proc setSelectedSegmentIndex*(s: UISegmentedControl, index: NSInteger) {.objc: "setSelectedSegmentIndex:".}
proc isMomentary*(s: UISegmentedControl): BOOL {.objc: "isMomentary".}
proc setMomentary*(s: UISegmentedControl, b: BOOL) {.objc: "setMomentary:".}
proc apportionsSegmentWidthsByContent*(s: UISegmentedControl): BOOL {.objc: "apportionsSegmentWidthsByContent".}
proc setApportionsSegmentWidthsByContent*(s: UISegmentedControl, b: BOOL) {.objc: "setApportionsSegmentWidthsByContent:".}
proc isEnabledForSegmentAtIndex*(s: UISegmentedControl, index: NSUInteger): BOOL {.objc: "isEnabledForSegmentAtIndex:".}
proc setEnabled*(s: UISegmentedControl, enabled: BOOL, index: NSUInteger) {.objc: "setEnabled:forSegmentAtIndex:".}
proc tintColor*(s: UISegmentedControl): UIColor {.objc: "tintColor".}
proc setTintColor*(s: UISegmentedControl, c: UIColor) {.objc: "setTintColor:".}
