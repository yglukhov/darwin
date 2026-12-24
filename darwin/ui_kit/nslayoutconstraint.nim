import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsarray, nsstring]

type
  UILayoutPriority* = cfloat

  NSLayoutRelation* {.size: sizeof(NSInteger).} = enum
    NSLayoutRelationLessThanOrEqual = -1
    NSLayoutRelationEqual = 0
    NSLayoutRelationGreaterThanOrEqual = 1

  NSLayoutAttribute* {.size: sizeof(NSInteger).} = enum
    NSLayoutAttributeNotAnAttribute = 0
    NSLayoutAttributeLeft = 1
    NSLayoutAttributeRight = 2
    NSLayoutAttributeTop = 3
    NSLayoutAttributeBottom = 4
    NSLayoutAttributeLeading = 5
    NSLayoutAttributeTrailing = 6
    NSLayoutAttributeWidth = 7
    NSLayoutAttributeHeight = 8
    NSLayoutAttributeCenterX = 9
    NSLayoutAttributeCenterY = 10
    NSLayoutAttributeLastBaseline = 11
    NSLayoutAttributeFirstBaseline = 12
    NSLayoutAttributeLeftMargin = 13
    NSLayoutAttributeRightMargin = 14
    NSLayoutAttributeTopMargin = 15
    NSLayoutAttributeBottomMargin = 16
    NSLayoutAttributeLeadingMargin = 17
    NSLayoutAttributeTrailingMargin = 18
    NSLayoutAttributeCenterXWithinMargins = 19
    NSLayoutAttributeCenterYWithinMargins = 20

  NSLayoutConstraint* = ptr object of NSObject

  NSLayoutAnchor* = ptr object of NSObject
  NSLayoutXAxisAnchor* = ptr object of NSLayoutAnchor
  NSLayoutYAxisAnchor* = ptr object of NSLayoutAnchor
  NSLayoutDimension* = ptr object of NSLayoutAnchor

  UILayoutGuide* = ptr object of NSObject

const
  UILayoutPriorityRequired*: UILayoutPriority = 1000
  UILayoutPriorityDefaultHigh*: UILayoutPriority = 750
  UILayoutPriorityDefaultLow*: UILayoutPriority = 250
  UILayoutPriorityFittingSizeLevel*: UILayoutPriority = 50

proc constraintWithItem*(
  cls: typedesc[NSLayoutConstraint],
  view1: NSObject, attr1: NSLayoutAttribute, relation: NSLayoutRelation,
  view2: NSObject, attr2: NSLayoutAttribute,
  multiplier: CGFloat, c: CGFloat
): NSLayoutConstraint {.objc: "constraintWithItem:attribute:relatedBy:toItem:attribute:multiplier:constant:".}

proc activateConstraints*(cls: typedesc[NSLayoutConstraint], constraints: NSArray[NSLayoutConstraint]) {.objc: "activateConstraints:".}
proc deactivateConstraints*(cls: typedesc[NSLayoutConstraint], constraints: NSArray[NSLayoutConstraint]) {.objc: "deactivateConstraints:".}

proc firstItem*(c: NSLayoutConstraint): NSObject {.objc: "firstItem".}
proc secondItem*(c: NSLayoutConstraint): NSObject {.objc: "secondItem".}
proc firstAttribute*(c: NSLayoutConstraint): NSLayoutAttribute {.objc: "firstAttribute".}
proc secondAttribute*(c: NSLayoutConstraint): NSLayoutAttribute {.objc: "secondAttribute".}
proc relation*(c: NSLayoutConstraint): NSLayoutRelation {.objc: "relation".}
proc multiplier*(c: NSLayoutConstraint): CGFloat {.objc: "multiplier".}
proc constant*(c: NSLayoutConstraint): CGFloat {.objc: "constant".}
proc setConstant*(c: NSLayoutConstraint, v: CGFloat) {.objc: "setConstant:".}
proc priority*(c: NSLayoutConstraint): UILayoutPriority {.objc: "priority".}
proc setPriority*(c: NSLayoutConstraint, p: UILayoutPriority) {.objc: "setPriority:".}
proc isActive*(c: NSLayoutConstraint): BOOL {.objc: "isActive".}
proc setActive*(c: NSLayoutConstraint, active: BOOL) {.objc: "setActive:".}

proc constraintEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor): NSLayoutConstraint {.objc: "constraintEqualToAnchor:".}
proc constraintGreaterThanOrEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor): NSLayoutConstraint {.objc: "constraintGreaterThanOrEqualToAnchor:".}
proc constraintLessThanOrEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor): NSLayoutConstraint {.objc: "constraintLessThanOrEqualToAnchor:".}
proc constraintEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor, c: CGFloat): NSLayoutConstraint {.objc: "constraintEqualToAnchor:constant:".}
proc constraintGreaterThanOrEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor, c: CGFloat): NSLayoutConstraint {.objc: "constraintGreaterThanOrEqualToAnchor:constant:".}
proc constraintLessThanOrEqualToAnchor*(a: NSLayoutAnchor, anchor: NSLayoutAnchor, c: CGFloat): NSLayoutConstraint {.objc: "constraintLessThanOrEqualToAnchor:constant:".}

proc constraintEqualToConstant*(d: NSLayoutDimension, c: CGFloat): NSLayoutConstraint {.objc: "constraintEqualToConstant:".}
proc constraintGreaterThanOrEqualToConstant*(d: NSLayoutDimension, c: CGFloat): NSLayoutConstraint {.objc: "constraintGreaterThanOrEqualToConstant:".}
proc constraintLessThanOrEqualToConstant*(d: NSLayoutDimension, c: CGFloat): NSLayoutConstraint {.objc: "constraintLessThanOrEqualToConstant:".}
proc constraintEqualToAnchor*(d: NSLayoutDimension, anchor: NSLayoutDimension, m: CGFloat): NSLayoutConstraint {.objc: "constraintEqualToAnchor:multiplier:".}
proc constraintEqualToAnchor*(d: NSLayoutDimension, anchor: NSLayoutDimension, m: CGFloat, c: CGFloat): NSLayoutConstraint {.objc: "constraintEqualToAnchor:multiplier:constant:".}

proc layoutFrame*(g: UILayoutGuide): CGRect {.objc: "layoutFrame".}
proc leadingAnchor*(g: UILayoutGuide): NSLayoutXAxisAnchor {.objc: "leadingAnchor".}
proc trailingAnchor*(g: UILayoutGuide): NSLayoutXAxisAnchor {.objc: "trailingAnchor".}
proc leftAnchor*(g: UILayoutGuide): NSLayoutXAxisAnchor {.objc: "leftAnchor".}
proc rightAnchor*(g: UILayoutGuide): NSLayoutXAxisAnchor {.objc: "rightAnchor".}
proc topAnchor*(g: UILayoutGuide): NSLayoutYAxisAnchor {.objc: "topAnchor".}
proc bottomAnchor*(g: UILayoutGuide): NSLayoutYAxisAnchor {.objc: "bottomAnchor".}
proc centerXAnchor*(g: UILayoutGuide): NSLayoutXAxisAnchor {.objc: "centerXAnchor".}
proc centerYAnchor*(g: UILayoutGuide): NSLayoutYAxisAnchor {.objc: "centerYAnchor".}
proc widthAnchor*(g: UILayoutGuide): NSLayoutDimension {.objc: "widthAnchor".}
proc heightAnchor*(g: UILayoutGuide): NSLayoutDimension {.objc: "heightAnchor".}
