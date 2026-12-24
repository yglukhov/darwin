import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsattributedstring, nsrange]
import ./[uiscrollview, uicolor, uifont, uikittypes]

type UITextView* = ptr object of UIScrollView

proc initWithFrame*(tv: UITextView, frame: CGRect): UITextView {.objc: "initWithFrame:".}
proc initWithFrameTextContainer*(tv: UITextView, frame: CGRect, textContainer: NSObject): UITextView {.objc: "initWithFrame:textContainer:".}

proc text*(tv: UITextView): NSString {.objc: "text".}
proc setText*(tv: UITextView, t: NSString) {.objc: "setText:".}
proc attributedText*(tv: UITextView): NSAttributedString {.objc: "attributedText".}
proc setAttributedText*(tv: UITextView, t: NSAttributedString) {.objc: "setAttributedText:".}
proc font*(tv: UITextView): UIFont {.objc: "font".}
proc setFont*(tv: UITextView, f: UIFont) {.objc: "setFont:".}
proc textColor*(tv: UITextView): UIColor {.objc: "textColor".}
proc setTextColor*(tv: UITextView, c: UIColor) {.objc: "setTextColor:".}
proc textAlignment*(tv: UITextView): NSTextAlignment {.objc: "textAlignment".}
proc setTextAlignment*(tv: UITextView, a: NSTextAlignment) {.objc: "setTextAlignment:".}
proc isEditable*(tv: UITextView): BOOL {.objc: "isEditable".}
proc setEditable*(tv: UITextView, b: BOOL) {.objc: "setEditable:".}
proc isSelectable*(tv: UITextView): BOOL {.objc: "isSelectable".}
proc setSelectable*(tv: UITextView, b: BOOL) {.objc: "setSelectable:".}
proc delegate*(tv: UITextView): NSObject {.objc: "delegate".}
proc setDelegate*(tv: UITextView, d: NSObject) {.objc: "setDelegate:".}
proc selectedRange*(tv: UITextView): NSRange {.objc: "selectedRange".}
proc setSelectedRange*(tv: UITextView, r: NSRange) {.objc: "setSelectedRange:".}
proc textContainerInset*(tv: UITextView): UIEdgeInsets {.objc: "textContainerInset".}
proc setTextContainerInset*(tv: UITextView, inset: UIEdgeInsets) {.objc: "setTextContainerInset:".}

proc scrollRangeToVisible*(tv: UITextView, r: NSRange) {.objc: "scrollRangeToVisible:".}
