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

proc layer*(v: UIView): CALayer {.objc.}
proc frame*(v: UIView): CGRect {.objc.}
proc setFrame*(v: UIView, r: CGRect) {.objc: "setFrame:".}
proc bounds*(v: UIView): CGRect {.objc.}
proc setBounds*(v: UIView, r: CGRect) {.objc: "setBounds:".}
proc center*(v: UIView): CGPoint {.objc.}
proc setCenter*(v: UIView, p: CGPoint) {.objc: "setCenter:".}
proc transform*(v: UIView): CGAffineTransform {.objc.}
proc setTransform*(v: UIView, t: CGAffineTransform) {.objc: "setTransform:".}
proc contentScaleFactor*(v: UIView): CGFloat {.objc.}
proc setContentScaleFactor*(v: UIView, s: CGFloat) {.objc: "setContentScaleFactor:".}

proc superview*(v: UIView): UIView {.objc.}
proc subviews*(v: UIView): NSArray[UIView] {.objc.}
proc addSubview*(v: UIView, sub: UIView) {.objc: "addSubview:".}
proc insertSubviewAtIndex*(v: UIView, sub: UIView, index: int) {.objc: "insertSubview:atIndex:".}
proc insertSubviewAboveSubview*(v: UIView, sub: UIView, sibling: UIView) {.objc: "insertSubview:aboveSubview:".}
proc insertSubviewBelowSubview*(v: UIView, sub: UIView, sibling: UIView) {.objc: "insertSubview:belowSubview:".}
proc exchangeSubviewAtIndex*(v: UIView, i1: int, i2: int) {.objc: "exchangeSubviewAtIndex:withSubviewAtIndex:".}
proc bringSubviewToFront*(v: UIView, sub: UIView) {.objc: "bringSubviewToFront:".}
proc sendSubviewToBack*(v: UIView, sub: UIView) {.objc: "sendSubviewToBack:".}
proc removeFromSuperview*(v: UIView) {.objc.}
proc isDescendantOfView*(v: UIView, view: UIView): BOOL {.objc: "isDescendantOfView:".}
proc viewWithTag*(v: UIView, tag: int): UIView {.objc: "viewWithTag:".}
proc tag*(v: UIView): int {.objc.}
proc setTag*(v: UIView, tag: int) {.objc: "setTag:".}

proc endEditing*(v: UIView, force: BOOL): BOOL {.objc: "endEditing:".}
proc keyboardLayoutGuide*(v: UIView): UILayoutGuide {.objc.}

proc setNeedsLayout*(v: UIView) {.objc.}
proc layoutIfNeeded*(v: UIView) {.objc.}
proc layoutSubviews*(v: UIView) {.objc.}
proc sizeThatFits*(v: UIView, size: CGSize): CGSize {.objc: "sizeThatFits:".}
proc sizeToFit*(v: UIView) {.objc.}
proc intrinsicContentSize*(v: UIView): CGSize {.objc.}
proc setNeedsDisplay*(v: UIView) {.objc.}
proc setNeedsDisplayInRect*(v: UIView, r: CGRect) {.objc: "setNeedsDisplayInRect:".}

proc backgroundColor*(v: UIView): UIColor {.objc.}
proc setBackgroundColor*(v: UIView, c: UIColor) {.objc: "setBackgroundColor:".}
proc tintColor*(v: UIView): UIColor {.objc.}
proc setTintColor*(v: UIView, c: UIColor) {.objc: "setTintColor:".}
proc alpha*(v: UIView): CGFloat {.objc.}
proc setAlpha*(v: UIView, a: CGFloat) {.objc: "setAlpha:".}
proc isHidden*(v: UIView): BOOL {.objc.}
proc setHidden*(v: UIView, hidden: BOOL) {.objc: "setHidden:".}
proc isOpaque*(v: UIView): BOOL {.objc.}
proc setOpaque*(v: UIView, opaque: BOOL) {.objc: "setOpaque:".}
proc clipsToBounds*(v: UIView): BOOL {.objc.}
proc setClipsToBounds*(v: UIView, clips: BOOL) {.objc: "setClipsToBounds:".}
proc isUserInteractionEnabled*(v: UIView): BOOL {.objc.}
proc setUserInteractionEnabled*(v: UIView, enabled: BOOL) {.objc: "setUserInteractionEnabled:".}
proc isMultipleTouchEnabled*(v: UIView): BOOL {.objc.}
proc setMultipleTouchEnabled*(v: UIView, enabled: BOOL) {.objc: "setMultipleTouchEnabled:".}
proc contentMode*(v: UIView): UIViewContentMode {.objc.}
proc setContentMode*(v: UIView, mode: UIViewContentMode) {.objc: "setContentMode:".}
proc autoresizingMask*(v: UIView): UIViewAutoresizing {.objc.}
proc setAutoresizingMask*(v: UIView, mask: UIViewAutoresizing) {.objc: "setAutoresizingMask:".}
proc autoresizesSubviews*(v: UIView): BOOL {.objc.}
proc setAutoresizesSubviews*(v: UIView, autoresizes: BOOL) {.objc: "setAutoresizesSubviews:".}

