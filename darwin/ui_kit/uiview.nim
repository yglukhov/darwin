import ../objc/[runtime, blocks]
import ../core_graphics/[cggeometry, cgaffine_transform]
import ../quartz_core/calayer
import ../foundation/[nsarray, nsdate]
import ./[uiresponder, uikittypes, uicolor, nslayoutconstraint, uigesturerecognizer]

type
  UIView* = ptr object of UIResponder

  UIViewContentMode* {.size: sizeof(NSInteger).} = enum
    UIViewContentModeScaleToFill = 0
    UIViewContentModeScaleAspectFit = 1
    UIViewContentModeScaleAspectFill = 2
    UIViewContentModeRedraw = 3
    UIViewContentModeCenter = 4
    UIViewContentModeTop = 5
    UIViewContentModeBottom = 6
    UIViewContentModeLeft = 7
    UIViewContentModeRight = 8
    UIViewContentModeTopLeft = 9
    UIViewContentModeTopRight = 10
    UIViewContentModeBottomLeft = 11
    UIViewContentModeBottomRight = 12

  UIViewAutoresizing* {.size: sizeof(uint).} = enum
    UIViewAutoresizingNone = 0
    UIViewAutoresizingFlexibleLeftMargin = 1 shl 0
    UIViewAutoresizingFlexibleWidth = 1 shl 1
    UIViewAutoresizingFlexibleRightMargin = 1 shl 2
    UIViewAutoresizingFlexibleTopMargin = 1 shl 3
    UIViewAutoresizingFlexibleHeight = 1 shl 4
    UIViewAutoresizingFlexibleBottomMargin = 1 shl 5

proc `or`*(a, b: UIViewAutoresizing): UIViewAutoresizing {.inline.} =
  cast[UIViewAutoresizing](uint(ord(a)) or uint(ord(b)))

proc initWithFrame*(v: UIView, frame: CGRect): UIView {.objc: "initWithFrame:".}

proc layer*(v: UIView): CALayer {.objc: "layer".}
proc frame*(v: UIView): CGRect {.objc: "frame".}
proc setFrame*(v: UIView, r: CGRect) {.objc: "setFrame:".}
proc bounds*(v: UIView): CGRect {.objc: "bounds".}
proc setBounds*(v: UIView, r: CGRect) {.objc: "setBounds:".}
proc center*(v: UIView): CGPoint {.objc: "center".}
proc setCenter*(v: UIView, p: CGPoint) {.objc: "setCenter:".}
proc transform*(v: UIView): CGAffineTransform {.objc: "transform".}
proc setTransform*(v: UIView, t: CGAffineTransform) {.objc: "setTransform:".}
proc contentScaleFactor*(v: UIView): CGFloat {.objc: "contentScaleFactor".}
proc setContentScaleFactor*(v: UIView, s: CGFloat) {.objc: "setContentScaleFactor:".}

proc superview*(v: UIView): UIView {.objc: "superview".}
proc subviews*(v: UIView): NSArray[UIView] {.objc: "subviews".}
proc addSubview*(v: UIView, sub: UIView) {.objc: "addSubview:".}
proc insertSubviewAtIndex*(v: UIView, sub: UIView, index: int) {.objc: "insertSubview:atIndex:".}
proc insertSubviewAboveSubview*(v: UIView, sub: UIView, sibling: UIView) {.objc: "insertSubview:aboveSubview:".}
proc insertSubviewBelowSubview*(v: UIView, sub: UIView, sibling: UIView) {.objc: "insertSubview:belowSubview:".}
proc exchangeSubviewAtIndex*(v: UIView, i1: int, i2: int) {.objc: "exchangeSubviewAtIndex:withSubviewAtIndex:".}
proc bringSubviewToFront*(v: UIView, sub: UIView) {.objc: "bringSubviewToFront:".}
proc sendSubviewToBack*(v: UIView, sub: UIView) {.objc: "sendSubviewToBack:".}
proc removeFromSuperview*(v: UIView) {.objc: "removeFromSuperview".}
proc isDescendantOfView*(v: UIView, view: UIView): BOOL {.objc: "isDescendantOfView:".}
proc viewWithTag*(v: UIView, tag: int): UIView {.objc: "viewWithTag:".}
proc tag*(v: UIView): int {.objc: "tag".}
proc setTag*(v: UIView, tag: int) {.objc: "setTag:".}

proc endEditing*(v: UIView, force: BOOL): BOOL {.objc: "endEditing:".}
proc keyboardLayoutGuide*(v: UIView): UILayoutGuide {.objc: "keyboardLayoutGuide".}

proc setNeedsLayout*(v: UIView) {.objc: "setNeedsLayout".}
proc layoutIfNeeded*(v: UIView) {.objc: "layoutIfNeeded".}
proc layoutSubviews*(v: UIView) {.objc: "layoutSubviews".}
proc sizeThatFits*(v: UIView, size: CGSize): CGSize {.objc: "sizeThatFits:".}
proc sizeToFit*(v: UIView) {.objc: "sizeToFit".}
proc intrinsicContentSize*(v: UIView): CGSize {.objc: "intrinsicContentSize".}
proc setNeedsDisplay*(v: UIView) {.objc: "setNeedsDisplay".}
proc setNeedsDisplayInRect*(v: UIView, r: CGRect) {.objc: "setNeedsDisplayInRect:".}

