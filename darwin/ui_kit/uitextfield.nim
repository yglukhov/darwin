import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsattributedstring]
import ./[uicontrol, uicolor, uifont, uiimage, uikittypes]

type
  UITextField* = ptr object of UIControl

  UITextBorderStyle* {.size: sizeof(NSInteger).} = enum
    UITextBorderStyleNone = 0
    UITextBorderStyleLine = 1
    UITextBorderStyleBezel = 2
    UITextBorderStyleRoundedRect = 3

  UITextFieldViewMode* {.size: sizeof(NSInteger).} = enum
    UITextFieldViewModeNever = 0
    UITextFieldViewModeWhileEditing = 1
    UITextFieldViewModeUnlessEditing = 2
    UITextFieldViewModeAlways = 3

  UIKeyboardType* {.size: sizeof(NSInteger).} = enum
    UIKeyboardTypeDefault = 0
    UIKeyboardTypeASCIICapable = 1
    UIKeyboardTypeNumbersAndPunctuation = 2
    UIKeyboardTypeURL = 3
    UIKeyboardTypeNumberPad = 4
    UIKeyboardTypePhonePad = 5
    UIKeyboardTypeNamePhonePad = 6
    UIKeyboardTypeEmailAddress = 7
    UIKeyboardTypeDecimalPad = 8
    UIKeyboardTypeTwitter = 9
    UIKeyboardTypeWebSearch = 10
    UIKeyboardTypeASCIICapableNumberPad = 11

  UIReturnKeyType* {.size: sizeof(NSInteger).} = enum
    UIReturnKeyDefault = 0
    UIReturnKeyGo = 1
    UIReturnKeyGoogle = 2
    UIReturnKeyJoin = 3
    UIReturnKeyNext = 4
    UIReturnKeyRoute = 5
    UIReturnKeySearch = 6
    UIReturnKeySend = 7
    UIReturnKeyYahoo = 8
    UIReturnKeyDone = 9
    UIReturnKeyEmergencyCall = 10
    UIReturnKeyContinue = 11

const UIKeyboardTypeAlphabet* = UIKeyboardTypeASCIICapable

proc initWithFrame*(tf: UITextField, frame: CGRect): UITextField {.objc: "initWithFrame:".}

proc text*(tf: UITextField): NSString {.objc: "text".}
proc setText*(tf: UITextField, t: NSString) {.objc: "setText:".}
proc attributedText*(tf: UITextField): NSAttributedString {.objc: "attributedText".}
proc setAttributedText*(tf: UITextField, t: NSAttributedString) {.objc: "setAttributedText:".}
proc placeholder*(tf: UITextField): NSString {.objc: "placeholder".}
proc setPlaceholder*(tf: UITextField, p: NSString) {.objc: "setPlaceholder:".}
proc font*(tf: UITextField): UIFont {.objc: "font".}
proc setFont*(tf: UITextField, f: UIFont) {.objc: "setFont:".}
proc textColor*(tf: UITextField): UIColor {.objc: "textColor".}
proc setTextColor*(tf: UITextField, c: UIColor) {.objc: "setTextColor:".}
proc textAlignment*(tf: UITextField): NSTextAlignment {.objc: "textAlignment".}
proc setTextAlignment*(tf: UITextField, a: NSTextAlignment) {.objc: "setTextAlignment:".}
proc borderStyle*(tf: UITextField): UITextBorderStyle {.objc: "borderStyle".}
proc setBorderStyle*(tf: UITextField, b: UITextBorderStyle) {.objc: "setBorderStyle:".}
proc background*(tf: UITextField): UIImage {.objc: "background".}
proc setBackground*(tf: UITextField, img: UIImage) {.objc: "setBackground:".}
proc disabledBackground*(tf: UITextField): UIImage {.objc: "disabledBackground".}
proc setDisabledBackground*(tf: UITextField, img: UIImage) {.objc: "setDisabledBackground:".}
proc delegate*(tf: UITextField): NSObject {.objc: "delegate".}
proc setDelegate*(tf: UITextField, d: NSObject) {.objc: "setDelegate:".}
proc clearButtonMode*(tf: UITextField): UITextFieldViewMode {.objc: "clearButtonMode".}
proc setClearButtonMode*(tf: UITextField, m: UITextFieldViewMode) {.objc: "setClearButtonMode:".}
proc leftViewMode*(tf: UITextField): UITextFieldViewMode {.objc: "leftViewMode".}
proc setLeftViewMode*(tf: UITextField, m: UITextFieldViewMode) {.objc: "setLeftViewMode:".}
proc rightViewMode*(tf: UITextField): UITextFieldViewMode {.objc: "rightViewMode".}
proc setRightViewMode*(tf: UITextField, m: UITextFieldViewMode) {.objc: "setRightViewMode:".}
proc keyboardType*(tf: UITextField): UIKeyboardType {.objc: "keyboardType".}
proc setKeyboardType*(tf: UITextField, t: UIKeyboardType) {.objc: "setKeyboardType:".}
proc returnKeyType*(tf: UITextField): UIReturnKeyType {.objc: "returnKeyType".}
proc setReturnKeyType*(tf: UITextField, t: UIReturnKeyType) {.objc: "setReturnKeyType:".}
proc isSecureTextEntry*(tf: UITextField): BOOL {.objc: "isSecureTextEntry".}
proc setSecureTextEntry*(tf: UITextField, b: BOOL) {.objc: "setSecureTextEntry:".}

proc selectAll*(tf: UITextField) {.objc: "selectAll".}
