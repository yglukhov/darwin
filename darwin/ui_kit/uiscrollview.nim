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

proc contentOffset*(s: UIScrollView): CGPoint {.objc: "contentOffset".}
proc setContentOffset*(s: UIScrollView, offset: CGPoint) {.objc: "setContentOffset:".}
proc setContentOffsetAnimated*(s: UIScrollView, offset: CGPoint, animated: BOOL) {.objc: "setContentOffset:animated:".}
proc setContentOffset*(s: UIScrollView, offset: CGPoint, animated: BOOL) {.inline.} =
  s.setContentOffsetAnimated(offset, animated)
proc contentSize*(s: UIScrollView): CGSize {.objc: "contentSize".}
proc setContentSize*(s: UIScrollView, size: CGSize) {.objc: "setContentSize:".}
proc contentInset*(s: UIScrollView): UIEdgeInsets {.objc: "contentInset".}
proc setContentInset*(s: UIScrollView, inset: UIEdgeInsets) {.objc: "setContentInset:".}
proc scrollIndicatorInsets*(s: UIScrollView): UIEdgeInsets {.objc: "scrollIndicatorInsets".}
proc setScrollIndicatorInsets*(s: UIScrollView, inset: UIEdgeInsets) {.objc: "setScrollIndicatorInsets:".}

proc isScrollEnabled*(s: UIScrollView): BOOL {.objc: "isScrollEnabled".}
proc setScrollEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setScrollEnabled:".}
proc isDirectionalLockEnabled*(s: UIScrollView): BOOL {.objc: "isDirectionalLockEnabled".}
proc setDirectionalLockEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setDirectionalLockEnabled:".}
proc bounces*(s: UIScrollView): BOOL {.objc: "bounces".}
proc setBounces*(s: UIScrollView, bounces: BOOL) {.objc: "setBounces:".}
proc alwaysBounceVertical*(s: UIScrollView): BOOL {.objc: "alwaysBounceVertical".}
proc setAlwaysBounceVertical*(s: UIScrollView, bounces: BOOL) {.objc: "setAlwaysBounceVertical:".}
proc alwaysBounceHorizontal*(s: UIScrollView): BOOL {.objc: "alwaysBounceHorizontal".}
proc setAlwaysBounceHorizontal*(s: UIScrollView, bounces: BOOL) {.objc: "setAlwaysBounceHorizontal:".}
proc isPagingEnabled*(s: UIScrollView): BOOL {.objc: "isPagingEnabled".}
proc setPagingEnabled*(s: UIScrollView, enabled: BOOL) {.objc: "setPagingEnabled:".}
proc showsHorizontalScrollIndicator*(s: UIScrollView): BOOL {.objc: "showsHorizontalScrollIndicator".}
proc setShowsHorizontalScrollIndicator*(s: UIScrollView, show: BOOL) {.objc: "setShowsHorizontalScrollIndicator:".}
proc showsVerticalScrollIndicator*(s: UIScrollView): BOOL {.objc: "showsVerticalScrollIndicator".}
proc setShowsVerticalScrollIndicator*(s: UIScrollView, show: BOOL) {.objc: "setShowsVerticalScrollIndicator:".}
proc isTracking*(s: UIScrollView): BOOL {.objc: "isTracking".}
proc isDragging*(s: UIScrollView): BOOL {.objc: "isDragging".}
proc isDecelerating*(s: UIScrollView): BOOL {.objc: "isDecelerating".}
proc contentLayoutGuide*(s: UIScrollView): UILayoutGuide {.objc: "contentLayoutGuide".}
proc frameLayoutGuide*(s: UIScrollView): UILayoutGuide {.objc: "frameLayoutGuide".}
proc keyboardDismissMode*(s: UIScrollView): UIScrollViewKeyboardDismissMode {.objc: "keyboardDismissMode".}
proc setKeyboardDismissMode*(s: UIScrollView, mode: UIScrollViewKeyboardDismissMode) {.objc: "setKeyboardDismissMode:".}
proc refreshControl*(s: UIScrollView): UIRefreshControl {.objc: "refreshControl".}
proc setRefreshControl*(s: UIScrollView, control: UIRefreshControl) {.objc: "setRefreshControl:".}