proc backgroundColor*(v: UIView): UIColor {.objc: "backgroundColor".}
proc setBackgroundColor*(v: UIView, c: UIColor) {.objc: "setBackgroundColor:".}
proc tintColor*(v: UIView): UIColor {.objc: "tintColor".}
proc setTintColor*(v: UIView, c: UIColor) {.objc: "setTintColor:".}
proc alpha*(v: UIView): CGFloat {.objc: "alpha".}
proc setAlpha*(v: UIView, a: CGFloat) {.objc: "setAlpha:".}
proc isHidden*(v: UIView): BOOL {.objc: "isHidden".}
proc setHidden*(v: UIView, hidden: BOOL) {.objc: "setHidden:".}
proc isOpaque*(v: UIView): BOOL {.objc: "isOpaque".}
proc setOpaque*(v: UIView, opaque: BOOL) {.objc: "setOpaque:".}
proc clipsToBounds*(v: UIView): BOOL {.objc: "clipsToBounds".}
proc setClipsToBounds*(v: UIView, clips: BOOL) {.objc: "setClipsToBounds:".}
proc isUserInteractionEnabled*(v: UIView): BOOL {.objc: "isUserInteractionEnabled".}
proc setUserInteractionEnabled*(v: UIView, enabled: BOOL) {.objc: "setUserInteractionEnabled:".}
proc isMultipleTouchEnabled*(v: UIView): BOOL {.objc: "isMultipleTouchEnabled".}
proc setMultipleTouchEnabled*(v: UIView, enabled: BOOL) {.objc: "setMultipleTouchEnabled:".}
proc contentMode*(v: UIView): UIViewContentMode {.objc: "contentMode".}
proc setContentMode*(v: UIView, mode: UIViewContentMode) {.objc: "setContentMode:".}
proc autoresizingMask*(v: UIView): UIViewAutoresizing {.objc: "autoresizingMask".}
proc setAutoresizingMask*(v: UIView, mask: UIViewAutoresizing) {.objc: "setAutoresizingMask:".}
proc autoresizesSubviews*(v: UIView): BOOL {.objc: "autoresizesSubviews".}
proc setAutoresizesSubviews*(v: UIView, autoresizes: BOOL) {.objc: "setAutoresizesSubviews:".}

proc convertPointToView*(v: UIView, point: CGPoint, toView: UIView): CGPoint {.objc: "convertPoint:toView:".}
proc convertPointFromView*(v: UIView, point: CGPoint, fromView: UIView): CGPoint {.objc: "convertPoint:fromView:".}
proc convertRectToView*(v: UIView, rect: CGRect, toView: UIView): CGRect {.objc: "convertRect:toView:".}
proc convertRectFromView*(v: UIView, rect: CGRect, fromView: UIView): CGRect {.objc: "convertRect:fromView:".}

proc layoutMargins*(v: UIView): UIEdgeInsets {.objc: "layoutMargins".}
proc setLayoutMargins*(v: UIView, m: UIEdgeInsets) {.objc: "setLayoutMargins:".}
proc safeAreaInsets*(v: UIView): UIEdgeInsets {.objc: "safeAreaInsets".}
proc layoutMarginsGuide*(v: UIView): UILayoutGuide {.objc: "layoutMarginsGuide".}
proc safeAreaLayoutGuide*(v: UIView): UILayoutGuide {.objc: "safeAreaLayoutGuide".}
proc readableContentGuide*(v: UIView): UILayoutGuide {.objc: "readableContentGuide".}

proc addGestureRecognizer*(v: UIView, g: UIGestureRecognizer) {.objc: "addGestureRecognizer:".}
proc removeGestureRecognizer*(v: UIView, g: UIGestureRecognizer) {.objc: "removeGestureRecognizer:".}
proc gestureRecognizers*(v: UIView): NSArray[UIGestureRecognizer] {.objc: "gestureRecognizers".}

proc translatesAutoresizingMaskIntoConstraints*(v: UIView): BOOL {.objc: "translatesAutoresizingMaskIntoConstraints".}
proc setTranslatesAutoresizingMaskIntoConstraints*(v: UIView, b: BOOL) {.objc: "setTranslatesAutoresizingMaskIntoConstraints:".}
proc constraints*(v: UIView): NSArray[NSLayoutConstraint] {.objc: "constraints".}
proc addConstraint*(v: UIView, c: NSLayoutConstraint) {.objc: "addConstraint:".}
proc addConstraints*(v: UIView, c: NSArray[NSLayoutConstraint]) {.objc: "addConstraints:".}
proc removeConstraint*(v: UIView, c: NSLayoutConstraint) {.objc: "removeConstraint:".}
proc removeConstraints*(v: UIView, c: NSArray[NSLayoutConstraint]) {.objc: "removeConstraints:".}
proc systemLayoutSizeFittingSize*(v: UIView, size: CGSize): CGSize {.objc: "systemLayoutSizeFittingSize:".}

proc leadingAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc: "leadingAnchor".}
proc trailingAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc: "trailingAnchor".}
proc leftAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc: "leftAnchor".}
proc rightAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc: "rightAnchor".}
proc topAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc: "topAnchor".}
proc bottomAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc: "bottomAnchor".}
proc centerXAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc: "centerXAnchor".}
proc centerYAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc: "centerYAnchor".}
proc widthAnchor*(v: UIView): NSLayoutDimension {.objc: "widthAnchor".}
proc heightAnchor*(v: UIView): NSLayoutDimension {.objc: "heightAnchor".}

proc animateWithDuration*(cls: typedesc[UIView], duration: NSTimeInterval, animations: Block[proc()]) {.objc: "animateWithDuration:animations:".}
proc animateWithDuration*(cls: typedesc[UIView], duration: NSTimeInterval, animations: proc()) {.inline.} =
  let b = toBlock(animations)
  cls.animateWithDuration(duration, b)
  b.release()

proc setAnimationsEnabled*(cls: typedesc[UIView], enabled: BOOL) {.objc: "setAnimationsEnabled:".}
proc areAnimationsEnabled*(cls: typedesc[UIView]): BOOL {.objc: "areAnimationsEnabled".}
