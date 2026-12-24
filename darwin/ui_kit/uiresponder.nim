import ../objc/runtime

type UIResponder* = ptr object of NSObject

proc nextResponder*(r: UIResponder): UIResponder {.objc.}
proc canBecomeFirstResponder*(r: UIResponder): BOOL {.objc.}
proc canResignFirstResponder*(r: UIResponder): BOOL {.objc.}
proc isFirstResponder*(r: UIResponder): BOOL {.objc.}
proc becomeFirstResponder*(r: UIResponder): BOOL {.objc.}
proc resignFirstResponder*(r: UIResponder): BOOL {.objc.}