proc convertPointToView*(v: UIView, point: CGPoint, toView: UIView): CGPoint {.objc: "convertPoint:toView:".}
proc convertPointFromView*(v: UIView, point: CGPoint, fromView: UIView): CGPoint {.objc: "convertPoint:fromView:".}
proc convertRectToView*(v: UIView, rect: CGRect, toView: UIView): CGRect {.objc: "convertRect:toView:".}
proc convertRectFromView*(v: UIView, rect: CGRect, fromView: UIView): CGRect {.objc: "convertRect:fromView:".}

proc layoutMargins*(v: UIView): UIEdgeInsets {.objc.}
proc setLayoutMargins*(v: UIView, m: UIEdgeInsets) {.objc: "setLayoutMargins:".}
proc safeAreaInsets*(v: UIView): UIEdgeInsets {.objc.}
proc layoutMarginsGuide*(v: UIView): UILayoutGuide {.objc.}
proc safeAreaLayoutGuide*(v: UIView): UILayoutGuide {.objc.}
proc readableContentGuide*(v: UIView): UILayoutGuide {.objc.}

proc addGestureRecognizer*(v: UIView, g: UIGestureRecognizer) {.objc: "addGestureRecognizer:".}
proc removeGestureRecognizer*(v: UIView, g: UIGestureRecognizer) {.objc: "removeGestureRecognizer:".}
proc gestureRecognizers*(v: UIView): NSArray[UIGestureRecognizer] {.objc.}

proc translatesAutoresizingMaskIntoConstraints*(v: UIView): BOOL {.objc.}
proc setTranslatesAutoresizingMaskIntoConstraints*(v: UIView, b: BOOL) {.objc: "setTranslatesAutoresizingMaskIntoConstraints:".}
proc constraints*(v: UIView): NSArray[NSLayoutConstraint] {.objc.}
proc addConstraint*(v: UIView, c: NSLayoutConstraint) {.objc: "addConstraint:".}
proc addConstraints*(v: UIView, c: NSArray[NSLayoutConstraint]) {.objc: "addConstraints:".}
proc removeConstraint*(v: UIView, c: NSLayoutConstraint) {.objc: "removeConstraint:".}
proc removeConstraints*(v: UIView, c: NSArray[NSLayoutConstraint]) {.objc: "removeConstraints:".}
proc systemLayoutSizeFittingSize*(v: UIView, size: CGSize): CGSize {.objc: "systemLayoutSizeFittingSize:".}

proc leadingAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc.}
proc trailingAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc.}
proc leftAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc.}
proc rightAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc.}
proc topAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc.}
proc bottomAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc.}
proc centerXAnchor*(v: UIView): NSLayoutXAxisAnchor {.objc.}
proc centerYAnchor*(v: UIView): NSLayoutYAxisAnchor {.objc.}
proc widthAnchor*(v: UIView): NSLayoutDimension {.objc.}
proc heightAnchor*(v: UIView): NSLayoutDimension {.objc.}

proc animateWithDuration*(cls: typedesc[UIView], duration: NSTimeInterval, animations: Block[proc()]) {.objc: "animateWithDuration:animations:".}
proc animateWithDuration*(cls: typedesc[UIView], duration: NSTimeInterval, animations: proc()) {.inline.} =
  let b = toBlock(animations)
  cls.animateWithDuration(duration, b)
  b.release()

proc setAnimationsEnabled*(cls: typedesc[UIView], enabled: BOOL) {.objc: "setAnimationsEnabled:".}
proc areAnimationsEnabled*(cls: typedesc[UIView]): BOOL {.objc.}
