import ../objc/runtime
import ../core_graphics/cggeometry
import ./[uiview, uikittypes, nslayoutconstraint, uirefreshcontrol]

type
  UIScrollViewKeyboardDismissMode* {.size: sizeof(NSInteger).} = enum
    UIScrollViewKeyboardDismissModeNone = 0
    UIScrollViewKeyboardDismissModeOnDrag = 1
    UIScrollViewKeyboardDismissModeInteractive = 2

  UIScrollView* = ptr object of UIView

proc initWithFrame*(s: UIScrollView, frame: CGRect): UIScrollView {.objc: "initWithFrame:".}

proc contentOffset*(s: UIScrollView): CGPoint {.objc.}
proc setContentOffset*(s: UIScrollView, offset: CGPoint) {.objc: "setContentOffset:".}
proc setContentOffsetAnimated*(s: UIScrollView, offset: CGPoint, animated: BOOL) {.objc: "setContentOffset:animated:".}
proc setContentOffset*(s: UIScrollView, offset: CGPoint, animated: BOOL) {.inline.} =
  s.setContentOffsetAnimated(offset, animated)
proc contentSize*(s: UIScrollView): CGSize {.objc.}
proc setContentSize*(s: UIScrollView, size: CGSize) {.objc: "setContentSize:".}
proc contentInset*(s: UIScrollView): UIEdgeInsets {.objc.}
proc setContentInset*(s: UIScrollView, inset: UIEdgeInsets) {.objc: "setContentInset:".}
proc scrollIndicatorInsets*(s: UIScrollView): UIEdgeInsets {.objc.}
proc setScrollIndicatorInsets*(s: UIScrollView, inset: UIEdgeInsets) {.objc: "setScrollIndicatorInsets:".}

proc isScrollEnabled*(s: UIScrollView): BOOL {.objc.}
proc setScrollEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setScrollEnabled:".}
proc isDirectionalLockEnabled*(s: UIScrollView): BOOL {.objc.}
proc setDirectionalLockEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setDirectionalLockEnabled:".}
proc bounces*(s: UIScrollView): BOOL {.objc.}
proc setBounces*(s: UIScrollView, bounces: BOOL) {.objc: "setBounces:".}
proc alwaysBounceVertical*(s: UIScrollView): BOOL {.objc.}
proc setAlwaysBounceVertical*(s: UIScrollView, bounces: BOOL) {.objc: "setAlwaysBounceVertical:".}
proc alwaysBounceHorizontal*(s: UIScrollView): BOOL {.objc.}
proc setAlwaysBounceHorizontal*(s: UIScrollView, bounces: BOOL) {.objc: "setAlwaysBounceHorizontal:".}
proc isPagingEnabled*(s: UIScrollView): BOOL {.objc.}
proc setPagingEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setPagingEnabled:".}
proc showsHorizontalScrollIndicator*(s: UIScrollView): BOOL {.objc.}
proc setShowsHorizontalScrollIndicator*(s: UIScrollView, show: BOOL) {.objc: "setShowsHorizontalScrollIndicator:".}
proc showsVerticalScrollIndicator*(s: UIScrollView): BOOL {.objc.}
proc setShowsVerticalScrollIndicator*(s: UIScrollView, show: BOOL) {.objc: "setShowsVerticalScrollIndicator:".}
proc isTracking*(s: UIScrollView): BOOL {.objc.}
proc isDragging*(s: UIScrollView): BOOL {.objc.}
proc isDecelerating*(s: UIScrollView): BOOL {.objc.}
proc contentLayoutGuide*(s: UIScrollView): UILayoutGuide {.objc.}
proc frameLayoutGuide*(s: UIScrollView): UILayoutGuide {.objc.}
proc keyboardDismissMode*(s: UIScrollView): UIScrollViewKeyboardDismissMode {.objc.}
proc setKeyboardDismissMode*(s: UIScrollView, mode: UIScrollViewKeyboardDismissMode) {.objc: "setKeyboardDismissMode:".}
proc refreshControl*(s: UIScrollView): UIRefreshControl {.objc.}
proc setRefreshControl*(s: UIScrollView, control: UIRefreshControl) {.objc: "setRefreshControl:".}
