import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsattributedstring]
import ./[uiview, uikittypes, uicolor, uifont]

type
  UILabel* = ptr object of UIView

  UIBaselineAdjustment* {.size: sizeof(NSInteger).} = enum
    UIBaselineAdjustmentAlignBaselines = 0
    UIBaselineAdjustmentAlignCenters = 1
    UIBaselineAdjustmentNone = 2

proc initWithFrame*(l: UILabel, frame: CGRect): UILabel {.objc: "initWithFrame:".}

proc text*(l: UILabel): NSString {.objc: "text".}
proc setText*(l: UILabel, t: NSString) {.objc: "setText:".}
proc font*(l: UILabel): UIFont {.objc: "font".}
proc setFont*(l: UILabel, f: UIFont) {.objc: "setFont:".}
proc textColor*(l: UILabel): UIColor {.objc: "textColor".}
proc setTextColor*(l: UILabel, c: UIColor) {.objc: "setTextColor:".}
proc textAlignment*(l: UILabel): NSTextAlignment {.objc: "textAlignment".}
proc setTextAlignment*(l: UILabel, a: NSTextAlignment) {.objc: "setTextAlignment:".}
proc lineBreakMode*(l: UILabel): NSLineBreakMode {.objc: "lineBreakMode".}
proc setLineBreakMode*(l: UILabel, m: NSLineBreakMode) {.objc: "setLineBreakMode:".}
proc attributedText*(l: UILabel): NSAttributedString {.objc: "attributedText".}
proc setAttributedText*(l: UILabel, t: NSAttributedString) {.objc: "setAttributedText:".}
proc shadowColor*(l: UILabel): UIColor {.objc: "shadowColor".}
proc setShadowColor*(l: UILabel, c: UIColor) {.objc: "setShadowColor:".}
proc shadowOffset*(l: UILabel): CGSize {.objc: "shadowOffset".}
proc setShadowOffset*(l: UILabel, o: CGSize) {.objc: "setShadowOffset:".}
proc highlightedTextColor*(l: UILabel): UIColor {.objc: "highlightedTextColor".}
proc setHighlightedTextColor*(l: UILabel, c: UIColor) {.objc: "setHighlightedTextColor:".}
proc isHighlighted*(l: UILabel): BOOL {.objc: "isHighlighted".}
proc setHighlighted*(l: UILabel, highlighted: BOOL) {.objc: "setHighlighted:".}
proc isEnabled*(l: UILabel): BOOL {.objc: "isEnabled".}
proc setEnabled*(l: UILabel, enabled: BOOL) {.objc: "setEnabled:".}
proc numberOfLines*(l: UILabel): int {.objc: "numberOfLines".}
proc setNumberOfLines*(l: UILabel, n: int) {.objc: "setNumberOfLines:".}
proc adjustsFontSizeToFitWidth*(l: UILabel): BOOL {.objc: "adjustsFontSizeToFitWidth".}
proc setAdjustsFontSizeToFitWidth*(l: UILabel, adjust: BOOL) {.objc: "setAdjustsFontSizeToFitWidth:".}
proc minimumScaleFactor*(l: UILabel): CGFloat {.objc: "minimumScaleFactor".}
proc setMinimumScaleFactor*(l: UILabel, f: CGFloat) {.objc: "setMinimumScaleFactor:".}
proc baselineAdjustment*(l: UILabel): UIBaselineAdjustment {.objc: "baselineAdjustment".}
proc setBaselineAdjustment*(l: UILabel, b: UIBaselineAdjustment) {.objc: "setBaselineAdjustment:".}
proc preferredMaxLayoutWidth*(l: UILabel): CGFloat {.objc: "preferredMaxLayoutWidth".}
proc setPreferredMaxLayoutWidth*(l: UILabel, w: CGFloat) {.objc: "setPreferredMaxLayoutWidth:".}
